class_name RoadSpine
extends RefCounted
## Unbounded infinite forward AASHTO clothoid road spine (Road-Spine-First).
## Guarantees monotonic -Z progression (soft heading clamp 1.16 * tanh),
## bounded grades <= 8.2%, and mutex-safe queries for WorkerThreadPool.

const STEP_M: float = 2.0
const HEADING_CLAMP_RAD: float = 1.16
const ELEV_SMOOTH_RADIUS: int = 4

var config: WorldConfig
var _mutex: Mutex = Mutex.new()
var _samples: Array[Dictionary] = []
var _corridor_table: Array[Dictionary] = []


func _init(cfg: WorldConfig) -> void:
	config = cfg
	_generate_initial_corridors()
	var s0 := {
		"s": 0.0,
		"pos": Vector3(0.0, 24.0, 0.0),
		"heading": 0.0,
		"curvature": 0.0,
		"bank": 0.0,
		"base_hw": _compute_base_hw(0.0),
		"pullout": 0.0,
		"relief": _compute_relief_blend(0.0),
		"forward": Vector3(0.0, 0.0, -1.0),
		"right": Vector3(1.0, 0.0, 0.0),
		"up": Vector3(0.0, 1.0, 0.0),
	}
	_samples.append(s0)
	ensure_ahead(2400.0)


func _hash1(n: float) -> float:
	var x := sin(n * 127.1 + float(config.world_seed) * 311.7) * 43758.5453123
	return x - floor(x)


func _smoothstep(edge0: float, edge1: float, x: float) -> float:
	var t := clampf((x - edge0) / maxf(edge1 - edge0, 0.0001), 0.0, 1.0)
	return t * t * (3.0 - 2.0 * t)


func _generate_initial_corridors() -> void:
	var s_cursor := 0.0
	var idx := 0
	var hws := [
		WorldConfig.HW_WIDE_TWO_LANE,
		WorldConfig.HW_TWO_LANE,
		WorldConfig.HW_MID_TOUGE,
		WorldConfig.HW_ONE_LANE,
	]
	while idx < 24:
		var r := _hash1(float(idx) * 1.37 + 0.13)
		var len_m := lerpf(WorldConfig.AUTO_CORRIDOR_MIN_M, WorldConfig.AUTO_CORRIDOR_MAX_M, r)
		var hw_idx := int(floor(_hash1(float(idx) * 2.91 + 0.41) * 4.0)) % 4
		_corridor_table.append({
			"s_start": s_cursor,
			"s_end": s_cursor + len_m,
			"hw": float(hws[hw_idx]),
		})
		s_cursor += len_m
		idx += 1


func _ensure_corridors(target_s: float) -> void:
	while _corridor_table.is_empty() or float(_corridor_table[_corridor_table.size() - 1]["s_end"]) < target_s + 6000.0:
		var idx := _corridor_table.size()
		var s_cursor := float(_corridor_table[idx - 1]["s_end"])
		var r := _hash1(float(idx) * 1.37 + 0.13)
		var len_m := lerpf(WorldConfig.AUTO_CORRIDOR_MIN_M, WorldConfig.AUTO_CORRIDOR_MAX_M, r)
		var hw_idx := int(floor(_hash1(float(idx) * 2.91 + 0.41) * 4.0)) % 4
		var hw := WorldConfig.HW_TWO_LANE
		match hw_idx:
			0: hw = WorldConfig.HW_WIDE_TWO_LANE
			1: hw = WorldConfig.HW_TWO_LANE
			2: hw = WorldConfig.HW_MID_TOUGE
			3: hw = WorldConfig.HW_ONE_LANE
		_corridor_table.append({
			"s_start": s_cursor,
			"s_end": s_cursor + len_m,
			"hw": hw,
		})


func _compute_base_hw(s: float) -> float:
	if config.width_mode != WorldConfig.WidthMode.AUTO_MORPHING:
		return config.get_fixed_half_width()
	_ensure_corridors(s)
	for i in range(_corridor_table.size()):
		var c: Dictionary = _corridor_table[i]
		var s_start := float(c["s_start"])
		var s_end := float(c["s_end"])
		if s >= s_start and s <= s_end:
			var hw := float(c["hw"])
			if i > 0 and s - s_start < WorldConfig.AUTO_TAPER_M:
				var prev_hw := float(_corridor_table[i - 1]["hw"])
				var t := _smoothstep(0.0, WorldConfig.AUTO_TAPER_M, s - s_start)
				return lerpf(prev_hw, hw, t)
			return hw
	return WorldConfig.HW_TWO_LANE


