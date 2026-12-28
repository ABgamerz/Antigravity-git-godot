class_name CurveRibbon
extends Control
## Dark-backed top-center upcoming road-ahead spline ribbon HUD.
## Samples next ~216 m (12 x 18 m) of road curvature + player chevron
## + gold dot when a scenic pull-out is within 108 m.

const SAMPLES: int = 12
const STEP_M: float = 18.0

var spine: RoadSpine = null
var current_s: float = 0.0
var _points: PackedVector2Array = PackedVector2Array()
var _pullout_dot: bool = false
var _pullout_pt: Vector2 = Vector2.ZERO


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	custom_minimum_size = Vector2(220.0, 62.0)


func update_ribbon(road_spine: RoadSpine, car_s: float) -> void:
	spine = road_spine
	current_s = car_s
	_points.clear()
	_pullout_dot = false
	if spine == null:
		queue_redraw()
		return

	var base_sp := spine.sample_at_s(car_s)
	var base_h := float(base_sp["heading"])
	var cx := size.x * 0.5
	var cy := size.y - 12.0
	var x_acc := 0.0
	var y_acc := 0.0
	for i in range(SAMPLES):
		var dist := float(i) * STEP_M
		var sp := spine.sample_at_s(car_s + dist)
		var rel_h := float(sp["heading"]) - base_h
		var step_px := (size.y - 24.0) / float(SAMPLES - 1)
		x_acc += sin(rel_h) * step_px * 1.85
		y_acc -= cos(rel_h) * step_px
		var pt := Vector2(clampf(cx + x_acc, 18.0, size.x - 18.0), clampf(cy + y_acc, 10.0, size.y - 10.0))
		_points.append(pt)
		if dist <= 108.0 and float(sp["pullout"]) > 0.25 and not _pullout_dot:
			_pullout_dot = true
			_pullout_pt = pt
	queue_redraw()


func _draw() -> void:
	# Translucent dark rounded backing pill for crisp bright-sky contrast
	var rect := Rect2(Vector2.ZERO, size)
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.05, 0.06, 0.08, 0.54)
	style.set_corner_radius_all(12)
	draw_style_box(style, rect)

	if _points.size() >= 2:
		draw_polyline(_points, Color(0.95, 0.97, 1.0, 0.88), 2.5, true)
	if _pullout_dot:
		draw_circle(_pullout_pt, 4.0, Color(1.0, 0.80, 0.24, 0.95))

	# Small white directional player chevron
	var tip := Vector2(size.x * 0.5, size.y - 16.0)
	var tri := PackedVector2Array([
		tip,
		tip + Vector2(-5.5, 8.0),
		tip + Vector2(5.5, 8.0),
	])
	draw_colored_polygon(tri, Color(1.0, 1.0, 1.0, 0.95))
