class_name HorizonCollarBuilder
extends RefCounted
## 3.6 km Nested Square-to-Circle Clipmap Horizon Collar (1 draw call).
## Ring 0 traces the exact rectangular outer perimeter of the active chunk grid
## so there is a 0.00 m seam gap and zero exposed 16 m cut-off walls.

const RING_COUNT: int = 15
const OUTER_RADIUS_M: float = 3600.0


static func build_collar_arrays(
	grid_min_x: float,
	grid_max_x: float,
	grid_min_z: float,
	grid_max_z: float,
	seed_val: int,
	local_spine: Array[Dictionary]
) -> Dictionary:
	var center_x := (grid_min_x + grid_max_x) * 0.5
	var center_z := (grid_min_z + grid_max_z) * 0.5
	var half_w := (grid_max_x - grid_min_x) * 0.5
	var half_d := (grid_max_z - grid_min_z) * 0.5
	var segs_per_side := 36
	var ring_verts := segs_per_side * 4

	var total_verts := (RING_COUNT + 1) * ring_verts
	var verts := PackedVector3Array()
	var norms := PackedVector3Array()
	var uvs := PackedVector2Array()
	var cols := PackedColorArray()
	verts.resize(total_verts)
	norms.resize(total_verts)
	uvs.resize(total_verts)
	cols.resize(total_verts)

	var base_relief := 0.85
	var base_radius := Vector2(half_w, half_d).length()

	for r in range(RING_COUNT + 1):
		var t := float(r) / float(RING_COUNT)
		# Logarithmic expansion from exact active perimeter out to 3,600 m
		var exp_t := (pow(14.0, t) - 1.0) / 13.0
		var target_rad := lerpf(base_radius, OUTER_RADIUS_M, exp_t)
		var circle_morph := clampf(t * 1.45, 0.0, 1.0)
		circle_morph = circle_morph * circle_morph * (3.0 - 2.0 * circle_morph)

		for i in range(ring_verts):
			var side := i / segs_per_side
			var s_idx := i % segs_per_side
			var u := float(s_idx) / float(segs_per_side)
			var sq_x := 0.0
			var sq_z := 0.0
			match side:
				0: # North edge (-Z), west -> east
					sq_x = lerpf(-half_w, half_w, u)
					sq_z = -half_d
				1: # East edge (+X), north -> south
					sq_x = half_w
					sq_z = lerpf(-half_d, half_d, u)
				2: # South edge (+Z), east -> west
					sq_x = lerpf(half_w, -half_w, u)
					sq_z = half_d
				3: # West edge (-X), south -> north
					sq_x = -half_w
					sq_z = lerpf(half_d, -half_d, u)

			var dir := Vector2(sq_x, sq_z).normalized()
			var cx := dir.x * target_rad
			var cz := dir.y * target_rad
			var lx := lerpf(sq_x, cx, circle_morph)
			var lz := lerpf(sq_z, cz, circle_morph)
			var wx := center_x + lx
			var wz := center_z + lz

			var h := TerrainHeight.sample_height_with_local_spine(
				wx, wz, seed_val, local_spine, base_relief
			)
			# Rise into layered distant alpine massifs in outer rings
			if r > 0:
				var massif := exp_t * (140.0 + 180.0 * absf(sin(wx * 0.0009 + wz * 0.0007)))
				h += massif * 0.55

			var vi := r * ring_verts + i
			verts[vi] = Vector3(lx, h, lz)
			norms[vi] = Vector3.UP
			uvs[vi] = Vector2(wx * 0.02, wz * 0.02)
			var ao := lerpf(0.92, 0.72, exp_t)
			cols[vi] = Color(ao, ao, ao, 1.0)

	# Compute smooth upward-biased normals across rings
	for r in range(RING_COUNT + 1):
		var rp := maxi(r - 1, 0)
		var rn := mini(r + 1, RING_COUNT)
		for i in range(ring_verts):
			var ip := (i - 1 + ring_verts) % ring_verts
			var inxt := (i + 1) % ring_verts
			var t_tan := verts[r * ring_verts + inxt] - verts[r * ring_verts + ip]
			var t_rad := verts[rn * ring_verts + i] - verts[rp * ring_verts + i]
			var nvec := t_rad.cross(t_tan)
			if nvec.y < 0.0:
				nvec = -nvec
			norms[r * ring_verts + i] = nvec.normalized() if nvec.length_squared() > 0.0001 else Vector3.UP

	# CW front-face winding when viewed from +Y
	var indices := PackedInt32Array()
	indices.resize(RING_COUNT * ring_verts * 6)
	var ptr := 0
	for r in range(RING_COUNT):
		for i in range(ring_verts):
			var i_next := (i + 1) % ring_verts
			var i00 := r * ring_verts + i
			var i10 := r * ring_verts + i_next
			var i01 := (r + 1) * ring_verts + i
			var i11 := (r + 1) * ring_verts + i_next
			indices[ptr] = i00
			indices[ptr + 1] = i10
			indices[ptr + 2] = i11
			indices[ptr + 3] = i00
			indices[ptr + 4] = i11
			indices[ptr + 5] = i01
			ptr += 6

	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = verts
	arrays[Mesh.ARRAY_NORMAL] = norms
	arrays[Mesh.ARRAY_TEX_UV] = uvs
	arrays[Mesh.ARRAY_COLOR] = cols
	arrays[Mesh.ARRAY_INDEX] = indices
	return {
		"origin": Vector3(center_x, 0.0, center_z),
		"arrays": arrays,
	}


static func commit_collar_mesh(payload: Dictionary, material: Material) -> MeshInstance3D:
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, payload["arrays"])
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.material_override = material
	mi.position = payload["origin"]
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mi.name = "HorizonCollar"
	return mi