func _compute_relief_blend(s: float) -> float:
	match config.terrain_relief:
		WorldConfig.TerrainRelief.HIGHLAND_VALLEY:
			return 0.35
		WorldConfig.TerrainRelief.ROLLING_HILLS:
			return 0.62
		WorldConfig.TerrainRelief.TRUE_MOUNTAINS:
			return 1.0
	# C-infinity 120-degree shifted squared-cosine blend (zero modulo wrap cliffs)
	var ph := s * 0.00028 + float(config.world_seed) * 0.17
	var w0 := cos(ph)
	var w1 := cos(ph + 2.0943951)
	var w2 := cos(ph + 4.1887902)
	var num := (w0 * w0) * 0.55 + (w1 * w1) * 1.05 + (w2 * w2) * 1.45
	var den := (w0 * w0) + (w1 * w1) + (w2 * w2)
	return clampf(num / maxf(den, 0.001) - 0.18, 0.35, 1.0)


func _compute_pullout_factor(s: float) -> float:
	if s < 160.0:
		return 0.0
	var rem := fmod(s, WorldConfig.PULLOUT_INTERVAL)
	var half_len := WorldConfig.PULLOUT_LENGTH * 0.5
	var dist := absf(rem - WorldConfig.PULLOUT_INTERVAL * 0.5)
	if dist >= half_len:
		return 0.0
	return 0.5 * (1.0 + cos(PI * dist / half_len))


func _compute_target_curvature(s: float) -> float:
	var amp := 0.0042
	var seg_len := 240.0
	match config.road_style:
		WorldConfig.RoadStyle.FAST_SWEEPER:
			amp = 0.0032
			seg_len = 340.0
		WorldConfig.RoadStyle.GENTLE_FLOW:
			amp = 0.0046
			seg_len = 280.0
		WorldConfig.RoadStyle.WINDING:
			amp = 0.0072
			seg_len = 190.0
		WorldConfig.RoadStyle.SWITCHBACK:
			amp = 0.0115
			seg_len = 140.0
		WorldConfig.RoadStyle.AUTO_MIXED:
			var wave := 0.5 + 0.5 * sin(s * 0.00045 + float(config.world_seed) * 0.31)
			amp = lerpf(0.0030, 0.0088, wave)
			seg_len = lerpf(320.0, 175.0, wave)
	# Piecewise AASHTO element: straight -> clothoid entry -> circular arc -> clothoid exit
	var seg_idx: float = floorf(s / seg_len)
	var u: float = (s - seg_idx * seg_len) / seg_len
	var dir: float = 1.0 if _hash1(seg_idx * 3.17 + 0.7) > 0.5 else -1.0
	var mag: float = lerpf(0.35, 1.0, _hash1(seg_idx * 5.43 + 1.9))
	if u < 0.14 or u > 0.86:
		return 0.0
	var inner: float = (u - 0.14) / 0.72
	var clothoid := 1.0
	if inner < 0.28:
		clothoid = inner / 0.28
	elif inner > 0.72:
		clothoid = (1.0 - inner) / 0.28
	return dir * amp * mag * clampf(clothoid, 0.0, 1.0)


func _compute_target_grade(s: float) -> float:
	var ph := s * 0.0014 + float(config.world_seed) * 0.43
	var g := sin(ph) * 0.042 + sin(ph * 2.31 + 1.1) * 0.024 + cos(ph * 0.53) * 0.015
	return clampf(g, -WorldConfig.MAX_GRADE, WorldConfig.MAX_GRADE)


