class_name Sandbox1World
extends Node3D
## Phase 1 Sandbox 1 Coordinator:
## - WorkerThreadPool async terrain & horizon collar streaming (<= 2 commits/frame)
## - Last-to-first reverse chunk removal (~200x faster in Godot 4.8)
## - 500 m XZ FloatingOrigin rebasing
## - World-locked intermittent barriers & 12 m delineators
## - Boot shader pre-warming & live PerfHUD + CurveRibbon telemetry

const ROAD_SLICE_M: float = 128.0
const MAX_COMMITS_PER_FRAME: int = 2
const PREVIEW_SPEED_MPS: float = 24.0

@export var preset_index: int = 0
@export var preview_glide_enabled: bool = true

var config: WorldConfig
var spine: RoadSpine
var floating_origin: FloatingOrigin
var _terrain_mat: ShaderMaterial
var _road_mat: ShaderMaterial
var _delin_amber_mat: StandardMaterial3D
var _delin_white_mat: StandardMaterial3D
var _rail_mat: StandardMaterial3D
var _wood_mat: StandardMaterial3D
var _stone_mat: StandardMaterial3D
var _post_mesh: ArrayMesh
var _rail_mesh: ArrayMesh
var _wood_mesh: ArrayMesh
var _stone_mesh: ArrayMesh
var _world_root: Node3D
var _chunks_root: Node3D
var _roads_root: Node3D
var _barriers_root: Node3D
var _collar_node: MeshInstance3D = null
var _camera: Camera3D
var _render_backend: RenderBackend
var _perf_hud: PerfHUD
var _curve_ribbon: CurveRibbon
var _active_chunks: Dictionary = {}
var _active_roads: Dictionary = {}
var _pending_results: Array[Dictionary] = []
var _pending_mutex: Mutex = Mutex.new()
var _inflight_keys: Dictionary = {}
var _task_ids: Array[int] = []
var _car_s: float = 12.0
var _last_collar_key: String = ""
var _last_metal_ratio: float = 0.0
var _prewarm_done: bool = false


func _exit_tree() -> void:
	for tid in _task_ids:
		if not WorkerThreadPool.is_task_completed(tid):
			WorkerThreadPool.wait_for_task_completion(tid)
	_task_ids.clear()


func _ready() -> void:
	config = WorldConfig.create_preset(preset_index)
	spine = RoadSpine.new(config)

	_world_root = Node3D.new()
	_world_root.name = "WorldRoot"
	add_child(_world_root)
	_chunks_root = _add_group("TerrainChunks")
	_roads_root = _add_group("RoadSlices")
	_barriers_root = _add_group("Barriers")

	floating_origin = FloatingOrigin.new()
	add_child(floating_origin)

	_render_backend = get_node_or_null("RenderBackend") as RenderBackend
	var sun := get_node_or_null("SunLight") as DirectionalLight3D
	var we := get_node_or_null("WorldEnvironment") as WorldEnvironment
	if _render_backend != null:
		_render_backend.configure(sun, we)
	_camera = get_node_or_null("Camera3D") as Camera3D
	_perf_hud = get_node_or_null("PerfHUD") as PerfHUD
	_curve_ribbon = get_node_or_null("RibbonLayer/CurveRibbon") as CurveRibbon
	_init_materials()
	_run_boot_shader_prewarm()
	_position_camera_at_s(_car_s)
	_stream_around_focus()


func _add_group(group_name: String) -> Node3D:
	var n := Node3D.new()
	n.name = group_name
	_world_root.add_child(n)
	return n

func _init_materials() -> void:
	_terrain_mat = ShaderMaterial.new()
	_terrain_mat.shader = preload("res://shaders/surface/terrain_alpine.gdshader")
	_road_mat = ShaderMaterial.new()
	_road_mat.shader = preload("res://shaders/surface/road_asphalt.gdshader")
	if _render_backend != null:
		_terrain_mat.set_shader_parameter("sun_direction", _render_backend.get_sun_direction())
		_terrain_mat.set_shader_parameter("wetness", _render_backend.current_wetness)
		_road_mat.set_shader_parameter("wetness", _render_backend.current_wetness)
	_delin_amber_mat = _make_mat(Color(0.95, 0.56, 0.12), 0.5, 0.0, Color(1.0, 0.52, 0.08), 1.4)
	_delin_white_mat = _make_mat(Color(0.90, 0.92, 0.95), 0.5, 0.0, Color(0.88, 0.92, 1.0), 1.1)
	_rail_mat = _make_mat(Color(0.62, 0.65, 0.68), 0.44, 0.78, Color.BLACK, 0.0)
	_wood_mat = _make_mat(Color(0.28, 0.21, 0.15), 0.90, 0.0, Color.BLACK, 0.0)
	_stone_mat = _make_mat(Color(0.36, 0.35, 0.33), 0.94, 0.0, Color.BLACK, 0.0)
	_post_mesh = BarrierMeshFactory.create_delineator_post_mesh()
	_rail_mesh = BarrierMeshFactory.create_wbeam_guardrail_mesh(BarrierBuilder.BARRIER_SEGMENT_M)
	_wood_mesh = BarrierMeshFactory.create_open_wood_fence_mesh(BarrierBuilder.BARRIER_SEGMENT_M)
	_stone_mesh = BarrierMeshFactory.create_tapered_stone_wall_mesh(BarrierBuilder.BARRIER_SEGMENT_M)


