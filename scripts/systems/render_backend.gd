class_name RenderBackend
extends Node
## Isolated rendering backend & lighting mood controller.
## Keeps all render profile switches isolated per MASTER_RULES.md Section 4.

enum RenderProfile {
	MOBILE_HYBRID,
	FORWARD_PLUS_DESKTOP,
	PATH_TRACING_FUTURE,
}

enum MoodPreset {
	GOLDEN_AFTERNOON,
	STORMY_OVERCAST,
	MISTY_DAWN,
	CRISP_ALPINE,
}

const SHADOW_MAX_DISTANCE: float = 240.0
const SHADOW_BIAS: float = 0.05
const SHADOW_BLUR: float = 1.5
const SHADOW_FADE_START: float = 0.85

@export var active_profile: RenderProfile = RenderProfile.MOBILE_HYBRID
@export var active_mood: MoodPreset = MoodPreset.GOLDEN_AFTERNOON

var _sun: DirectionalLight3D = null
var _env: Environment = null
var current_wetness: float = 0.62
var current_mist: float = 0.48


func configure(sun: DirectionalLight3D, world_env: WorldEnvironment) -> void:
	_sun = sun
	if world_env != null:
		_env = world_env.environment
	_apply_shadow_locks()
	apply_mood(active_mood)


func _apply_shadow_locks() -> void:
	if _sun == null:
		return
	_sun.shadow_enabled = true
	_sun.shadow_bias = SHADOW_BIAS
	_sun.shadow_blur = SHADOW_BLUR
	_sun.directional_shadow_mode = DirectionalLight3D.SHADOW_PARALLEL_4_SPLITS
	_sun.directional_shadow_max_distance = SHADOW_MAX_DISTANCE
	_sun.directional_shadow_blend_splits = false
	_sun.directional_shadow_fade_start = SHADOW_FADE_START
	# 3-split tuning via split fractions for crisp mobile TBDR shadows
	_sun.directional_shadow_split_1 = 0.08
	_sun.directional_shadow_split_2 = 0.25
	_sun.directional_shadow_split_3 = 0.60


func apply_mood(mood: MoodPreset) -> void:
	active_mood = mood
	if _sun == null or _env == null:
		return
	match mood:
		MoodPreset.GOLDEN_AFTERNOON:
			_sun.rotation_degrees = Vector3(-18.0, -32.0, 0.0)
			_sun.light_color = Color(1.0, 0.84, 0.64)
			_sun.light_energy = 1.65
			_env.fog_light_color = Color(0.76, 0.68, 0.58)
			_env.fog_density = 0.00052
			current_wetness = 0.62
			current_mist = 0.48
		MoodPreset.STORMY_OVERCAST:
			_sun.rotation_degrees = Vector3(-42.0, -18.0, 0.0)
			_sun.light_color = Color(0.72, 0.78, 0.86)
			_sun.light_energy = 0.72
			_env.fog_light_color = Color(0.36, 0.41, 0.48)
			_env.fog_density = 0.00088
			current_wetness = 0.86
			current_mist = 0.70
		MoodPreset.MISTY_DAWN:
			_sun.rotation_degrees = Vector3(-11.0, 38.0, 0.0)
			_sun.light_color = Color(0.95, 0.79, 0.72)
			_sun.light_energy = 1.15
			_env.fog_light_color = Color(0.62, 0.66, 0.74)
			_env.fog_density = 0.00078
			current_wetness = 0.74
			current_mist = 0.66
		MoodPreset.CRISP_ALPINE:
			_sun.rotation_degrees = Vector3(-38.0, -45.0, 0.0)
			_sun.light_color = Color(1.0, 0.96, 0.90)
			_sun.light_energy = 1.85
			_env.fog_light_color = Color(0.62, 0.74, 0.88)
			_env.fog_density = 0.00038
			current_wetness = 0.32
			current_mist = 0.35
	_env.tonemap_mode = Environment.TONE_MAPPER_AGX
	_env.glow_hdr_threshold = 1.32
	_env.glow_hdr_luminance_cap = 6.0


func get_sun_direction() -> Vector3:
	if _sun == null:
		return Vector3(0.4, 0.6, 0.69).normalized()
	return _sun.global_transform.basis.z.normalized()


func get_profile_name() -> String:
	match active_profile:
		RenderProfile.MOBILE_HYBRID:
			return "MOBILE_HYBRID"
		RenderProfile.FORWARD_PLUS_DESKTOP:
			return "FORWARD_PLUS_DESKTOP"
		RenderProfile.PATH_TRACING_FUTURE:
			return "PATH_TRACING_FUTURE"
	return "UNKNOWN"
