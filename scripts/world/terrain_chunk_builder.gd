class_name TerrainChunkBuilder
extends RefCounted
## Pure-array WorkerThreadPool-safe terrain chunk builder.
## Uses a padded (subdivs + 3) grid for bit-identical cross-chunk normals
## and verifies CW front-face winding on every quad.


static func build_chunk_arrays(
	cx: int,
	cz: int,
	seed_val: int,
	local_spine: Array[Dictionary]
) -> Dictionary:
	var n := WorldConfig.TERRAIN_SUBDIVS
	var size := WorldConfig.CHUNK_SIZE
	var step := size / float(n)
	var pad := n + 3
	var origin_x := float(cx) * size
	var origin_z := float(cz) * size

	# Padded height grid for seamless cross-chunk normals & concavity AO
	var heights := PackedFloat32Array()
	heights.resize(pad * pad)
	for gz in range(pad):
		var wz := origin_z + float(gz - 1) * step
		for gx in range(pad):
			var wx := origin_x + float(gx - 1) * step
			heights[gz * pad + gx] = TerrainHeight.sample_height_with_local_spine(
				wx, wz, seed_val, local_spine
			)

	var vcount := (n + 1) * (n + 1)
	var verts := PackedVector3Array()
	var norms := PackedVector3Array()
	var uvs := PackedVector2Array()
	var cols := PackedColorArray()
	verts.resize(vcount)
	norms.resize(vcount)
	uvs.resize(vcount)
	cols.resize(vcount)

	for z in range(n + 1):
		for x in range(n + 1):
			var vi := z * (n + 1) + x
			var gx := x + 1
			var gz := z + 1
			var h_c := heights[gz * pad + gx]
			var h_l := heights[gz * pad + (gx - 1)]
			var h_r := heights[gz * pad + (gx + 1)]
			var h_u := heights[(gz - 1) * pad + gx]
			var h_d := heights[(gz + 1) * pad + gx]
			var lx := float(x) * step
			var lz := float(z) * step
			verts[vi] = Vector3(lx, h_c, lz)
			var nvec := Vector3(h_l - h_r, 2.0 * step, h_u - h_d).normalized()
			norms[vi] = nvec
			uvs[vi] = Vector2((origin_x + lx) * 0.125, (origin_z + lz) * 0.125)
			var ao := TerrainHeight.compute_concavity_ao(h_c, h_l, h_r, h_d, h_u)
			cols[vi] = Color(ao, ao, ao, 1.0)

	# CW front-face winding when viewed from +Y: (i00, i10, i11) and (i00, i11, i01)
	var indices := PackedInt32Array()
	indices.resize(n * n * 6)
	var ptr := 0
	for z in range(n):
		for x in range(n):
			var i00 := z * (n + 1) + x
			var i10 := i00 + 1
			var i01 := i00 + (n + 1)
			var i11 := i01 + 1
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
		"cx": cx,
		"cz": cz,
		"origin": Vector3(origin_x, 0.0, origin_z),
		"arrays": arrays,
	}


static func commit_chunk_mesh(payload: Dictionary, material: Material) -> MeshInstance3D:
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, payload["arrays"])
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.material_override = material
	mi.position = payload["origin"]
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
	mi.name = "Terrain_%d_%d" % [payload["cx"], payload["cz"]]
	return mi
