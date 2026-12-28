shader_type spatial;
render_mode cull_back, depth_draw_opaque, diffuse_burley, specular_schlick_ggx;

// Phase 1 Master Road Asphalt Shader (MUTCD Markings + TBDR Safe)
// Packing:
//   UV.y   = unbroken arc length (m)
//   UV2    = (signed_lat_m, base_hw_m)
//   COLOR  = (center_alpha, eff_hw/12, pullout_flag, curve_double_yellow)
// - Mobile TBDR safe (explicit multiplies, MODEL_MATRIX only)

global uniform vec3 world_origin_offset;

uniform float wetness = 0.35;

varying vec3 v_world_pos;
varying float v_s_m;
varying float v_lat_m;
varying float v_base_hw;
varying float v_center_alpha;
varying float v_eff_hw;
varying float v_double_yellow;

float hash21(vec2 p) {
	vec3 p3 = fract(vec3(p.xyx) * 0.1031);
	p3 += dot(p3, p3.yzx + 33.33);
	return fract((p3.x + p3.y) * p3.z);
}

float vnoise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	vec2 u = f * f * (3.0 - 2.0 * f);
	float a = hash21(i);
	float b = hash21(i + vec2(1.0, 0.0));
	float c = hash21(i + vec2(0.0, 1.0));
	float d = hash21(i + vec2(1.0, 1.0));
	return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}

void vertex() {
	vec4 wp4 = MODEL_MATRIX * vec4(VERTEX, 1.0);
	v_world_pos = wp4.xyz + world_origin_offset;
	v_s_m = UV.y;
	v_lat_m = UV2.x;
	v_base_hw = UV2.y;
	v_center_alpha = COLOR.r;
	v_eff_hw = COLOR.g * 12.0;
	v_double_yellow = COLOR.a;
}

void fragment() {
	float abs_lat = abs(v_lat_m);
	float shoulder_mask = smoothstep(v_eff_hw - 0.12, v_eff_hw + 0.38, abs_lat);

	// Coarse asphalt aggregate grain & subtle tire rut wear
	float grain = vnoise(v_world_pos.xz * 7.5) * 0.55 + vnoise(v_world_pos.xz * 22.0) * 0.45;
	vec3 asphalt_col = mix(vec3(0.075, 0.078, 0.084), vec3(0.135, 0.138, 0.145), grain);
	vec3 gravel_col = mix(vec3(0.19, 0.18, 0.16), vec3(0.29, 0.27, 0.24), vnoise(v_world_pos.xz * 3.8));

	// Tire wheel rut tracks
	float rut_pos = abs(abs_lat - min(v_base_hw * 0.46, 2.0));
	float rut_mask = 1.0 - smoothstep(0.18, 0.65, rut_pos);
	asphalt_col *= mix(1.0, 0.78, rut_mask * (1.0 - shoulder_mask));

	// MUTCD 14 cm fwidth AA white shoulder edge lines inset 28 cm
	float edge_center = max(v_eff_hw - 0.28, 0.5);
	float edge_dist = abs(abs_lat - edge_center);
	float edge_w = max(fwidth(edge_dist), 0.015);
	float white_line = 1.0 - smoothstep(0.07 - edge_w, 0.07 + edge_w, edge_dist);

	// Noise-based paint flaking (realistic wear, never sterile vector stripes)
	float flake = smoothstep(0.26, 0.58, vnoise(vec2(v_s_m * 0.85, v_lat_m * 4.5)));
	white_line *= mix(0.62, 1.0, flake);

	// Centerline: double-yellow on curves (|k| > 0.0020), dashed yellow (3.6m / 9.0m) on straights
	float c_w = max(fwidth(abs_lat), 0.015);
	float dash = step(fract(v_s_m / 9.0), 3.6 / 9.0);
	float single_dash = (1.0 - smoothstep(0.06 - c_w, 0.06 + c_w, abs_lat)) * dash;
	float dbl_dist = abs(abs_lat - 0.13);
	float double_solid = 1.0 - smoothstep(0.055 - c_w, 0.055 + c_w, dbl_dist);
	float yellow_line = mix(single_dash, double_solid, v_double_yellow) * v_center_alpha * mix(0.68, 1.0, flake);

	vec3 col = mix(asphalt_col, gravel_col, shoulder_mask);
	col = mix(col, vec3(0.84, 0.84, 0.82), white_line * (1.0 - shoulder_mask));
	col = mix(col, vec3(0.88, 0.68, 0.18), yellow_line * (1.0 - shoulder_mask));

	// Strict reflection / roughness clamp: dry road stays matte (0.78), no plastic smear
	float puddle_n = vnoise(v_world_pos.xz * 0.12 + vec2(3.1, 7.4));
	float puddle_mask = smoothstep(0.56, 0.78, puddle_n) * rut_mask * smoothstep(0.25, 0.6, wetness) * (1.0 - shoulder_mask);
	float wet_darken = mix(1.0, 0.42, clamp(wetness, 0.0, 1.0) * mix(0.55, 1.0, puddle_mask));
	col *= wet_darken;

	ALBEDO = col;
	ROUGHNESS = mix(mix(0.82, 0.72, clamp(wetness, 0.0, 1.0)), 0.04, puddle_mask);
	METALLIC = 0.0;
	SPECULAR = mix(0.35, 0.85, puddle_mask);
}
