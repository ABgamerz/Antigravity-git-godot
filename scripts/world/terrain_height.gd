class_name TerrainHeight
extends RefCounted
## Inigo Quilez analytical derivative-warped pseudo-erosion heightfield
## with Road-First 2D SDF carving and concavity AO.
## Guarantees minimum HIGHLAND_VALLEY relief floor and zero road clipping.

const CLEARANCE_DROP: float = 0.24
const CARVE_INNER_PAD: float = 4.2
const CARVE_OUTER_PAD: float = 18.0


static func _hash2(ix: float, iz: float, seed_f: float) -> float:
	var n: float = sin(ix * 127.1 + iz * 311.7 + seed_f * 74.7) * 43758.5453123
	return n - floorf(n)


static func _noised(x: float, z: float, seed_f: float) -> Vector3:
	# Returns Vector3(value [0..1], d/dx, d/dz) using quintic Hermite derivatives
	var ix: float = floorf(x)
	var iz: float = floorf(z)
	var fx: float = x - ix
	var fz: float = z - iz
	var ux: float = fx * fx * fx * (fx * (fx * 6.0 - 15.0) + 10.0)
	var uz: float = fz * fz * fz * (fz * (fz * 6.0 - 15.0) + 10.0)
	var dux: float = 30.0 * fx * fx * (fx * (fx - 2.0) + 1.0)
	var duz: float = 30.0 * fz * fz * (fz * (fz - 2.0) + 1.0)

	var a := _hash2(ix, iz, seed_f)
	var b := _hash2(ix + 1.0, iz, seed_f)
	var c := _hash2(ix, iz + 1.0, seed_f)
	var d := _hash2(ix + 1.0, iz + 1.0, seed_f)

	var k0 := a
	var k1 := b - a
	var k2 := c - a
	var k4 := a - b - c + d
	var val := k0 + k1 * ux + k2 * uz + k4 * ux * uz
	var dvdx := (k1 + k4 * uz) * dux
	var dvdz := (k2 + k4 * ux) * duz
	return Vector3(val, dvdx, dvdz)


static func _fbm_eroded(x: float, z: float, seed_f: float, octaves: int = 5) -> float:
	# Golden octave rotation [[0.8, -0.6], [0.6, 0.8]] * 2.02 + slope-gradient damping
	var val := 0.0
	var amp := 0.55
	var dx_acc := 0.0
	var dz_acc := 0.0
	var px := x
	var pz := z
	for _i in range(octaves):
		var nd := _noised(px, pz, seed_f)
		dx_acc += nd.y
		dz_acc += nd.z
		var damp := 1.0 / (1.0 + 1.45 * (dx_acc * dx_acc + dz_acc * dz_acc))
		val += amp * (nd.x - 0.35) * damp
		var nx := (0.8 * px - 0.6 * pz) * 2.02
		var nz := (0.6 * px + 0.8 * pz) * 2.02
		px = nx
		pz = nz
		amp *= 0.48
	return val


static func _smoothstep(e0: float, e1: float, x: float) -> float:
	var t := clampf((x - e0) / maxf(e1 - e0, 0.0001), 0.0, 1.0)
	return t * t * (3.0 - 2.0 * t)


static func sample_height_with_local_spine(
	vx: float,
	vz: float,
	seed_val: int,
	local_spine: Array[Dictionary],
	base_relief_override: float = -1.0
) -> float:
	var seed_f := float(seed_val) * 0.137
	# Find nearest road spine segment
	var best_d2 := 1.0e20
	var road_y := 24.0
	var hw := WorldConfig.HW_TWO_LANE
	var pullout := 0.0
	var relief := 0.72
	var signed_lat := 0.0

	for i in range(local_spine.size()):
		var sp: Dictionary = local_spine[i]
		var p: Vector3 = sp["pos"]
		var dx := vx - p.x
		var dz := vz - p.z
		var d2 := dx * dx + dz * dz
		if d2 < best_d2:
			best_d2 = d2
			road_y = p.y
			pullout = float(sp["pullout"])
			hw = float(sp["base_hw"]) + pullout * WorldConfig.PULLOUT_EXTRA_W
			relief = float(sp["relief"])
			var r: Vector3 = sp["right"]
			signed_lat = dx * r.x + dz * r.z

	if base_relief_override >= 0.0:
		relief = base_relief_override

	var dist := sqrt(best_d2)
	var shoulder_edge := hw + WorldConfig.SHOULDER_EXTRA

	# Mountain erosion noise (always at least HIGHLAND_VALLEY floor)
	var eff_relief := maxf(relief, 0.35)
	var macro := _fbm_eroded(vx * 0.00145, vz * 0.00145, seed_f, 5)
	var ridge_raw := 1.0 - absf(_fbm_eroded(vx * 0.0031 + 11.4, vz * 0.0031 - 5.2, seed_f + 3.1, 3))
	var mountain := macro * lerpf(62.0, 210.0, eff_relief) + (ridge_raw * ridge_raw) * lerpf(28.0, 125.0, eff_relief)

	# Asymmetric canyon pass bias: uphill cliff on left, deep misty drop on right
	var side_bias := -signed_lat * lerpf(0.08, 0.34, eff_relief)
	side_bias = clampf(side_bias, -68.0, 145.0)
	var raw_terrain_y := road_y + mountain * 0.65 + side_bias

	# Hard Road-First 2D SDF carving guarantee
	var inner := shoulder_edge + CARVE_INNER_PAD
	var outer := shoulder_edge + CARVE_OUTER_PAD
	if dist <= inner:
		return road_y - CLEARANCE_DROP
	var blend := _smoothstep(inner, outer, dist)
	var carved := lerpf(road_y - CLEARANCE_DROP, raw_terrain_y, blend)
	# Never poke above road plane near corridor edges
	var max_edge_rise := road_y - CLEARANCE_DROP + (dist - inner) * 1.15
	return minf(carved, max_edge_rise)


static func compute_concavity_ao(h_c: float, h_l: float, h_r: float, h_d: float, h_u: float) -> float:
	var avg := (h_l + h_r + h_d + h_u) * 0.25
	var conc := avg - h_c
	return clampf(1.0 - maxf(conc, 0.0) * 0.11, 0.50, 1.0)
