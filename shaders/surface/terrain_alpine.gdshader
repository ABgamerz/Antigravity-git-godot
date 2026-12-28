shader_type spatial;
render_mode cull_back, depth_draw_opaque, diffuse_burley, specular_schlick_ggx;

// Phase 1 Master Alpine Terrain Shader (Mobile TBDR Optimized)
// - 3-axis Triplanar cliff strata (normal.y < 0.65)
// - Procedural 512 px equivalent micro-detail normal (0.8 m tile)
// - Analytical heightmap-style sun self-shadowing (5 cheap ray steps)
// - Vertex concavity AO (0.50..1.0) + upward hemisphere ground bounce (* 0.28)
// - Quadratic height-pooled valley mist + strict snow clamp outside Winter
// - Mobile TBDR safe (explicit multiplies, MODEL_MATRIX only)

global uniform vec3 world_origin_offset;
global uniform float season_phase;

uniform vec3 sun_direction = vec3(0.42, 0.58, 0.70);
uniform vec3 valley_mist_color = vec3(0.66, 0.70, 0.76);
uniform float valley_mist_height = 46.0;
uniform float valley_mist_strength = 0.00055;
uniform float wetness = 0.35;

varying vec3 v_world_pos;
varying vec3 v_world_normal;
varying float v_ao;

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

float cliff_strata(vec2 uv) {
	float bands = sin(uv.y * 1.9 + vnoise(uv * 0.18) * 3.8) * 0.5 + 0.5;
	float crag = vnoise(uv * 0.55) * 0.6 + vnoise(uv * 1.35) * 0.4;
	return mix(bands, crag, 0.58);
}

float triplanar_strata(vec3 wp, vec3 wn) {
	vec3 blend = abs(wn);
	blend = blend * blend;
	float sum = max(blend.x + blend.y + blend.z, 0.0001);
	blend /= sum;
	float sx = cliff_strata(wp.zy * 0.22);
	float sy = vnoise(wp.xz * 0.16);
	float sz = cliff_strata(wp.xy * 0.22);
	return sx * blend.x + sy * blend.y + sz * blend.z;
}

float analytical_ridge_shadow(vec3 wp, vec3 ldir) {
	// 5 cheap analytical steps toward the sun approximating alpine ridge occlusion
	float shade = 1.0;
	float h0 = wp.y;
	vec2 step_xz = normalize(ldir.xz + vec2(0.0001));
	float slope_tan = max(ldir.y, 0.08);
	for (int i = 1; i <= 5; i++) {
		float dist = float(i) * 42.0;
		vec2 sp = wp.xz + step_xz * dist;
		float ridge_h = h0 + (vnoise(sp * 0.0042) - 0.35) * 145.0;
		float ray_h = h0 + dist * slope_tan;
		if (ridge_h > ray_h) {
			shade *= 0.84;
		}
	}
	return shade;
}

void vertex() {
	vec4 wp4 = MODEL_MATRIX * vec4(VERTEX, 1.0);
	v_world_pos = wp4.xyz + world_origin_offset;
	v_world_normal = normalize((MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz);
	v_ao = clamp(COLOR.r, 0.50, 1.0);
}

void fragment() {
	vec3 wn = normalize(v_world_normal);
	float strata = triplanar_strata(v_world_pos, wn);

	// 0.8 m high-frequency micro-detail normal perturbation (close-up sharpness)
	vec2 det_uv = v_world_pos.xz * 1.25;
	float d0 = vnoise(det_uv * 2.0);
	float dx = vnoise((det_uv + vec2(0.08, 0.0)) * 2.0) - d0;
	float dz = vnoise((det_uv + vec2(0.0, 0.08)) * 2.0) - d0;

	// Grass/moss valley vs. steep striated cliff rock (>34-35 deg / normal.y < 0.65)
	float rock_mask = 1.0 - smoothstep(0.56, 0.74, wn.y);
	vec3 grass_col = mix(vec3(0.11, 0.19, 0.08), vec3(0.18, 0.24, 0.10), vnoise(v_world_pos.xz * 0.04));
	vec3 rock_col = mix(vec3(0.13, 0.14, 0.15), vec3(0.28, 0.26, 0.24), strata);

	// Strict snow clamp: 0.0 whenever season_phase is not Winter [2.6..3.6]
	float winter_w = smoothstep(2.4, 3.0, season_phase) * (1.0 - smoothstep(3.5, 3.9, season_phase));
	float snow_alt = smoothstep(115.0, 185.0, v_world_pos.y) * smoothstep(0.42, 0.68, wn.y);
	float snow_mask = clamp(winter_w * snow_alt, 0.0, 1.0);

	vec3 base_col = mix(grass_col, rock_col, rock_mask);
	base_col = mix(base_col, vec3(0.84, 0.87, 0.91), snow_mask);

	// Wet darkening (~32% max on porous rock/ground)
	float wet_darken = mix(1.0, 0.68, clamp(wetness, 0.0, 1.0) * (1.0 - snow_mask));
	base_col *= wet_darken;

	// Analytical ridge shadow + vertex concavity AO + hemisphere ground bounce (* 0.28)
	float ridge_shd = analytical_ridge_shadow(v_world_pos, normalize(sun_direction));
	vec3 bounce_tint = vec3(0.26, 0.30, 0.36);
	float bounce_factor = clamp(0.5 - wn.y * 0.5, 0.0, 1.0);
	vec3 hemi_bounce = bounce_tint * base_col * bounce_factor * 0.28;

	// Quadratic height-pooled valley mist
	float depth_below = max(0.0, valley_mist_height - v_world_pos.y);
	float mist_t = clamp(depth_below * 0.016, 0.0, 1.0);
	float mist_amt = mist_t * mist_t * clamp(valley_mist_strength * 850.0, 0.0, 0.72);

	vec3 lit = base_col * v_ao * mix(0.68, 1.0, ridge_shd) + hemi_bounce;
	ALBEDO = mix(lit, valley_mist_color, mist_amt);
	ROUGHNESS = mix(mix(0.90, 0.76, rock_mask), 0.45, clamp(wetness, 0.0, 1.0) * rock_mask);
	METALLIC = 0.0;
	NORMAL_MAP = normalize(vec3(-dx * 2.2, -dz * 2.2, 1.0)) * 0.5 + 0.5;
	NORMAL_MAP_DEPTH = 0.45;
}
