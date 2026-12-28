class_name WorldConfig
extends Resource
## Central configuration and locked geometry constants for Phase 1 Sandbox 1.
## Matches MASTER_SPEC.md Section 5.1 & 5.2 exactly.

enum WidthMode {
	ONE_LANE_TIGHT,
	MID_TOUGE,
	TWO_LANE_STANDARD,
	WIDE_TWO_LANE,
	AUTO_MORPHING,
}

enum RoadStyle {
	FAST_SWEEPER,
	GENTLE_FLOW,
	WINDING,
	SWITCHBACK,
	AUTO_MIXED,
}

enum TerrainRelief {
	HIGHLAND_VALLEY,
	ROLLING_HILLS,
	TRUE_MOUNTAINS,
	AUTO_EXPLORER,
}

enum WorldMode {
	CUSTOM_FIXED,
	CONTINUOUS_INFINITE,
}

# Locked streaming & cross-section geometry constants
const CHUNK_SIZE: float = 128.0
const TERRAIN_SUBDIVS: int = 40
const CHUNK_HALF_X: int = 2
const CHUNKS_AHEAD: int = 5
const CHUNKS_BEHIND: int = 2
const SAMPLE_STEP: float = 2.0
const SHOULDER_EXTRA: float = 2.7
const ROAD_CROWN: float = 0.045
const ROAD_COLS: int = 7
const MAX_BANK_RAD: float = 0.115
const MAX_GRADE: float = 0.082
const PULLOUT_INTERVAL: float = 420.0
const PULLOUT_LENGTH: float = 56.0
const PULLOUT_EXTRA_W: float = 3.5

# Terrain-locked corridor persistence & AASHTO taper constants (AUTO mode only)
const AUTO_CORRIDOR_MIN_M: float = 2600.0
const AUTO_CORRIDOR_MAX_M: float = 5200.0
const AUTO_TAPER_M: float = 180.0

# Width half-extents (m)
const HW_ONE_LANE: float = 2.2
const HW_MID_TOUGE: float = 3.2
const HW_TWO_LANE: float = 4.5
const HW_WIDE_TWO_LANE: float = 6.2

@export var world_seed: int = 515
@export var width_mode: WidthMode = WidthMode.AUTO_MORPHING
@export var road_style: RoadStyle = RoadStyle.AUTO_MIXED
@export var terrain_relief: TerrainRelief = TerrainRelief.AUTO_EXPLORER
@export var world_mode: WorldMode = WorldMode.CONTINUOUS_INFINITE
@export var preset_name: String = "Real World Auto"


static func create_preset(preset_idx: int) -> WorldConfig:
	var cfg := WorldConfig.new()
	match preset_idx:
		0:
			cfg.preset_name = "Real World Auto"
			cfg.world_seed = 515
			cfg.width_mode = WidthMode.AUTO_MORPHING
			cfg.road_style = RoadStyle.AUTO_MIXED
			cfg.terrain_relief = TerrainRelief.AUTO_EXPLORER
		1:
			cfg.preset_name = "Alpine Pass"
			cfg.world_seed = 101
			cfg.width_mode = WidthMode.TWO_LANE_STANDARD
			cfg.road_style = RoadStyle.WINDING
			cfg.terrain_relief = TerrainRelief.TRUE_MOUNTAINS
		2:
			cfg.preset_name = "Touge Rush"
			cfg.world_seed = 207
			cfg.width_mode = WidthMode.ONE_LANE_TIGHT
			cfg.road_style = RoadStyle.SWITCHBACK
			cfg.terrain_relief = TerrainRelief.TRUE_MOUNTAINS
		3:
			cfg.preset_name = "Grand Tourer"
			cfg.world_seed = 309
			cfg.width_mode = WidthMode.WIDE_TWO_LANE
			cfg.road_style = RoadStyle.FAST_SWEEPER
			cfg.terrain_relief = TerrainRelief.HIGHLAND_VALLEY
		4:
			cfg.preset_name = "Canyon Mid"
			cfg.world_seed = 412
			cfg.width_mode = WidthMode.MID_TOUGE
			cfg.road_style = RoadStyle.WINDING
			cfg.terrain_relief = TerrainRelief.TRUE_MOUNTAINS
	return cfg


func get_fixed_half_width() -> float:
	match width_mode:
		WidthMode.ONE_LANE_TIGHT:
			return HW_ONE_LANE
		WidthMode.MID_TOUGE:
			return HW_MID_TOUGE
		WidthMode.TWO_LANE_STANDARD:
			return HW_TWO_LANE
		WidthMode.WIDE_TWO_LANE:
			return HW_WIDE_TWO_LANE
	return HW_TWO_LANE


func get_width_label() -> String:
	match width_mode:
		WidthMode.ONE_LANE_TIGHT:
			return "1-Lane (4.4m)"
		WidthMode.MID_TOUGE:
			return "Mid Touge (6.4m)"
		WidthMode.TWO_LANE_STANDARD:
			return "2-Lane (9.0m)"
		WidthMode.WIDE_TWO_LANE:
			return "Wide 2-Lane (12.4m)"
		WidthMode.AUTO_MORPHING:
			return "AUTO Morph"
	return "2-Lane"
