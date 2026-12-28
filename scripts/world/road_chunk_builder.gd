class_name RoadChunkBuilder
extends RefCounted
## Pure-array WorkerThreadPool-safe road ribbon builder.
## Uses static var for PackedFloat32Array (never const per MASTER_RULES.md Rule 5.6),
## extrudes -6.0 m solid embankment skirts, packs MUTCD vertex data,
## and produces Jolt ConcavePolygonShape3D faces across inner drivable strips.

static var PROFILE_DROPS: PackedFloat32Array = PackedFloat32Array([-6.0, -0.07, 0.0, 0.0, 0.0, -0.07, -6.0])
static var PROFILE_US: PackedFloat32Array = PackedFloat32Array([0.0, 0.08, 0.22, 0.5, 0.78, 0.92, 1.0])


static func build_road_slice_arrays(
	s_start: float,
	s_end: float,
	samples: Array[Dictionary]
) -> Dictionary:
	var slice_samples: Array[Dictionary] = []
	for sp in samples:
		var s_val := float(sp["s"])
		if s_val >= s_start - 0.1 and s_val <= s_end + 0.1:
			slice_samples.append(sp)
	if slice_samples.size() < 2:
		return {"empty": true}

	var origin: Vector3 = slice_samples[0]["pos"]
	var cols := WorldConfig.ROAD_COLS
	var rows := slice_samples.size()
	var vcount := rows * cols

	var verts := PackedVector3Array()
	var norms := PackedVector3Array()
	var uvs := PackedVector2Array()
	var uv2s := PackedVector2Array()
	var colors := PackedColorArray()
	verts.resize(vcount)
	norms.resize(vcount)
	uvs.resize(vcount)
	uv2s.resize(vcount)
	colors.resize(vcount)

	for r in range(rows):
		var sp: Dictionary = slice_samples[r]
		var s_val := float(sp["s"])
		var pos: Vector3 = sp["pos"]
		var right: Vector3 = sp["right"]
		var up: Vector3 = sp["up"]
		var base_hw := float(sp["base_hw"])
		var pullout := float(sp["pullout"])
		var eff_hw := base_hw + pullout * WorldConfig.PULLOUT_EXTRA_W
		var sh_hw := eff_hw + WorldConfig.SHOULDER_EXTRA
		var k := absf(float(sp["curvature"]))
		var double_yellow := clampf((k - 0.0018) / 0.0008, 0.0, 1.0)
		var center_alpha := clampf((base_hw - 2.55) / 0.50, 0.0, 1.0)

		var lats := PackedFloat32Array([
			-sh_hw - 1.2,
			-sh_hw,
			-eff_hw,
			0.0,
			eff_hw,
			sh_hw,
			sh_hw + 1.2,
		])
		for c in range(cols):
			var vi := r * cols + c
			var lat := lats[c]
			var drop := PROFILE_DROPS[c]
			if c == 3:
				drop += WorldConfig.ROAD_CROWN
			var p_world := pos + right * lat + up * drop
			verts[vi] = p_world - origin
			var nvec := up
			if c == 0:
				nvec = (-right * 0.82 + up * 0.57).normalized()
			elif c == cols - 1:
				nvec = (right * 0.82 + up * 0.57).normalized()
			norms[vi] = nvec
			uvs[vi] = Vector2(PROFILE_US[c], s_val)
			uv2s[vi] = Vector2(lat, base_hw)
			colors[vi] = Color(
				center_alpha,
				clampf(eff_hw / 12.0, 0.0, 1.0),
				clampf(pullout, 0.0, 1.0),
				double_yellow
			)

	# CW front-face winding when moving forward along -Z with +X right:
	# Row r is closer (+Z), row r+1 is ahead (-Z).
	# (i00, i01, i11) goes (left,+Z) -> (left,-Z) -> (right,-Z) = CW viewed from +Y.
	var indices := PackedInt32Array()
	indices.resize((rows - 1) * (cols - 1) * 6)
	var col_faces := PackedVector3Array()
	col_faces.resize((rows - 1) * 4 * 6)
	var idx_ptr := 0
	var face_ptr := 0
	for r in range(rows - 1):
		for c in range(cols - 1):
			var i00 := r * cols + c
			var i10 := i00 + 1
			var i01 := i00 + cols
			var i11 := i01 + 1
			indices[idx_ptr] = i00
			indices[idx_ptr + 1] = i01
			indices[idx_ptr + 2] = i11
			indices[idx_ptr + 3] = i00
			indices[idx_ptr + 4] = i11
			indices[idx_ptr + 5] = i10
			idx_ptr += 6
			# Jolt collider covers inner 4 drivable strips (cols 1..4)
			if c >= 1 and c <= 4:
				col_faces[face_ptr] = verts[i00]
				col_faces[face_ptr + 1] = verts[i01]
				col_faces[face_ptr + 2] = verts[i11]
				col_faces[face_ptr + 3] = verts[i00]
				col_faces[face_ptr + 4] = verts[i11]
				col_faces[face_ptr + 5] = verts[i10]
				face_ptr += 6

	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = verts
	arrays[Mesh.ARRAY_NORMAL] = norms
	arrays[Mesh.ARRAY_TEX_UV] = uvs
	arrays[Mesh.ARRAY_TEX_UV2] = uv2s
	arrays[Mesh.ARRAY_COLOR] = colors
	arrays[Mesh.ARRAY_INDEX] = indices
	return {
		"empty": false,
		"s_start": s_start,
		"origin": origin,
		"arrays": arrays,
		"col_faces": col_faces,
	}


static func commit_road_slice(payload: Dictionary, material: Material) -> Node3D:
	var root := Node3D.new()
	root.position = payload["origin"]
	root.name = "Road_%d" % int(round(float(payload["s_start"])))

	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, payload["arrays"])
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.material_override = material
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	root.add_child(mi)

	var body := StaticBody3D.new()
	var shape := ConcavePolygonShape3D.new()
	shape.set_faces(payload["col_faces"])
	var col_shape := CollisionShape3D.new()
	col_shape.shape = shape
	body.add_child(col_shape)
	root.add_child(body)
	return root
