class_name BarrierBuilder
extends RefCounted
## World-locked intermittent danger barriers & 1-draw-call 12 m delineator posts.
## Anchored strictly to integer floor(s / spacing) * spacing (zero sliding).
## Guardrails cover ~25-35% of sharpest outer cliff bends ONLY.

enum BarrierType {
	OPEN_SHOULDER,
	SILVER_METAL,
	WOOD_RAIL,
	DRY_STONE,
}

const DELINEATOR_SPACING_M: float = 12.0
const BARRIER_SEGMENT_M: float = 4.0


static func classify_barrier_for_side(s: float, curvature: float, side_sign: float, seed_val: int) -> BarrierType:
	# side_sign: -1 = left, +1 = right. Outer bend is opposite curvature sign.
	var outer_danger := (curvature * side_sign) < -0.0028
	var stretch_idx: float = floorf(s / 180.0)
	var h: float = sin(stretch_idx * 17.3 + side_sign * 41.9 + float(seed_val) * 3.7) * 43758.5453
	var r: float = h - floorf(h)

	if outer_danger and r < 0.72:
		return BarrierType.SILVER_METAL
	if side_sign > 0.0 and r > 0.62 and r < 0.80:
		return BarrierType.WOOD_RAIL
	if side_sign < 0.0 and r > 0.78 and r < 0.90:
		return BarrierType.DRY_STONE
	return BarrierType.OPEN_SHOULDER


static func build_delineators_and_barriers(
	s_start: float,
	s_end: float,
	spine: RoadSpine,
	seed_val: int
) -> Dictionary:
	var delin_transforms_amber: Array[Transform3D] = []
	var delin_transforms_white: Array[Transform3D] = []
	var rail_transforms: Array[Transform3D] = []
	var stone_transforms: Array[Transform3D] = []
	var wood_transforms: Array[Transform3D] = []
	var total_sides := 0
	var metal_sides := 0

	# 12 m retroreflective delineators (world-locked integer stations)
	var d_idx_start := int(floorf(s_start / DELINEATOR_SPACING_M))
	var d_idx_end := int(ceilf(s_end / DELINEATOR_SPACING_M))
	for idx in range(d_idx_start, d_idx_end):
		var ws := float(idx) * DELINEATOR_SPACING_M
		if ws < 8.0 or ws < s_start or ws >= s_end:
			continue
		var sp := spine.sample_at_s(ws)
		var pos: Vector3 = sp["pos"]
		var fwd: Vector3 = sp["forward"]
		var up: Vector3 = sp["up"]
		var right := fwd.cross(up).normalized()
		var eff_hw := float(sp["base_hw"]) + float(sp["pullout"]) * WorldConfig.PULLOUT_EXTRA_W
		var lat_off := eff_hw + 0.85

		for side_sign: float in [-1.0, 1.0]:
			var bt := classify_barrier_for_side(ws, float(sp["curvature"]), side_sign, seed_val)
			if bt != BarrierType.OPEN_SHOULDER:
				continue
			var p: Vector3 = pos + right * (side_sign * lat_off) + Vector3(0.0, 0.45, 0.0)
			var basis := Basis(right, up, -fwd).orthonormalized()
			var xf := Transform3D(basis, p)
			if side_sign > 0.0:
				delin_transforms_amber.append(xf)
			else:
				delin_transforms_white.append(xf)

	# 4 m barrier segments (world-locked integer stations)
	var b_idx_start := int(floorf(s_start / BARRIER_SEGMENT_M))
	var b_idx_end := int(ceilf(s_end / BARRIER_SEGMENT_M))
	for idx in range(b_idx_start, b_idx_end):
		var ws := float(idx) * BARRIER_SEGMENT_M
		if ws < 8.0 or ws < s_start or ws >= s_end:
			continue
		var sp := spine.sample_at_s(ws)
		var pos: Vector3 = sp["pos"]
		var fwd: Vector3 = sp["forward"]
		var up: Vector3 = sp["up"]
		var right := fwd.cross(up).normalized()
		var eff_hw := float(sp["base_hw"]) + float(sp["pullout"]) * WorldConfig.PULLOUT_EXTRA_W
		var lat_off := eff_hw + 1.15
		var basis := Basis(right, up, -fwd).orthonormalized()

		for side_sign: float in [-1.0, 1.0]:
			total_sides += 1
			var bt := classify_barrier_for_side(ws, float(sp["curvature"]), side_sign, seed_val)
			if bt == BarrierType.SILVER_METAL:
				metal_sides += 1
				var p: Vector3 = pos + right * (side_sign * lat_off) + Vector3(0.0, 0.48, 0.0)
				rail_transforms.append(Transform3D(basis, p))
			elif bt == BarrierType.WOOD_RAIL:
				var p: Vector3 = pos + right * (side_sign * lat_off) + Vector3(0.0, 0.42, 0.0)
				wood_transforms.append(Transform3D(basis, p))
			elif bt == BarrierType.DRY_STONE:
				var p: Vector3 = pos + right * (side_sign * (lat_off + 0.15)) + Vector3(0.0, 0.38, 0.0)
				stone_transforms.append(Transform3D(basis, p))

	return {
		"amber": delin_transforms_amber,
		"white": delin_transforms_white,
		"rail": rail_transforms,
		"wood": wood_transforms,
		"stone": stone_transforms,
		"metal_ratio": float(metal_sides) / maxf(float(total_sides), 1.0),
	}


static func create_multimesh_node(mesh: Mesh, xforms: Array[Transform3D], mat: Material, node_name: String) -> MultiMeshInstance3D:
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.instance_count = xforms.size()
	mm.mesh = mesh
	for i in range(xforms.size()):
		mm.set_instance_transform(i, xforms[i])
	var mmi := MultiMeshInstance3D.new()
	mmi.multimesh = mm
	mmi.material_override = mat
	mmi.name = node_name
	return mmi
