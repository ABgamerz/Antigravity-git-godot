class_name PerfHUD
extends CanvasLayer
## On-phone GPU ms profiler & Dynamic Thermal Resolution Scaler.
## Pre-SGSR 2.0 floor locked to 0.85 (0.75 absolute floor once SGSR 2.0 is active).

@export var target_gpu_ms: float = 14.5
@export var min_render_scale: float = 0.85
@export var max_render_scale: float = 1.00
@export var auto_scale_enabled: bool = true
@export var update_interval_sec: float = 0.25

var _vp_rid: RID
var _label: Label = null
var _ema_gpu_ms: float = 0.0
var _ema_cpu_ms: float = 0.0
var _accum: float = 0.0
var _extra_line: String = ""


func _ready() -> void:
	layer = 100
	_vp_rid = get_viewport().get_viewport_rid()
	RenderingServer.viewport_set_measure_render_time(_vp_rid, true)

	var panel := PanelContainer.new()
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.position = Vector2(14.0, 14.0)
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.05, 0.06, 0.08, 0.76)
	sb.set_corner_radius_all(8)
	sb.set_content_margin_all(10)
	panel.add_theme_stylebox_override("panel", sb)

	_label = Label.new()
	_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_label.add_theme_font_size_override("font_size", 13)
	_label.text = "PerfHUD initializing..."
	panel.add_child(_label)
	add_child(panel)


func set_world_telemetry(text: String) -> void:
	_extra_line = text


func _process(delta: float) -> void:
	_accum += delta
	if _accum < update_interval_sec:
		return
	_accum = 0.0

	var gpu_ms := RenderingServer.viewport_get_measured_render_time_gpu(_vp_rid)
	var cpu_ms := RenderingServer.viewport_get_measured_render_time_cpu(_vp_rid) + RenderingServer.get_frame_setup_time_cpu()
	_ema_gpu_ms = lerpf(_ema_gpu_ms, gpu_ms, 0.15)
	_ema_cpu_ms = lerpf(_ema_cpu_ms, cpu_ms, 0.15)

	var vp := get_viewport()
	if auto_scale_enabled and _ema_gpu_ms > 0.1:
		var scale := vp.scaling_3d_scale
		if _ema_gpu_ms > target_gpu_ms + 0.5:
			scale = maxf(min_render_scale, scale - 0.05)
			vp.scaling_3d_scale = scale
		elif _ema_gpu_ms < target_gpu_ms - 2.5:
			scale = minf(max_render_scale, scale + 0.025)
			vp.scaling_3d_scale = scale

	var fps := Engine.get_frames_per_second()
	var vis_draws := RenderingServer.viewport_get_render_info(
		_vp_rid, RenderingServer.VIEWPORT_RENDER_INFO_TYPE_VISIBLE,
		RenderingServer.VIEWPORT_RENDER_INFO_DRAW_CALLS_IN_FRAME
	)
	var shd_draws := RenderingServer.viewport_get_render_info(
		_vp_rid, RenderingServer.VIEWPORT_RENDER_INFO_TYPE_SHADOW,
		RenderingServer.VIEWPORT_RENDER_INFO_DRAW_CALLS_IN_FRAME
	)
	var vram_mb := Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED) / 1048576.0
	var ram_mb := Performance.get_monitor(Performance.MEMORY_STATIC) / 1048576.0

	var col := Color(0.45, 1.0, 0.55)
	if _ema_gpu_ms > 16.6:
		col = Color(1.0, 0.38, 0.38)
	elif _ema_gpu_ms > target_gpu_ms:
		col = Color(1.0, 0.85, 0.35)
	_label.add_theme_color_override("font_color", col)
	_label.text = "FPS: %d | Scale: %d%% | GPU: %.2f ms | CPU: %.2f ms\nDraws: Vis %d / Shd %d | VRAM: %.1f MB | RAM: %.1f MB\n%s" % [
		fps,
		int(round(vp.scaling_3d_scale * 100.0)),
		_ema_gpu_ms,
		_ema_cpu_ms,
		vis_draws,
		shd_draws,
		vram_mb,
		ram_mb,
		_extra_line,
	]