func ensure_ahead(target_s: float) -> void:
	_mutex.lock()
	var prev_count := _samples.size()
	while float(_samples[_samples.size() - 1]["s"]) < target_s:
		var last: Dictionary = _samples[_samples.size() - 1]
		var s := float(last["s"]) + STEP_M
		var k_raw := _compute_target_curvature(s)
		var heading_prev := float(last["heading"])
		# Soft heading clamp guarantees monotonic -Z progression (zero self-intersection)
		var h_unclamped := heading_prev + k_raw * STEP_M
		var heading := HEADING_CLAMP_RAD * tanh(h_unclamped / HEADING_CLAMP_RAD)
		var eff_k := (heading - heading_prev) / STEP_M
		var grade := _compute_target_grade(s)
		var fwd := Vector3(sin(heading), 0.0, -cos(heading)).normalized()
		var last_pos: Vector3 = last["pos"]
		var pos := last_pos + fwd * STEP_M + Vector3(0.0, grade * STEP_M, 0.0)
		var pullout := _compute_pullout_factor(s)
		var bank := clampf(-eff_k * 12.5, -WorldConfig.MAX_BANK_RAD, WorldConfig.MAX_BANK_RAD)
		bank *= (1.0 - 0.65 * pullout)
		var right_flat := Vector3(cos(heading), 0.0, sin(heading)).normalized()
		var right := (right_flat * cos(bank) + Vector3.UP * sin(bank)).normalized()
		var up := right.cross(fwd).normalized()
		_samples.append({
			"s": s,
			"pos": pos,
			"heading": heading,
			"curvature": eff_k,
			"bank": bank,
			"base_hw": _compute_base_hw(s),
			"pullout": pullout,
			"relief": _compute_relief_blend(s),
			"forward": fwd,
			"right": right,
			"up": up,
		})
	if _samples.size() > prev_count:
		_smooth_elevations(maxi(0, prev_count - ELEV_SMOOTH_RADIUS - 2), _samples.size() - 1)
	_mutex.unlock()


func _smooth_elevations(start_idx: int, end_idx: int) -> void:
	# 9-point moving average kills vertical grade kinks
	var raw_y := PackedFloat32Array()
	var span := end_idx - start_idx + 1
	raw_y.resize(span)
	for i in range(span):
		var p: Vector3 = _samples[start_idx + i]["pos"]
		raw_y[i] = p.y
	for i in range(start_idx, end_idx + 1):
		var acc := 0.0
		var cnt := 0.0
		for k in range(-ELEV_SMOOTH_RADIUS, ELEV_SMOOTH_RADIUS + 1):
			var j := i + k
			if j >= start_idx and j <= end_idx:
				acc += raw_y[j - start_idx]
				cnt += 1.0
		var p: Vector3 = _samples[i]["pos"]
		p.y = acc / maxf(cnt, 1.0)
		_samples[i]["pos"] = p


func sample_at_s(s: float) -> Dictionary:
	ensure_ahead(s + 128.0)
	_mutex.lock()
	var idx := clampi(int(round(s / STEP_M)), 0, _samples.size() - 1)
	var out: Dictionary = _samples[idx].duplicate()
	_mutex.unlock()
	return out


func sample_range_xz(z_min: float, z_max: float) -> Array[Dictionary]:
	# Returns spine samples covering [z_min - margin, z_max + margin]
	_mutex.lock()
	var last_p: Vector3 = _samples[_samples.size() - 1]["pos"]
	_mutex.unlock()
	if last_p.z > z_min - 200.0:
		ensure_ahead(float(_samples.size()) * STEP_M + (last_p.z - z_min) + 600.0)
	_mutex.lock()
	var result: Array[Dictionary] = []
	var margin := 80.0
	for i in range(_samples.size()):
		var p: Vector3 = _samples[i]["pos"]
		if p.z <= z_max + margin and p.z >= z_min - margin:
			result.append(_samples[i])
	_mutex.unlock()
	return result


func get_total_length_m() -> float:
	_mutex.lock()
	var length := float(_samples.size() - 1) * STEP_M
	_mutex.unlock()
	return length


func query_closest_to_xz(vx: float, vz: float) -> Dictionary:
	var best_d2 := 1.0e20
	var best_sample: Dictionary = {}
	_mutex.lock()
	for i in range(_samples.size()):
		var sp: Dictionary = _samples[i]
		var p: Vector3 = sp["pos"]
		var dx := vx - p.x
		var dz := vz - p.z
		var d2 := dx * dx + dz * dz
		if d2 < best_d2:
			best_d2 = d2
			best_sample = sp
	_mutex.unlock()
	if best_sample.is_empty():
		return {"dist": 9999.0, "signed_lat": 0.0, "sample": {}}
	var sp_pos: Vector3 = best_sample["pos"]
	var r: Vector3 = best_sample["right"]
	var delta := Vector3(vx - sp_pos.x, 0.0, vz - sp_pos.z)
	var lat := delta.x * r.x + delta.z * r.z
	return {
		"dist": sqrt(best_d2),
		"signed_lat": lat,
		"sample": best_sample,
	}
