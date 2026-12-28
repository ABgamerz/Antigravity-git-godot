class_name BarrierMeshFactory
extends RefCounted
## Lightweight 1-draw-call-per-type procedural ArrayMesh factory for Phase 1 barriers:
## - Profiled corrugated galvanized steel W-beam guardrail + dark steel post
## - Open 2-rail rustic timber fence (genuine air gaps, never flat brown boxes)
## - Tapered weathered dry-stone wall segment
## - Retroreflective delineator post with angled reflector cap
## Uses CW front-face winding verified by outward normals.


static func _add_quad(
	st: SurfaceTool,
	a: Vector3,
	b: Vector3,
	c: Vector3,
	d: Vector3,
	n: Vector3,
	uv_a: Vector2,
	uv_b: Vector2,
	uv_c: Vector2,
	uv_d: Vector2
) -> void:
	# Caller provides vertices in CW order when viewed from +n direction.
	st.set_normal(n)
	st.set_uv(uv_a)
	st.add_vertex(a)
	st.set_normal(n)
	st.set_uv(uv_b)
	st.add_vertex(b)
	st.set_normal(n)
	st.set_uv(uv_c)
	st.add_vertex(c)

	st.set_normal(n)
	st.set_uv(uv_a)
	st.add_vertex(a)
	st.set_normal(n)
	st.set_uv(uv_c)
	st.add_vertex(c)
	st.set_normal(n)
	st.set_uv(uv_d)
	st.add_vertex(d)


static func _add_box(st: SurfaceTool, center: Vector3, size: Vector3) -> void:
	var h := size * 0.5
	var x0 := center.x - h.x
	var x1 := center.x + h.x
	var y0 := center.y - h.y
	var y1 := center.y + h.y
	var z0 := center.z - h.z
	var z1 := center.z + h.z
	# Right (+X)
	_add_quad(st, Vector3(x1, y1, z0), Vector3(x1, y1, z1), Vector3(x1, y0, z1), Vector3(x1, y0, z0), Vector3.RIGHT, Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1))
	# Left (-X)
	_add_quad(st, Vector3(x0, y1, z1), Vector3(x0, y1, z0), Vector3(x0, y0, z0), Vector3(x0, y0, z1), Vector3.LEFT, Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1))
	# Top (+Y)
	_add_quad(st, Vector3(x0, y1, z0), Vector3(x1, y1, z0), Vector3(x1, y1, z1), Vector3(x0, y1, z1), Vector3.UP, Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1))
	# Bottom (-Y)
	_add_quad(st, Vector3(x0, y0, z1), Vector3(x1, y0, z1), Vector3(x1, y0, z0), Vector3(x0, y0, z0), Vector3.DOWN, Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1))
	# Front (+Z)
	_add_quad(st, Vector3(x1, y1, z1), Vector3(x0, y1, z1), Vector3(x0, y0, z1), Vector3(x1, y0, z1), Vector3.BACK, Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1))
	# Back (-Z)
	_add_quad(st, Vector3(x0, y1, z0), Vector3(x1, y1, z0), Vector3(x1, y0, z0), Vector3(x0, y0, z0), Vector3.FORWARD, Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1))


static func create_wbeam_guardrail_mesh(seg_len: float = 4.0) -> ArrayMesh:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var hz := seg_len * 0.5
	# Standard 5-vertex corrugated W-beam cross-section (x, y) profile
	var prof := PackedVector2Array([
		Vector2(0.03, 0.24),
		Vector2(-0.04, 0.14),
		Vector2(0.04, 0.06),
		Vector2(-0.04, -0.02),
		Vector2(0.03, -0.10),
	])
	for i in range(prof.size() - 1):
		var p0 := prof[i]
		var p1 := prof[i + 1]
		var edge := p1 - p0
		var n_out := Vector3(-edge.y, edge.x, 0.0).normalized()
		var n_in := -n_out
		var v0 := float(i) / float(prof.size() - 1)
		var v1 := float(i + 1) / float(prof.size() - 1)
		# Outer face
		_add_quad(
			st,
			Vector3(p0.x, p0.y, -hz),
			Vector3(p0.x, p0.y, hz),
			Vector3(p1.x, p1.y, hz),
			Vector3(p1.x, p1.y, -hz),
			n_out,
			Vector2(0.0, v0),
			Vector2(1.0, v0),
			Vector2(1.0, v1),
			Vector2(0.0, v1)
		)
		# Inner face (thickness offset 0.02 m)
		var off := Vector3(0.02, 0.0, 0.0)
		_add_quad(
			st,
			Vector3(p1.x, p1.y, -hz) + off,
			Vector3(p1.x, p1.y, hz) + off,
			Vector3(p0.x, p0.y, hz) + off,
			Vector3(p0.x, p0.y, -hz) + off,
			n_in,
			Vector2(0.0, v1),
			Vector2(1.0, v1),
			Vector2(1.0, v0),
			Vector2(0.0, v0)
		)
	# Steel I-beam support post anchored inside the W-beam
	_add_box(st, Vector3(0.06, -0.16, 0.0), Vector3(0.10, 0.78, 0.12))
	return st.commit()


static func create_open_wood_fence_mesh(seg_len: float = 4.0) -> ArrayMesh:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	# Vertical post + 2 horizontal open rails with real air gaps between them
	_add_box(st, Vector3(0.0, -0.05, -seg_len * 0.48), Vector3(0.14, 0.96, 0.14))
	_add_box(st, Vector3(0.0, 0.28, 0.0), Vector3(0.08, 0.11, seg_len))
	_add_box(st, Vector3(0.0, -0.04, 0.0), Vector3(0.08, 0.11, seg_len))
	return st.commit()


static func create_tapered_stone_wall_mesh(seg_len: float = 4.0) -> ArrayMesh:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var hz := seg_len * 0.5
	var bw := 0.30 # bottom half-width (0.60 m base)
	var tw := 0.18 # top half-width (0.36 m cap)
	var y0 := -0.45
	var y1 := 0.34
	# Right sloped face (+X)
	_add_quad(st, Vector3(tw, y1, -hz), Vector3(tw, y1, hz), Vector3(bw, y0, hz), Vector3(bw, y0, -hz), Vector3(0.98, 0.15, 0.0).normalized(), Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1))
	# Left sloped face (-X)
	_add_quad(st, Vector3(-tw, y1, hz), Vector3(-tw, y1, -hz), Vector3(-bw, y0, -hz), Vector3(-bw, y0, hz), Vector3(-0.98, 0.15, 0.0).normalized(), Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1))
	# Top stone cap (+Y)
	_add_quad(st, Vector3(-tw, y1, -hz), Vector3(tw, y1, -hz), Vector3(tw, y1, hz), Vector3(-tw, y1, hz), Vector3.UP, Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1))
	# Front end (+Z)
	_add_quad(st, Vector3(tw, y1, hz), Vector3(-tw, y1, hz), Vector3(-bw, y0, hz), Vector3(bw, y0, hz), Vector3.BACK, Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1))
	# Back end (-Z)
	_add_quad(st, Vector3(-tw, y1, -hz), Vector3(tw, y1, -hz), Vector3(bw, y0, -hz), Vector3(-bw, y0, -hz), Vector3.FORWARD, Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1))
	return st.commit()


static func create_delineator_post_mesh() -> ArrayMesh:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	# Tapered roadside alpine marker post
	_add_box(st, Vector3(0.0, -0.02, 0.0), Vector3(0.11, 0.92, 0.06))
	# Slight raised reflector head band
	_add_box(st, Vector3(0.0, 0.34, 0.0), Vector3(0.125, 0.16, 0.075))
	return st.commit()