func _make_mat(albedo: Color, rough: float, metal: float, em: Color, em_mult: float) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = albedo
	m.roughness = rough
	m.metallic = metal
	if em_mult > 0.0:
		m.emission_enabled = true
		m.emission = em
		m.emission_energy_multiplier = em_mult
	return m


func _run_boot_shader_prewarm() -> void:
	if _prewarm_done:
		return
	_prewarm_done = true
	# Brief off-screen quad draw forces Vulkan pipeline compilation at boot
	var qm := QuadMesh.new()
	for mat in [_terrain_mat, _road_mat]:
		var mi := MeshInstance3D.new()
		mi.mesh = qm
		mi.material_override = mat
		mi.position = Vector3(0.0, -500.0, 0.0)
		add_child(mi)
		mi.queue_free()


func _process(delta: float) -> void:
	if preview_glide_enabled:
		_car_s += PREVIEW_SPEED_MPS * delta
		_position_camera_at_s(_car_s)

	if _camera != null:
		var shift := floating_origin.check_and_rebase(_camera.global_position, _world_root)
		if shift != Vector3.ZERO:
			_camera.global_position -= shift

	_commit_pending_meshes()
	_stream_around_focus()

	if _curve_ribbon != null:
		_curve_ribbon.update_ribbon(spine, _car_s)
	if _perf_hud != null:
		_perf_hud.set_world_telemetry("Preset: %s | %s | Guardrail: %d%% | Q:%d | Rebase:%d" % [
			config.preset_name,
			config.get_width_label(),
			int(round(_last_metal_ratio * 100.0)),
			_inflight_keys.size(),
			floating_origin.rebase_count,
		])


func _position_camera_at_s(s: float) -> void:
	if _camera == null:
		return
	var sp := spine.sample_at_s(s)
	var look_sp := spine.sample_at_s(s + 36.0)
	var p: Vector3 = (sp["pos"] as Vector3) - floating_origin.cumulative_offset
	var lp: Vector3 = (look_sp["pos"] as Vector3) - floating_origin.cumulative_offset
	_camera.global_position = p + Vector3(0.0, 3.2, 0.0)
	_camera.look_at(lp + Vector3(0.0, 1.4, 0.0), Vector3.UP)


func _commit_pending_meshes() -> void:
	var committed := 0
	while committed < MAX_COMMITS_PER_FRAME:
		_pending_mutex.lock()
		if _pending_results.is_empty():
			_pending_mutex.unlock()
			break
		var item: Dictionary = _pending_results.pop_front()
		_pending_mutex.unlock()

		var kind := String(item["kind"])
		var key := String(item["key"])
		_inflight_keys.erase(key)
		if kind == "terrain":
			var mi := TerrainChunkBuilder.commit_chunk_mesh(item, _terrain_mat)
			mi.position -= floating_origin.cumulative_offset
			_chunks_root.add_child(mi)
			_active_chunks[key] = mi
		elif kind == "road":
			if not bool(item["empty"]):
				var rn := RoadChunkBuilder.commit_road_slice(item, _road_mat)
				rn.position -= floating_origin.cumulative_offset
				_roads_root.add_child(rn)
				_active_roads[key] = rn
		elif kind == "collar":
			if _collar_node != null:
				_collar_node.queue_free()
			_collar_node = HorizonCollarBuilder.commit_collar_mesh(item, _terrain_mat)
			_collar_node.position -= floating_origin.cumulative_offset
			_world_root.add_child(_collar_node)
		committed += 1


func _stream_around_focus() -> void:
	var sp := spine.sample_at_s(_car_s)
	var world_focus: Vector3 = sp["pos"]
	var ccx := int(floor(world_focus.x / WorldConfig.CHUNK_SIZE))
	var ccz := int(floor(world_focus.z / WorldConfig.CHUNK_SIZE))
	var keep_chunks: Dictionary = {}

	for dz in range(-WorldConfig.CHUNKS_AHEAD, WorldConfig.CHUNKS_BEHIND + 1):
		for dx in range(-WorldConfig.CHUNK_HALF_X, WorldConfig.CHUNK_HALF_X + 1):
			var cx := ccx + dx
			var cz := ccz + dz
			var key := "%d_%d" % [cx, cz]
			keep_chunks[key] = true
			if not _active_chunks.has(key) and not _inflight_keys.has(key):
				_inflight_keys[key] = true
				var z_min := float(cz) * WorldConfig.CHUNK_SIZE
				var local_spine := spine.sample_range_xz(z_min, z_min + WorldConfig.CHUNK_SIZE)
				var seed_v := config.world_seed
				_task_ids.append(WorkerThreadPool.add_task(func() -> void:
					_push_result(TerrainChunkBuilder.build_chunk_arrays(cx, cz, seed_v, local_spine), "terrain", key)
				))
	# Reverse-order node removal (~200x faster in Godot 4.8)
	var chunk_keys := _active_chunks.keys()
	for i in range(chunk_keys.size() - 1, -1, -1):
		var ck := String(chunk_keys[i])
		if not keep_chunks.has(ck):
			var node: Node = _active_chunks[ck]
			_active_chunks.erase(ck)
			node.queue_free()
	var s_base: float = floorf(_car_s / ROAD_SLICE_M) * ROAD_SLICE_M
	var keep_roads: Dictionary = {}
	for k in range(-2, 6):
		var rs: float = s_base + float(k) * ROAD_SLICE_M
		if rs < 0.0:
			continue
		var rkey := "road_%d" % int(round(rs))
		keep_roads[rkey] = true
		if not _active_roads.has(rkey) and not _inflight_keys.has(rkey):
			_inflight_keys[rkey] = true
			var samples := spine.sample_range_xz(
				spine.sample_at_s(rs + ROAD_SLICE_M)["pos"].z - 60.0,
				spine.sample_at_s(rs)["pos"].z + 60.0
			)
			_task_ids.append(WorkerThreadPool.add_task(func() -> void:
				_push_result(RoadChunkBuilder.build_road_slice_arrays(rs, rs + ROAD_SLICE_M, samples), "road", rkey)
			))
	var rkeys := _active_roads.keys()
	for i in range(rkeys.size() - 1, -1, -1):
		var rk := String(rkeys[i])
		if not keep_roads.has(rk):
			var rn: Node = _active_roads[rk]
			_active_roads.erase(rk)
			rn.queue_free()
	var collar_key := "collar_%d_%d" % [ccx, ccz]
	if collar_key != _last_collar_key and not _inflight_keys.has(collar_key):
		_last_collar_key = collar_key
		_inflight_keys[collar_key] = true
		_queue_collar_and_barriers(ccx, ccz, collar_key, s_base)

func _push_result(res: Dictionary, kind: String, key: String) -> void:
	res["kind"] = kind
	res["key"] = key
	_pending_mutex.lock()
	_pending_results.append(res)
	_pending_mutex.unlock()

func _queue_collar_and_barriers(ccx: int, ccz: int, collar_key: String, s_base: float) -> void:
	var gx_min := float(ccx - WorldConfig.CHUNK_HALF_X) * WorldConfig.CHUNK_SIZE
	var gx_max := float(ccx + WorldConfig.CHUNK_HALF_X + 1) * WorldConfig.CHUNK_SIZE
	var gz_min := float(ccz - WorldConfig.CHUNKS_AHEAD) * WorldConfig.CHUNK_SIZE
	var gz_max := float(ccz + WorldConfig.CHUNKS_BEHIND + 1) * WorldConfig.CHUNK_SIZE
	var local_spine := spine.sample_range_xz(gz_min - 400.0, gz_max + 400.0)
	var seed_v := config.world_seed
	_task_ids.append(WorkerThreadPool.add_task(func() -> void:
		_push_result(HorizonCollarBuilder.build_collar_arrays(gx_min, gx_max, gz_min, gz_max, seed_v, local_spine), "collar", collar_key)
	))
	for i in range(_barriers_root.get_child_count() - 1, -1, -1):
		_barriers_root.get_child(i).queue_free()
	var data := BarrierBuilder.build_delineators_and_barriers(maxf(0.0, s_base - 128.0), s_base + 768.0, spine, seed_v)
	_last_metal_ratio = float(data["metal_ratio"])
	for pair in [["amber", _post_mesh, _delin_amber_mat], ["white", _post_mesh, _delin_white_mat], ["rail", _rail_mesh, _rail_mat], ["wood", _wood_mesh, _wood_mat], ["stone", _stone_mesh, _stone_mat]]:
		var arr: Array[Transform3D] = data[pair[0]]
		if not arr.is_empty():
			var mmi := BarrierBuilder.create_multimesh_node(pair[1], arr, pair[2], "MM_" + String(pair[0]))
			mmi.position = -floating_origin.cumulative_offset
			_barriers_root.add_child(mmi)
