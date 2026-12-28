# HOPE 3D — UNIFIED MASTER TECHNICAL & DESIGN SPECIFICATION (`MASTER_SPEC.md` v3.0)

**Active Project Root:** `/storage/emulated/0/Download/Hope/hope-3-d-/`  
**Legacy Folder Policy:** `/storage/emulated/0/Download/Hope/h/` is permanently retired and strictly off-limits for editing, running, or modifying (sole authorized exception: one-time explicit user-approved read-only copy of verified raw assets in Phase 4 — strictly ZERO `.import` files and ZERO BMW M4 files).  
**External Milestone Backups:** `/storage/emulated/0/Download/Hope3D_Backups/` (saved ONLY after major completed phases `phase_1` .. `phase_7`).  
**Engine & Target Silicon:** Godot **4.8 (`4.8.stable.official`)** — Vulkan **`mobile` Renderer** on Android Flagship (**Snapdragon 8 Elite / Adreno 830**, `12 GB RAM`, `6–8W` sustained thermal ceiling, hardware RT, **Qualcomm Snapdragon Game Super Resolution 2.0 / SGSR 2.0**, and optional post-60 FPS **Adreno Frame Motion Engine 2.0 / AFME 2.0** hardware frame-gen).  
**Locked Engine Pipeline:** Jolt Physics `5.6.0` (`60 Hz` + physics interpolation) | AgX HDR (`Environment.TONE_MAPPER_AGX`, `tonemap_mode = 4`, `glow_hdr_luminance_cap = 6.0`) | ASTC `6×6` VRAM Compression + `Texture2D Streamed` Mipmap Streaming (`512 MB`) | `MSAA 2x` | `Debanding ON` | `SkyHQ ON` | `TAA OFF` (permanently banned).  

**True Ground-Truth Project State:**
* **Phase 0 (Engine Shell, Locked Rules & Visual Reference Index):** **COMPLETE ✅**
* **Phase 1 (Infinite Real-World Road + Eroded Terrain + Streaming Chassis):** **ACTIVE — IN REBUILD / TEST** *(Everything currently visible in `main.tscn` screenshots is still the old Phase 1B test chassis. Nothing beyond Phase 1 is complete.)*

**Authority & Zero-Deletion Guarantee:** Single, lossless, unified source of truth for Hope 3D. Replaces all fragmented legacy phase/sandbox labels (old `hope-3-d-` Phases 1A–5 and `alpine_gt` Sandboxes 0–6) with **one unified 8-Phase Master Plan (`Phase 0 -> Phase 7`)** where every recovered rendering trick, shader equation, TBDR optimization, Godot 4.8 mobile catch, physics model, exploration system, audio layer, complete `#1–60` measured asset inventory, and bug history is preserved verbatim without summarization and mapped to its exact build phase.

---

## Table of Contents
1. [Core Vision, Realism Philosophy, 7-Layer Stack & Design Pillars](#1-core-vision-realism-philosophy-7-layer-stack--design-pillars)
2. [Global Engine, Silicon, TBDR Optimization & Godot 4.8 Mobile Laws](#2-global-engine-silicon-tbdr-optimization--godot-48-mobile-laws)
3. [Unified 8-Phase Master Plan Overview (`Phase 0 -> Phase 7`)](#3-unified-8-phase-master-plan-overview-phase-0---phase-7)
4. [Phase 0 — Engine Shell, Visual Reference Index & Legacy Phase 1B Baseline Audit](#4-phase-0--engine-shell-visual-reference-index--legacy-phase-1b-baseline-audit)
5. [Phase 1 (Sandbox 1) — Infinite Real-World AASHTO Roads, IQ Erosion, Clipmap Horizon & Async Streaming](#5-phase-1-sandbox-1--infinite-real-world-aashto-roads-iq-erosion-clipmap-horizon--async-streaming)
6. [Phase 2 (Sandboxes 2A & 2B) — Payback 3 Benchmark, Zero-PC 2-Track Path-Tracing Gate, Dynamic 24h Sky, Volumetrics & RainFX Puddles](#6-phase-2-sandboxes-2a--2b--payback-3-benchmark-zero-pc-2-track-path-tracing-gate-dynamic-24h-sky-volumetrics--rainfx-puddles)
7. [Phase 3 (Sandbox 3) — Driving Soul: Jolt 4-Raycast Pacejka Physics, Split/Tilt Controls, 7-Mode Camera Rig & Minimal HUD](#7-phase-3-sandbox-3--driving-soul-jolt-4-raycast-pacejka-physics-splittilt-controls-7-mode-camera-rig--minimal-hud)
8. [Phase 4 (Sandbox 4) — Real Photorealistic Assets, Untouched BMW M3 E92 Optics, PBR Terrain, 3-Tier Living Forest & 4-Season Morph](#8-phase-4-sandbox-4--real-photorealistic-assets-untouched-bmw-m3-e92-optics-pbr-terrain-3-tier-living-forest--4-season-morph)
9. [Phase 5 (Sandbox 5) — 6-Axis Infinite Biome Matrix, Roadside Set Pieces, Global Flora Registry, Built 3D Cafes & Discovery Journal](#9-phase-5-sandbox-5--6-axis-infinite-biome-matrix-roadside-set-pieces-global-flora-registry-built-3d-cafes--discovery-journal)
10. [Phase 6 (Sandbox 6) — Forza-Grade Binaural HRTF, Pitch-Synchronous Granular BMW M3 & Wind-Coupled Audio Engine](#10-phase-6-sandbox-6--forza-grade-binaural-hrtf-pitch-synchronous-granular-bmw-m3--wind-coupled-audio-engine)
11. [Phase 7 — Vertical Slice Merge, 15-Minute Thermal Burn, High-Stakes Mode, AFME 2.0 / Mali Scalability & APK Export](#11-phase-7--vertical-slice-merge-15-minute-thermal-burn-high-stakes-mode-afme-20--mali-scalability--apk-export)
12. [Complete Measured 60-Item Asset Inventory, Storage Budget, Polycount/Tag Audit, CC0 Pipelines & Open-Source Research Vault](#12-complete-measured-60-item-asset-inventory-storage-budget-polycounttag-audit-cc0-pipelines--open-source-research-vault)
13. [Phase RT-R&D — Mobile Hybrid Path Tracing (Optional Hardware RT Tier)](#13-phase-rt-rd--mobile-hybrid-path-tracing-optional-hardware-rt-tier)

---

## 1. Core Vision, Realism Philosophy, 7-Layer Stack & Design Pillars

### 1.1 Breakthrough Solo-Student Goal & Core Design Formula
* **Core Identity:** An uncompromising, photorealistic, endless 3D alpine mountain driving game built natively in Godot 4.8 directly on an Android flagship smartphone (Snapdragon 8 Elite)—combining **Slow Roads' endless open-road world layout and exploration freedom** with **1-to-1 real-world optical/atmospheric photorealism** and **sim-grade physical driving weight**, proving one solo student on a phone can achieve a genuine genre breakthrough where commercial mobile studios compromise.
* **Solving AAA Open-World Repetition (Forza Horizon 6 Benchmark):** Fixed handcrafted open-world maps become repetitive after ~1 month because once every road is driven, nothing ever changes. Hope 3D eliminates repetition through an unbounded deterministic procedural spline coupled to a **6-Axis Continuous Infinite Biome Matrix**, where out-of-phase low-frequency waves mutate topography, climate/moisture, season, road wear, contextual roadside barriers, and wind so combinations never repeat and every drive can start on a fresh world seed.
* **Narrow-Lane Speed Psychology (12th Hour Principle):** Mainstream AAA racing titles (*Forza Horizon 5*, *GTA 5*, *The Crew*) distort real-world road geometry—making a single lane wide enough to fit 2.5 to 3 cars side-by-side so casual players rarely crash. That kills raw speed perception (130 mph feels like jogging at 55 mph). In reality, a single mountain lane barely fits ~1.0 to 1.5 cars; unforgiving narrow lanes pull rock cliffs, intermittent weathered guardrails, and reflective alpine delineator posts right beside the mirrors so high speed feels legitimately fast, tense, and consequential.
* **Sim-Grade Driving Standard (Assetto Corsa / EVO / Rally / Project Motor Racing / CarX Drift 2 / Le Mans Ultimate Benchmark):** *"Feel the car and the road surface, not the game itself."* True realism comes from visible chassis weight transfer (brake nose-dive, throttle squat, cornering body roll), suspension sag, surface-reactive tire grip (dry asphalt, wet puddles, hydroplaning, loose gravel, off-road grass/mud, winter snow/ice), evolving wet/dry track lines, changing solar light angles altering braking visibility across 24 hours, and deeply layered binaural audio—with zero consequence-free arcade rewind buttons.
* **Why Slow Roads Feels Enjoyable (and Where Hope 3D Surpasses It):**
  * *What Slow Roads Gets Right:* Sparse, varied, contextual roadside barriers (`OPEN_SHOULDER`, `DRY_STONE`, `WOOD_RAIL`, `SILVER_METAL`) that end naturally rather than forming an infinite barrier tunnel; unrestricted off-road freedom onto grassy shoulders and hillsides where staying on the tarmac is the actual gameplay challenge (zero invisible walls); seeded parameterized world combos; tight 1-lane roads; uncluttered minimal HUD with curved road-ahead ribbon.
  * *What Slow Roads Lacks (Solved in Hope 3D):* Slow Roads relies on heightmap-first pathfinding that limits terrain to flat/rolling hills—it lacks sheer vertical alpine rock cliffs and plunging canyons, dynamic 24-hour day/night lighting, continuous 4-season shader morphing, photorealistic RainFX mirror puddles, dense multi-species photogrammetry forests, and sim-grade Jolt/Pacejka physics.
* **Zero Quality Downgrades & Cross-Genre Math Mining (Error-Analysis Philosophy):**
  * Volumetric clouds, froxel volumetric fog, real mirror reflections, real-time GI/path-traced light transport, dense natural forests, and Forza-grade automotive optics are strictly non-negotiable. Any "mobile trick" that visibly downgrades photorealism just to gain cheap FPS is permanently rejected.
  * Just like error analysis in physics (more independent iterations converge closer to ground truth), relying solely on Godot's smaller plugin community caps quality low. Mine pure 50–150 line mathematical algorithms across all AAA disciplines and SIGGRAPH/GDC papers, implementing them cleanly in Godot 4.8 TBDR math (never blind C++/Three.js API copy-pasting):
    * **GTA 6:** Unified weather/lighting/reflection ecosystem (rain looks real because sky, clouds, and soaked asphalt react together), POM asphalt cracks, ray-traced off-screen reflections (BVH), dense nature, creative simulation engineering.
    * **Assetto Corsa (CSP + Pure + RainFX) & GTA SA (SA_DirectX 3.0 / RenderHook):** Photorealistic moody mountain atmosphere, 4-effect RainFX wet puddle equations, and Pacejka Magic Formula empirical tire physics.
    * **Forza Horizon 6:** Distinct automotive presence (3-layer car paint BRDF, sharp off-screen reflections, `1024×1024` rain beading, `>1,500`-nit HDR emissives, `2×` supersampled detail/livery textures), pitch-synchronous granular engine synthesis, and binaural HRTF surround sound immersion.
    * **Gran Turismo 7 (Polyphony Digital):** Perceptual tone mapping + physical EV100 eye adaptation (auto-exposure) and compact precomputed LUT-based physical atmospheric scattering.
    * **Payback 3 (Dec 2026 Mobile Benchmark):** Proof that real-time path tracing and volumetric fog run on Android when tightly architected—and the exact mobile visual sharpness benchmark Hope 3D is built to beat using single-corridor GPU focus + Qualcomm SGSR 2.0.
    * **Doom Eternal / id Tech 7 & id Tech 8:** Zero G-buffer bloat, minimal uber-shader variations, Cascade Light Grids, Froxel transparencies, World Radiance Cache + Cascaded Irradiance Volumes.
    * **Ghost of Tsushima (Sucker Punch GDC):** GPU-computed cubic Bezier grass blades (`1M+` blades, zero crossed-quad alpha overdraw) and dense living foliage.
    * **Assassin's Creed Shadows:** SIGGRAPH Advances in Real-Time Rendering lighting/foliage math.
    * **Mad Max:** Terrifying thunderstorms and snowstorms—giant storm walls exploding violently from within via in-cloud sheet lightning and visceral thunder/lightning audio-visual impact.
* **7-Layer Photorealism Stack (Why Modded Assetto Corsa / AAA Titles Look Real Without Brute-Force Desktop RT):**
  1. Genuine scanned 3D `.glb` photogrammetry assets + alpha-cutout foliage cards with Alpha-to-Coverage + multi-level LODs (high-detail 3D up close, octahedral impostors strictly at `180–220 m+`, distant silhouettes at `550–4,000 m`).
  2. GPU-compressed 2K–4K ASTC `6×6` textures + `Texture2D Streamed` mipmap streaming + `512 px` close-up micro-detail normal maps for sharp detail inches from mirrors without VRAM blowouts.
  3. Real-time hybrid reflections (local `0.33×` tangent-plane Fresnel puddles + SSR + dynamic reflection cubemap + hardware RT Track A / Radiance Cascades Track B) + bounced indirect hemisphere/GI light + `MSAA 2x`.
  4. True multi-effect wet-surface shading (Assetto Corsa RainFX puddle mask: albedo darkening + normal flattening + ultra-low roughness + animated concentric raindrop ripples).
  5. Dynamic physical Rayleigh/Mie/Ozone 24h sky + 3D volumetric clouds + Beer Shadow Maps + dramatic 4K Pure Sky HDRI IBL reference + custom Underbody Contact AO + long-range `220–260 m` directional shadows + analytical heightmap sun self-shadowing.
  6. Exponential height-based valley mist + Froxel volumetric fog + aerial perspective seamlessly blending distant 3.6 km alpine ranges into the sky.
  7. Dedicated photographic Post-Processing ("PP Filter") stack: **AgX** perceptual tonemapping, physical **EV100 Auto-Exposure**, selective HDR emissive bloom (`threshold > 1.25–1.38`), **Qualcomm SGSR 2.0**, subtle speed-reactive vignette, automotive `.cube` color-grading LUTs, and optional 1-pass Dashcam optical imperfection pass.
* **80/20 Photorealism Rule & Focused Vertical Slice Scope:** Roughly `80%` of photorealism comes from genuine scanned 3D art assets, PBR maps, and atmospheric optics, and `20%` from engine shaders. Low-poly primitive placeholders (box/cylinder cars, cone/sphere trees) and close-up (`< 500 m`) 2D tree billboards are permanently banned. To beat the solo-dev vs. `$1B` studio content wall (`1,000+` engineers, `300W` consoles vs. `6–8W` smartphone), lock execution first to **one ultra-dense, dynamic alpine mountain corridor + one hero car (BMW M3 E92)** while keeping every vehicle (`VehicleData.tres`) and biome (`BiomeData.tres`) strictly data-driven so new cars and biomes plug in later without rewriting code.
* **Continuous Reality & R&D Mandate:** Never treat uploaded screenshots as the sole visual authority—continuously research real-world atmospheric optics, civil highway engineering (AASHTO Green Book / MUTCD), geomorphology/erosion, automotive physics, and mobile TBDR GPU engineering.

---

## 2. Global Engine, Silicon, TBDR Optimization & Godot 4.8 Mobile Laws

*(Active across ALL Phases `0 -> 7` — Zero Exceptions)*

### 2.1 Target Hardware Silicon & Locked Godot 4.8 Configuration
* **Primary Reference Device:** Android flagship smartphone — **Snapdragon 8 Elite / Adreno 830 GPU (`12 GB RAM`)**, sustained thermal envelope **`6–8W`** (running blindly at `100%` load triggers `30–40%` GPU clock throttling within 5–10 minutes).
  * Native silicon technologies targeted: hardware Ray Tracing (probed in Phase 2B Track A), **Qualcomm Snapdragon Game Super Resolution 2.0 (SGSR 2.0)** temporal upscaling, and **Adreno Frame Motion Engine 2.0 (AFME 2.0)** as an optional post-60 FPS 120 Hz hardware frame-generation layer in Phase 7.
* **Secondary Scalability Target:** Mid-range smartphones and Mali GPUs via clean scalability dials tuned in Phase 7 once the Snapdragon 8 Elite vertical slice is locked.
* **Active Engine & Renderer:** Godot **4.8 (`4.8.stable.official`, MIT License)** using the **Vulkan `mobile` renderer** + custom Vulkan `CompositorEffect` / compute passes + AgX HDR.
  * *Why `mobile` over `Forward+`:* Co-optimized by The Forge Interactive and Google for mobile TBDR silicon (cuts GPU frame times `10–20%`), runs natively inside stock Godot 4.8 Android Editor, supports custom Vulkan `RenderingDevice` compute/compositor shaders and up to 8 reflection probes per mesh, and completely avoids confirmed Godot 4.8 Forward+ Adreno `SceneData` 1 GB private memory crashes (Issue #126534).
  * *Isolated Render Backend (`scripts/systems/render_backend.gd`):* Encapsulate all rendering profile switches behind `enum RenderProfile { MOBILE_HYBRID, FORWARD_PLUS_DESKTOP, PATH_TRACING_FUTURE }` so a future laptop/desktop Forward+ build or cloud-patched Forward+ Android template (`forward_plus_adreno_memory.patch`) integrates cleanly without touching gameplay or world scripts.
* **Locked `project.godot` & Pipeline Parameters:**
  * **Physics:** Jolt Physics `5.6.0`, **`60 Hz`** physics ticks + physics interpolation.
  * **Tonemapping:** AgX (`Environment.TONE_MAPPER_AGX`, `tonemap_mode = 4`, `glow_hdr_luminance_cap = 6.0`).
  * **Textures:** **ASTC `6×6`** VRAM compression (cuts mobile memory bandwidth `4–6×`) + **`Texture2D Streamed`** Mipmap Streaming (`512 MB` budget).
  * **Anti-Aliasing & Output:** **`MSAA 2x`**, **`Debanding ON`**, **`SkyHQ ON`**, **`TAA OFF`** (permanently banned on mobile due to Adreno memory crashes and severe temporal smearing).
  * **Directional Shadows (`RenderBackend` — High-Visual TBDR Lock):** `shadow_enabled = true`, `shadow_bias = 0.05`, `shadow_blur = 1.5`, **`3` active splits**, **`directional_shadow_max_distance = 220.0–260.0`** (upgraded from legacy `100.0` so towering alpine ridges shadow wet road passes far ahead), **`directional_shadow_blend_splits = false`** (saves noticeable mobile GPU and preserves crisp shadow edges), `directional_shadow_fade_start = 0.85`, **terrain cliff shadow casting ON**, tiny grass/ferns/flowers/pebbles `castShadow = false` (only hero car, terrain cliffs, and Tier-1 hero trees cast shadows).
  * **Sky Radiance:** `Sky.PROCESS_MODE_REALTIME`, `Sky.RADIANCE_SIZE_256`.
  * **Global Shader Parameters:** `world_origin_offset` (`vec3`, default `(0,0,0)`), `season_phase` (`float`, `0.0..4.0`), `global_wind_vec` (`vec4`: `xy` direction, `z` speed, `w` gust wave).

### 2.2 Strict TBDR GPU Frame Budget (`14.5 ms` Cap) & `PerfHUD` Telemetry
* **Hard Frame Limit:** `16.7 ms` (`60 FPS`). **Locked Sustained GPU Budget:** **`14.5 ms`** (preserves **`2.2 ms` thermal margin** so Snapdragon 8 Elite never thermally throttles; `33.3 ms` fallback for `30 FPS`).
* **Exact Per-Subsystem GPU Budget Table:**
  | Subsystem | GPU Budget | Mandatory Constraints |
  | :--- | :--- | :--- |
  | Terrain SDF / Erosion + Triplanar + Road POM | **3.0 ms** | Single Master Terrain Shader; ASTC mipmaps + `512 px` micro-detail normal |
  | Hero Car (3-Layer Paint BRDF + Hybrid Reflections + Wheel Blur) | **2.5 ms** | Time-sliced reflections; front-to-back opaque order; micro-flake/beading LOD fade `>12–15 m` |
  | GPU Bezier Grass + Trees + Impostors + Unified Wind | **3.0 ms** | Strictly **`< 30` total draw calls** for entire forest; **`< 150` scene-wide** |
  | Volumetric Froxel Fog + Storm Clouds + GI / Path Tracing | **3.5 ms** | `50%` half-res temporal reprojection + interleaved GI cascades (`1/frame`) |
  | SGSR 2.0 Upscale + AgX + EV100 + LUT + Bloom + Optional Dashcam | **1.5 ms** | Minimal full-screen TBDR-safe passes |
  | Physics + Audio + Scripting (CPU/Overlap) | **1.0 ms** | Strict `60 Hz` Jolt tick; zero per-frame heap allocations (`_into` queries) |
  | **Total Target / Thermal Margin** | **14.5 ms / 2.2 ms** | Hard `60 FPS` ceiling = `16.7 ms` |
* **On-Phone GPU Millisecond Profiler (`PerfHUD` Architecture):**
  * Exports: `target_gpu_ms = 14.5`, `min_render_scale = 0.75` (`0.85` pre-SGSR 2.0), `max_render_scale = 1.00`, `auto_scale_enabled = true`, `update_interval_sec = 0.25`.
  * Layer `100`, `MOUSE_FILTER_IGNORE`, panel at `(14..16, 14..16)`, dark translucent `Color(0.05, 0.06, 0.08, 0.74..0.78)`, radius `8`, margin `10`.
  * Calls `RenderingServer.viewport_set_measure_render_time(_vp_rid, true)`, reads `viewport_get_measured_render_time_gpu()`, `viewport_get_measured_render_time_cpu() + get_frame_setup_time_cpu()`, smoothed via `lerpf(..., 0.15)` EMA.
  * Displays: FPS, `scaling_3d_scale * 100%`, GPU ms, CPU ms, 3D Draw Calls split into `VIEWPORT_RENDER_INFO_TYPE_VISIBLE + VIEWPORT_RENDER_INFO_TYPE_SHADOW` (`VIEWPORT_RENDER_INFO_DRAW_CALLS_IN_FRAME`), VRAM MB (`Performance.RENDER_VIDEO_MEM_USED / 1048576.0`), RAM MB, plus live world telemetry (Preset, Width/Corridor label, Guardrail %, Async Queue, Origin Rebases).
  * Color Coding: **Green** `Color(0.45, 1.0, 0.55)` if `<= 14.5 ms`; **Yellow** `Color(1.0, 0.85, 0.35)` if `<= 16.6 ms`; **Red** `Color(1.0, 0.38, 0.38)` if `> 16.6 ms`.

### 2.3 Nine Non-Negotiable Mobile TBDR & High-Visual / Low-Cost Optimization Laws
1. **5–8 Master Shader Cap + Texture Arrays:** Consolidate project shaders into a maximum of **5–8 master shaders** project-wide (Terrain+Road, Foliage+Wind, Automotive Paint, Glass, Water/Puddles, Volumetrics/Sky) fed via **Texture Arrays** instead of dozens of unique materials. *WHY:* Every unique shader compiles extra Vulkan pipelines and multiplies hidden Adreno driver RAM overhead while Texture Arrays preserve unlimited material variety.
2. **Tile-Memory Discipline & Transient Subpasses:** Mobile GPUs (Adreno/Mali) are Tile-Based Deferred Renderers (TBDR), not desktop Immediate Mode Renderers (IMR). Keep MSAA resolves and intermediate lighting buffers inside on-chip tile memory via Vulkan transient attachments/subpasses; NEVER flush full-res G-buffers repeatedly to main RAM.
3. **Front-to-Back Opaque Sorting:** Render opaque meshes (hero car, asphalt, terrain) front-to-back before transparent glass, mist, smoke, and rain so mobile Early-Z hardware skips shading occluded pixels.
4. **Crisp Shadows Without GPU Waste:** Push `DirectionalLight3D` shadow distance to **`220–260 m`** (`3` splits) with **`directional_shadow_blend_splits = false`** (saves noticeable mobile GPU and preserves crisp shadow detail), keep **terrain cliff shadow casting ON** so canyon walls cast real shadows across the wet road, and add **analytical heightmap self-shadowing (`4–6` cheap ray steps toward the sun in the terrain & road shader)** so distant `3.6 km` peaks cast real alpine valley shadows at **`~0.3 ms`** cost. Keep tiny grass, ferns, flowers, and pebbles `castShadow = false`.
5. **Sharp Resolution Floor + Temporal Amortization + SGSR 2.0:** Raise **Dynamic Thermal Resolution Scaler** floor to **`0.75`** (`75%` minimum; **NEVER scale below `0.85` until SGSR 2.0 is active in Phase 2** — permanently kills Payback 3 blurriness). Decreases `scaling_3d_scale` by `-0.05` (respecting active floor) whenever smoothed GPU time `> target_gpu_ms + 0.5 ms` (`15.0 ms`), and recovers `+0.025` (up to `1.00`) when `< target_gpu_ms - 2.5 ms` (`12.0 ms`). Render naturally soft volumetric clouds and froxel fog at `50%` half-res with temporal reprojection, update GI cascades interleaved (`1 cascade/frame`), and reconstruct crisp native pixels via **Qualcomm SGSR 2.0**. Auto-pause physics and render loop whenever the app is backgrounded.
6. **Smart Distance-LOD Shader Pruning (Zero Visible Quality Loss):**
   * Fade **POM** step count adaptively: **`8–12` steps at `0–20 m`** -> smoothly transition to standard normal map past **`25 m`**.
   * Fade **3-layer car paint micro-flakes** and **`1024×1024` car rain beading** past **`12–15 m`** from camera.
   * Render local **planar puddle reflection** at **`1/3` resolution (`0.33×`)** with grass and small props culled from the reflection camera (`~75%` cheaper, visually identical on rippled Fresnel water).
7. **Boot Shader Pre-Warming:** Run a **2-second off-screen pre-warm pass** at boot rendering all 6–8 master shaders once to eliminate `200–400 ms` Android Vulkan mid-drive shader-compile stutters.
8. **Zero Per-Frame Heap Allocations & Zero Geometry Leaks:** Use Godot 4.8 allocation-free `_into` physics/audio queries; never allocate arrays/dictionaries inside `_process()` or `_physics_process()`. Recycle fixed chunk pools/ring buffers cleanly with zero leaks so memory stays flat forever.
9. **VRAM & Texture Budget Split + Close-Up Sharpness:**
   * **`4K` Resolution:** Reserved strictly for BMW M3 E92 paint/interior, hero road asphalt, and Pure Sky HDRIs.
   * **`2K` Resolution:** Terrain ground, cliff rock, bark, grass, foliage cards, and barriers (virtually indistinguishable from 4K on a phone screen at 1/4 VRAM), **layered with a tiny `512 px` micro-detail normal map tiled at `0.8 m`** on close cliffs and asphalt (`< 1 MB` VRAM, razor-sharp inches from mirrors).
   * **Lazy Seasonal Texture Unloading:** Keep only active season PBR textures/foliage resident in VRAM and unload inactive seasons on switch.
   * **Compression, Anisotropy & Color Space:** ASTC `6×6` VRAM compression + max `8×` anisotropic filtering; strict **sRGB** for Albedo/Diffuse/Emissive maps and **Linear (`NoColorSpace`)** for Normal/Roughness/Metalness/AO/Height maps.

### 2.4 Eight Verified Godot 4.8 Android Mobile Catches (Permanently Locked)
1. **`Texture2D Streamed` Importer Rule:** Any texture `> 2048 px` MUST use Godot 4.8's **`Texture2D Streamed`** (`StreamedTexture2D`) importer (`512 MB` budget) importing standard images -> **ASTC**, NOT pre-compressed DDS/KTX files.
2. **Foliage Cutout Anti-Thinning & Smooth Edges Without TAA:** Enable Godot 4.8's native **Mipmap Alpha-Test Coverage Preservation** on ALL foliage cutout textures + **Alpha-to-Coverage (`ALPHA_ANTIALIASING_ALPHA_TO_COVERAGE`)** with `MSAA 2x` so pine needles stay smooth, crisp, and never thin away to bare twigs at distance without TAA.
3. **Mobile Renderer Missing Built-In AO/Contact Shadows:** Built-in **SSAO**, directional screen-space contact shadows, and multi-bounce AO are **Forward+ only** in Godot 4.8 (`mobile` disables them). A custom suspension-modulated **Underbody Contact-AO pass/decal** on the car and **terrain vertex/crevice AO** are mandatory on `mobile`.
4. **Reverse-Order Chunk Removal (`~200×` Faster):** Always remove/recycle chunk child nodes **last-to-first** to hit Godot 4.8's `~200×` faster scene-tree removal path.
5. **Native `Trail3D` Pooling Caveat:** `Trail3D` draws one continuous ribbon per node, and toggling `emitting` back on clears the prior ribbon—pool or detach `Trail3D` ribbons on wheel lift instead of toggling a single shared node.
6. **Godot 4.8 API & GDScript Guards:**
   * `Image.compress` uses `profile` (NOT `astc_format`).
   * `Node3D` uses `NOTIFICATION_ENTER_WORLD` / `NOTIFICATION_EXIT_WORLD`.
   * GDScript forbids inheriting from inner classes declared inside the same script.
   * Avoid triple-quoted string comments (`"""..."""`) in GDScript (always use `#`).
   * Never use `const X := Packed*Array([...])` (always use `static var`) and never use deprecated `Image.create()` (use `Image.create_empty()`).
7. **Adreno Vulkan Black Triangular Shadow Flicker Guard (Issue #123808):** If black triangular shadow flicker ever appears on Adreno Vulkan Mobile, switch Android Swappy pacing mode to **`PIPELINE_FORCED_ON`**.
8. **Forward+ / TAA Permanent Android Ban + Emergency Escape Hatch:** Stock Android `Forward+` and `TAA` are permanently banned due to confirmed Godot 4.8 Issue #126534 (`scene_forward_clustered.glsl` passes ~3 KB `SceneData` by value, causing Adreno Vulkan drivers to allocate 24–45 MB hidden private RAM per pipeline -> `>1 GB` crash even when Godot reports `~90 MB` VRAM). Keep the cloud-compiled GitHub Actions Godot 4.8 template applying `forward_plus_adreno_memory.patch` (drops 28 Forward+ pipelines `1,095 MB -> 140 MB` and 16 TAA pipelines `993 MB -> 211 MB`) strictly as an optional emergency escape hatch.

---

## 3. Unified 8-Phase Master Plan Overview (`Phase 0 -> Phase 7`)

| Phase | Isolated Sandbox / Target | Ground-Truth Status | Core Scope & Live On-Device Pass Gate |
| :--- | :--- | :--- | :--- |
| **Phase 0** | Engine Shell, Locked Rules & Reference Index | **DONE ✅** | `hope-3-d-` Godot 4.8 `mobile` Vulkan, Jolt 60 Hz, AgX, ASTC 6×6, `Texture2D Streamed` 512 MB, MSAA 2x, Debanding ON, SkyHQ ON, TAA OFF, `MASTER_SPEC.md`, `MASTER_RULES.md`, `docs/references/` (9 target images + `.gdignore`). |
| **Phase 1** | **Sandbox 1:** `scenes/sandboxes/sandbox1_terrain_roads.tscn` | **ACTIVE (Rebuild / Test)** | Unbounded infinite forward AASHTO clothoid road (ZERO A->B->A), Road-First 2D SDF carving, MUTCD markings, strict real-world terrain-locked lane morphing ONLY in `AUTO` (`2.6–5.2 km` + `180 m` merge tapers; Fixed modes `0.000 m` drift), `HIGHLAND_VALLEY` floor, `FAST_SWEEPER`, IQ derivative erosion + 3-axis Triplanar strata + `512 px` micro-detail (`0.8 m`) + analytical heightmap sun self-shadowing + cliff shadows (`220–260 m`, 3 splits, `blend_splits=false`), **Mandatory 500-station road clearance proof test**, `3.6 km` Nested Square-to-Circle Clipmap Horizon Collar, intermittent `~25–35%` profiled W-beam / open 2-rail wood / tapered stone barriers + `12 m` delineators, `420 m` scenic pull-outs, `WorkerThreadPool` async streaming (reverse removal) + `500 m` XZ Floating Origin, dark-backed `CurveRibbon`, `PerfHUD` (`0.75` floor / `0.85` pre-SGSR) + Boot Pre-Warm. **Gate:** User live verification on Adreno 830 (`0` red errors, `>= 60 FPS`, `GPU <= 6.0 ms`, 500-station `0%` clipping, zero cut-off walls). |
| **Phase 2** | **Sandboxes 2A & 2B:** Path-Tracing Gate, Dynamic 24h Sky, Volumetrics & RainFX Puddles | **LOCKED (Next)** | **2A:** Half-res Rayleigh/Mie/Ozone 24h sky + GT7 LUT + drifting 3D volumetric clouds (`50%` res) + `2048×2048` Beer Shadow Maps + `LOCKED`/`24H CYCLE` + Froxel Fog (`160×90×64`) + 6-way scattering + quarter-res god rays + valley mist + Mad Max thunderstorms & snowstorms (in-cloud sheet lightning, forked bolts, `80–150 ms` / `100 ms` flash). **2B:** Payback 3 benchmark beat + **Zero-PC 2-Track Path-Tracing Gate** (Track A: 30-line Adreno 830 BLAS/TLAS probe -> 1-ray/px + ReSTIR + A-Trous + id Tech 8 World Radiance Cache; Track B: Compute Radiance Cascades / `SSRT_GI_CompositorEffect` + Analytical SDF World Shadows) + Tangent-Plane (`0–60 m`, `0.33×` res) + SSR + Cubemap Fresnel RainFX puddles + Weather particles (`CLEAR` default, `2.6 m` camera bubble) + **Qualcomm SGSR 2.0** + AgX + EV100 + 3 cinema presets + 4 `STYLE` LUTs + optional Dashcam lens pass. **Gate:** Full thunderstorm + mirror puddles `<= 13.5–14.5 ms` GPU, sharp SGSR 2.0, `0` errors. |
| **Phase 3** | **Sandbox 3:** Driving Soul (Physics, Controls, 7 Cameras, Speed Feel & Minimal HUD) | **QUEUED** | Jolt 5.6.0 4-Raycast `RigidBody3D` Hooke's Law + Pacejka tires (`_into`), weight transfer, `±35°` anti-rollover (`±40°` airborne) + gentle uprighting, `0.35 s` Reverse, `REALISTIC`/`ARCADE`, surface traction + hydroplaning, off-road freedom (zero invisible walls), Split `pointerId` touch + Gyroscope Tilt + Keyboard shortcuts + Pure-Pursuit Autodrive, **7-Mode Camera Rig** (360° Orbit Chase, Far Chase, Cockpit below headliner `near=0.08`, Dashcam/Windshield, Hood, Bumper, Cinematic/Free-Fly), speed/RPM micro-shake, edge wind particles, metallic guardrail scrape sparks, pooled `Trail3D`, Android haptics, complete Minimal HUD & Universal UX. **Gate:** Weighty sim feel, clean drifting, zero normal snapping, `60 FPS` locked. |
| **Phase 4** | **Sandbox 4:** Real Assets, BMW M3 E92 Optics, PBR Terrain, Living Forest & 4-Season Morph | **QUEUED** | One-time read-only raw asset copy from `h/` (zero `.import`, zero BMW M4, filter `7.2k` pebbles/`21.8k` saplings, fix `island_tree_02`/`quiver_tree` tags, Float32 canopy dequantization, Preview Gallery gate, zero-silent-fallback red halt); untouched `bmw_m3_e92.glb` (`37,866,508` B) + `VehicleData.tres` + Forza 3-layer paint BRDF (micro-flakes/beading fade `>12–15 m`) + wiper mask + radial wheel blur + glowing rotors + exhaust heat haze + custom underbody Contact AO + IES headlights + parked night bugs; 2K/4K ASTC PBR triplanar terrain + `512 px` detail + Adaptive POM (`8–12` steps `0–20 m` -> normal `>25 m`) + RVT + 3D snow/mud rut depth cam; 3-tier `<30`-draw forest (`180–220 m+` octahedral impostors, GPU Compute Bezier grass, Alpha-to-Coverage + Mipmap Coverage Preservation, Spherical Canopy Normals, Backlit SSS, Unified Pivot Wind, CBT/Meshlets/Hi-Z R&D vault); continuous `season_phase (0->4)` 4-season morph (strict snow `= 0.0` outside Winter). **Gate:** Visual match to `docs/references/`, forest `< 30` draws, `GPU <= 14.5 ms`. |
| **Phase 5** | **Sandbox 5:** 6-Axis Infinite Biomes, 3D Cafes, Wildlife & Discovery Journal | **QUEUED** | Full 6-axis infinite biome matrix (`2.5–6.0 km` persistence); animated cliff waterfalls, ravine bridges, cliff tunnels, curve chevrons, cat's-eye studs, ambient wildlife; Global Iconic Seasonal Flora Registry (`40+` looks, 6 `PENDING_MANUAL_PACK` exotic hero slots); 3 built 3D Scenic Stops (Alpine Timber Cafe, Panoramic Overlook Deck, Waterfall Sanctuary) every `2.5–5.5 km` (`12m×28m` bays) + `250 m` clues + `150 m` signs + "Park & Enjoy View" photo/scrubber mode + persistent `X / 16` `JOURNAL` with 3/6/10/14 unlocks. **Gate:** Seamless 10+ km multi-biome run, cafe stops & journal verified live. |
| **Phase 6** | **Sandbox 6:** Forza-Grade Binaural & Procedural Audio | **QUEUED** | FMOD Studio ARM64 Binaural HRTF (Steam Audio sandbox-only), master compressor, 3 buses + mute + auto-ducking; pitch-synchronous granular BMW M3 dyno synthesis (ACC/DCC, split hood/exhaust emitters, overrun burble, shift drops, cockpit filter, Doppler); allocation-free canyon/tunnel acoustic raycast reverb; 5+ wind states, shivering trees & clapping leaves (`12` max on 8 Elite / `4` on mid-range), 3-layer multi-surface rain, `t = d/343 s` delayed multi-stage thunder + haptics, waterfalls, birdsong/crickets, surface tires/scrapes/thuds, persistent phone music player (`user://`). **Gate:** Zero buzzing/chipmunking, live headphone HRTF verified. |
| **Phase 7** | Vertical Slice Merge, 15-Min Thermal Burn, High-Stakes Mode, AFME 2.0 & APK Export | **QUEUED** | Merge Sandboxes 1–6 into `scenes/main/main.tscn`; 15-min Snapdragon 8 Elite thermal burn (`<= 14.5 ms` GPU); optional **AFME 2.0** 120 Hz hardware frame-gen & mid-range/Mali scalability preset; optional toggleable High-Stakes Mode (oncoming AI traffic, sudden deer/wildlife crossings with real physics consequences, scenic gas/cafe stops, brief slow-mo focus); native Android ARM64 APK export via GABE / GitHub Actions. |
| **Phase RT-R&D** | **Optional Parallel Track:** Mobile Hybrid Path Tracing (`scenes/sandboxes/sandbox_rt_probe.tscn` -> RT Bubble) | **QUEUED (Non-Blocking)** | Optional **Hardware Ray Tracing / Hybrid Path-Tracing Tier** (Payback 3–style toggleable preset) inside **standard Godot 4.8** (no full engine fork). **Tier 1:** Native Vulkan `RenderingDevice` ray-tracing / ray-query APIs + `CompositorEffect` + GLSL compute shaders. **Tier 2:** Lightweight cloud-compiled Android `arm64-v8a` C++ GDExtension `.so` in `addons/` only where GDScript cannot keep up with BLAS/TLAS updates, BVH culling, or temporal denoising. Does **NOT** derail Phase 1. Broken into **Step RT-0** (toolchain + device probe), **Step RT-1** (static RT Bubble proof), and **Step RT-2** (floating-origin integration + denoiser + toggle + DRS). See **Section 13**. |

---

## 4. Phase 0 — Engine Shell, Visual Reference Index & Legacy Phase 1B Baseline Audit

### 4.1 Phase 0 Locked Foundation (COMPLETE ✅)
* Active project root `/storage/emulated/0/Download/Hope/hope-3-d-/` verified with `0` errors on Godot 4.8 `mobile` Vulkan.
* `docs/references/.gdignore` keeps all 9 visual reference images cleanly inside the repository for Antigravity without Godot auto-importing them as textures.

### 4.2 Visual Reference Index (`docs/references/`)
Antigravity cannot view chat images directly. All 9 target reference images stored inside `/storage/emulated/0/Download/Hope/hope-3-d-/docs/references/` are translated below into concrete, measurable engineering targets:

* **3 Cinema Concept Targets (Primary Mood, Optical & HUD Benchmarks):**
  1. **`docs/references/1000004218.png` — Moody Dark Rainstorm (`54.2 KILOMETERS` | `68.4 KM/H`):**
     * *Sky & Clouds:* Heavy, multi-layered dark slate-grey storm cloud decks with bright silver-grey breaks near upper horizon; zero flat solid colors.
     * *Precipitation & Mist:* Thin, wind-slanted low-opacity rain streaks across frame; dense pale grey-blue volumetric mist pooling low inside the right-hand canyon gorge, separating foreground pine silhouettes from towering jagged granite cliff walls in mid/far distance.
     * *Road & Fresnel Puddles:* Dark, rain-soaked cracked mountain asphalt with visible coarse aggregate grain, worn double-yellow centerlines, and flaked white shoulder lines. Deep standing puddles along left tire track and shoulder act as razor-sharp grazing-angle mirrors reflecting dark pine crowns, storm clouds, and deep crimson taillight bounce behind the rear bumper.
     * *Lighting & Car Presence:* Bright warm-white forward headlight beams illuminating wet asphalt ahead; intense crimson dual LED taillights casting glowing red bounce reflection across soaked tarmac; metallic silver coupe with crisp clearcoat cloud reflections, dark tinted glass, twin-quad exhaust vapor, and fine wet rear-tire spray.
     * *Roadside Geology & Barriers:* Steep dark wet mossy rock-cut uphill cliff on left with active cascading roadside waterfall, lush hanging ferns, mossy boulders, and purple alpine lupines hugging the asphalt edge (zero empty flat dirt strip). Right drop-off protected by a weathered, rust-streaked galvanized steel W-beam guardrail on dark timber/steel posts.
  2. **`docs/references/1000004217.png` — Warm Golden Sunset (`32.4 KILOMETERS` | `74.2 KM/H`):**
     * Low warm amber-gold sun breaking just above a distant alpine mountain notch through layered peach, warm gold, and violet-slate clouds (strong Mie forward-scatter halo around solar disk + Rayleigh/Ozone upper twilight).
     * Warm diagonal crepuscular god rays slicing past left-side conifer crowns into glowing golden valley mist.
     * Wet road puddles mirror the amber-gold sky and dark pine silhouettes; silver bodywork picks up warm golden rim highlights on fenders and roof; mixed dark green conifers contrasted with warm orange/gold autumn broadleaf accents.
  3. **`docs/references/1000004212.png` — Crisp Misty Overcast Daylight (`78.6 KILOMETERS` | `82.8 KM/H`):**
     * Bright diffused overcast silver-white cloud break upper-left casting soft cool daylight sun shafts through misty evergreens; cool blue-grey volumetric valley mist weaving between layered pine ridges and sheer grey cliff faces on the right; crisp optical depth separation between near, mid, and far mountain silhouettes.
     * Sharp damp/wet road contrast: dark reflective puddles on left mirror towering spruce trees and bright overcast sky with near-100% grazing Fresnel reflectance, while slightly drier crown and right shoulder expose coarse textured grey-dark asphalt grain and weathered paint lines.
  4. **Shared Minimal Reference HUD (Identical Across All 3 Cinema Targets):**
     * Top-Left: Large crisp odometer (`78.6`) + small uppercase `KILOMETERS` label (frosted-glass backed).
     * Top-Right: Large crisp speedometer (`82.8`) + small uppercase `KM/H` label.
     * Top-Center: Floating translucent glowing white curved upcoming road-ahead spline ribbon with small white directional player chevron (backed with subtle dark translucent pill for bright-sky contrast).
     * Bottom-Left: Compact dark translucent pill bar (`WORLD | STYLE | VEHICLE`).
     * Bottom-Center: Minimalist bracketed `[ AUTODRIVE ]` toggle.
     * Bottom-Right: Audio speaker icon + Settings gear icon.

* **6 Real-World Alpine Photography Targets (`1000004194.jpg`–`1000004200.jpg`):**
  4. **`docs/references/1000004199.jpg` — Sweeping Autumn Alpine S-Curve & Alpenglow Peaks:** High-flow sweeping S-curve highway with crisp white outer lines and solid yellow centerline; raw loose gravel inner slope cut; dense golden-yellow autumn aspen/birch groves tightly bordering the road alongside deep dark conifer forests; pink-rose alpenglow lighting distant snow-dusted peaks under layered pastel dusk clouds.
  5. **`docs/references/1000004200.jpg` — Extreme Sheer Vertical Canyon Cliff Road:** Narrow mountain road carved directly along the rim of a sheer vertical striated rock plateau plunging straight down into a deep misty river valley far below (includes sub-views of narrow rock-cut cliff overhang tunnels and sheer canyon switchbacks).
  6. **`docs/references/1000004197.jpg` — Bright Highland Valley & Snow-Capped Alpine Range:** Winding mountain S-curve cutting across vibrant green rolling highland meadows toward towering jagged snow-capped peaks under crisp blue sky and sunlit cumulus clouds (target for `HIGHLAND_VALLEY` minimum floor & `CRISP_ALPINE` mood).
  7. **`docs/references/1000004198.jpg` — Raw Unguarded Overcast Forest Pass (`OPEN_SHOULDER`):** Damp slate-grey mountain tarmac curving gently with ZERO guardrails, raw natural gravel/dirt/grass verge, and dense tall conifers mixed with fiery orange-red autumn deciduous trees crowding immediately to the road edge under bright overcast clouds.
  8. **`docs/references/1000004196.jpg` — Narrow Conifer Corridor Framing Monumental Peak:** Tight winding 2-lane dark asphalt pass with sharp double-yellow centerlines, crisp white edge lines, raw gravel shoulders, towering dark Douglas fir/spruce walls tightly framing the driver's tunnel of vision (enhancing raw speed feel), leading straight toward a towering alpenglow snow peak.
  9. **`docs/references/1000004194.jpg` — Multi-Tiered Cliff Waterfall Vista:** Dramatic waterfalls plunging down dark mossy striated rock ledges surrounded by rich lush foliage with rising spray mist under a warm sunset sky.

### 4.3 Legacy Phase 1B Running Baseline Audit (`main.tscn` — 12 Installed Files & 8 Open Defects)
* **Currently Installed 12-File Legacy `main.tscn` Baseline:**
  1. `resources/env_default.tres`
  2. `scripts/systems/render_backend.gd`
  3. `shaders/surface/terrain_alpine.gdshader`
  4. `shaders/surface/road_asphalt.gdshader`
  5. `scripts/world/world_config.gd`
  6. `scripts/world/road_spine.gd`
  7. `scripts/world/terrain_chunk_builder.gd`
  8. `scripts/world/road_chunk_builder.gd` *(parse-fixed lines 5–6 `static var`)*
  9. `scripts/world/phase1b_world.gd`
  10. `scripts/ui/curve_ribbon.gd`
  11. `scripts/core/boot_verify.gd`
  12. `scenes/main/main.tscn`
* **Verified Device Telemetry (`1000014941.jpg`–`1000014952.jpg` on Adreno 830):** Runs natively on Godot 4.8 `mobile` Vulkan with `0` red errors at `119–122 FPS` (`9.16–9.28 ms` frame time), `56–110` draw calls, `129.2–129.6 MB` RAM post-streaming across 53–59 chunks. Rejected as final visual or infinite-world target; every defect is mapped below:
* **Complete 8-Defect Ledger Mapped Directly to Unified Phases:**
  | Bug # | Observed Defect & Device Evidence | Root Cause | Assigned Unified Fix Phase |
  | :--- | :--- | :--- | :--- |
  | **Bug 1** | **Exposed 16 m Vertical Cut-Off Mountain Walls** (`1000014941`, `1000014943`, `1000014945`) | `CHUNK_HALF_X = 2` (5 chunks wide) leaves 16 m vertical chunk skirts exposed directly against empty sky. | **Phase 1 (Sandbox 1):** `3.6 km` Nested Square-to-Circle Clipmap Horizon Collar stitched to exact active chunk perimeter. |
  | **Bug 2** | **Smooth Clay-Like Mountain Slopes** (`1000014941`, `1000014943`, `1000014950`, `1000014952`) | Plain procedural FBM over `3.2 m` grid with no erosion ridges, strata normals, or PBR rock maps. | **Phase 1 (Sandbox 1) + Phase 4 (Sandbox 4):** IQ derivative-warped pseudo-erosion + 3-axis Triplanar cliff strata + `512 px` micro-detail normal (`0.8 m`) now; 2K ASTC PBR rock maps + Adaptive POM in Phase 4. |
  | **Bug 3** | **Dead-Flat Terrain & Sterile Straight Laser Road** (`1000014947`, `1000014948`, `1000014950`) | `FLAT_VALLEY` / `ROLLING_HILLS` feel empty/flat and `STRAIGHT` mode is a dead-straight ruler. | **Phase 1 (Sandbox 1):** Raise minimum floor to `HIGHLAND_VALLEY` and replace `STRAIGHT` with AASHTO clothoid `FAST_SWEEPER`. |
  | **Bug 4** | **Continuous Guardrails Everywhere** (`1000014941`, `1000014943`, `1000014950`, `1000014952`) | Unbroken guardrails along every drop-off feel like bowling-lane bumpers. | **Phase 1 (Sandbox 1):** Cap profiled W-beam steel guardrails to `~25–35%` of sharpest outer cliff bends, alternating with raw drop-offs, open 2-rail wood fences, dry-stone walls, and `12 m` delineators. |
  | **Bug 5** | **Floating White `CurveRibbon` Streak** (`1000014941`–`1000014950`) | Top-center `CurveRibbon` lacks dark backing pill, blending into bright horizon sky. | **Phase 1 (Sandbox 1):** Lower Y-anchor slightly + add clean translucent dark rounded backing pill. |
  | **Bug 6** | **Basic 2-Color Gradient Sky, No Clouds, No God Rays, Static Lighting** (`1000014941`–`1000014952`) | Placeholder `ProceduralSkyMaterial` + 4 static moods fail photorealism. | **Phase 2 (Sandbox 2A):** Half-res Rayleigh/Mie/Ozone 24h sky + drifting 3D volumetric clouds + Beer Shadow Maps + Froxel Fog + quarter-res god rays. |
  | **Bug 7** | **Fake Flat Roughness-Blob Puddles** (`1000014945`–`1000014952`) | `road_asphalt.gdshader` only varies roughness on 2D noise with zero real reflections. | **Phase 2 (Sandbox 2B):** Tangent-plane (`0.33×` res) + SSR + Cubemap hybrid Schlick Fresnel RainFX puddles pooled in wheel ruts/cracks. |
  | **Bug 8** | **Main-Thread Streaming Drop (`4–8 FPS` / `120–245 ms`) & Finite A->B->A Strip** (`1000014945`–`1000014952`) | Synchronous main-thread chunk building (`CHUNKS_PER_FRAME = 3`) + finite back-and-forth spline test + meter-by-meter lane wobble. | **Phase 1 (Sandbox 1):** Unbounded infinite forward AASHTO road + `WorkerThreadPool` async streaming (`<= 2` commits/frame, reverse removal) + `500 m` XZ Floating Origin + `2.6–5.2 km` terrain-locked corridors. |

---

## 5. Phase 1 (Sandbox 1) — Infinite Real-World AASHTO Roads, IQ Erosion, Clipmap Horizon & Async Streaming

*(Active Sandbox Target: `scenes/sandboxes/sandbox1_terrain_roads.tscn` — strictly isolated, NEVER breaking `main.tscn`)*

### 5.1 True Unbounded Infinite Forward Road & Inverted Road-Spine-First Architecture
* **Hard Infinite Mandate:** The road streams strictly forward forever (`_car_s` advancing monotonically along `-Z` via soft heading clamp `1.16 * tanh(...)` guaranteeing `cos(theta) > 0.399`, mathematically zero self-intersection). **NEVER build a finite A->B->A ping-pong strip.**
* **Inverted "Road-Spine-First" + Road-First 2D SDF Strip:**
  * *Why Road-First Beats Slow Roads Mountain-First:* Generating a heightmap first and routing a road around steepness traps roads on gentle hilltops or creates chunk-seam walls slicing through asphalt. Hope 3D generates an annotated arc-length road spine FIRST, then carves a banked shelf / rasterizes a lightweight **2D Road SDF Strip** (`terrain_height = road_height + smooth_distance_mask * mountain_noise`, where `mask = 0.0` strictly across the roadbed).
  * Guarantees **0% road clipping** across sheer vertical cliffs and plunging canyons in ~150 lines of clean math, giving every GPU shader (terrain, shoulders, grass, tree exclusion, puddles) an $O(1)$ signed distance lookup to the road edge.
* **1-to-1 Real-World AASHTO Civil Highway Horizontal Alignment:**
  * Replaces fake sine-wave squirming with true civil-engineered piecewise elements:
    1. **Straight Tangent** (`k = 0`)
    2. **Clothoid (Euler) Entry Spiral** (linear curvature ramp `0 -> k_arc` synchronized linearly with superelevation banking up to AASHTO rural alpine snow/ice max **`8–10%`** / `9.5%`, `MAX_BANK_RAD = 0.115 rad` ceiling)
    3. **Constant-Radius Circular Arc** (`k = k_arc` holding steady steering angle through the apex)
    4. **Clothoid Exit Spiral** (linear curvature ramp `k_arc -> 0` unwinding banking smoothly)
  * **Longitudinal Elevation & Smoothing:** 9-point moving-average elevation smoothing kills vertical kinks; bounded realistic grades **`1.0%–8.2%`**; `C^∞` periodic 120°-shifted squared-cosine weights `[0.55, 1.05, 1.45]` / smooth transition aprons guarantee zero modulo wrap cliffs.
  * *(R&D Math Reference Preserved: If non-monotonic switchback loops are ever enabled in a future custom mode, apply Slow Roads' 3-tier sliding heading-window anti-loop check — `20` nodes (`200 m`), `60` nodes (`600 m`), `150` nodes (`1.5 km`) capped at `~195°` + spatial repulsors + arched ravine viaduct bridges.)*
* **Verified Road Cross-Section & Embankment Geometry:**
  * `SAMPLE_STEP = 2.0 m`, `SHOULDER_EXTRA = 2.7 m`, `ROAD_CROWN = 0.045 m` (~2% camber), `COLS = 7` cross-section points (`static var PROFILE_DROPS = [-6.0, -0.07, 0.0, 0.0, 0.0, -0.07, -6.0]`, `static var PROFILE_US = [0.0, 0.08, 0.22, 0.5, 0.78, 0.92, 1.0]`).
  * **`-6.0 m` Solid Embankment Skirts:** Extrude downward gravel/rock embankment skirts along both outer edges so the road NEVER looks like a paper-thin floating strip over cliff overhangs.
  * **Seamless Tapered Verge Blend:** Tapered asphalt-to-gravel/moss shoulder transition (ZERO rigid blocky concrete curb tunnels).
  * **Jolt Road Colliders:** `StaticBody3D` + `ConcavePolygonShape3D` built cleanly across the 4 inner drivable strips (`cols 1..4`) per road slice.
  * **Anti-Z-Fighting:** Single continuous road ribbon positioned cleanly above the carved terrain bed (`polygonOffset` / exact clearance drop).
* **MUTCD Real-World Road Markings (`road_asphalt.gdshader`):**
  * Packing: `UV.y` = unbroken arc length (m), `UV2 = (signed_lat_m, base_hw_m)`, `COLOR = (center_alpha, left_edge/12, right_edge/12, curve_double_yellow / pullout_flag)`.
  * Exact **`14 cm`** `fwidth` anti-aliased white shoulder edge lines inset **`28 cm`** inside asphalt border (with realistic noise-based paint flaking — never sterile vector stripes).
  * **Solid Double-Yellow Centerline** on curves (`|k| > 0.0020`), **Dashed Yellow Centerline** (`12 cm` wide, `3.6 m` dash / `9.0 m` cycle) on clear straight tangents, smoothly fading out to **zero yellow centerline** on 1-lane cliff roads via `smoothstep(2.55, 3.05, hw)`; adaptive single-lane vs. dual-lane wheel rut wear and tar cracks.

### 5.2 Strict Real-World Lane Morphing Law (`AUTO` vs. Fixed Modes) & `WorldConfig`
* **Real-World Terrain-Locked Lane Morphing — ONLY IN `AUTO` MODE:**
  * Macro geological corridors persist naturally for **`2.6–5.2 km`** (zero meter-by-meter rubber-banding or short fixed-period oscillations).
  * Highway width stays **100.0% constant (`0.000 m` wobble)** across each corridor based strictly on surrounding terrain class:
    * Open `HIGHLAND_VALLEY` -> **Wide Valley Highway (`12.4 m` / `6.2 m` hw)**
    * `ROLLING_HILLS` -> **Standard 2-Lane Pass (`9.0 m` / `4.5 m` hw)**
    * Narrow Canyon Gorge -> **Mid Canyon Touge (`6.4 m` / `3.2 m` hw)**
    * Sheer Cliff Ledge -> **Tight 1-Lane Cliff Pass (`4.4 m` / `2.2 m` hw, zero yellow centerline)**
  * Only when the surrounding terrain corridor actually transitions does the road execute a clean **`180 m` AASHTO merge/widen taper** (matching AASHTO 45–60 mph 45:1–60:1 rural lane-drop taper standards) before locking flat at the new real-world width.
* **ALL Fixed / Selected Modes Strictly Locked (`0.000 m` Width Drift):**
  * Width modes: `ONE_LANE_TIGHT (4.4 m)`, `MID_TOUGE (6.4 m)`, `TWO_LANE_STANDARD (9.0 m)`, `WIDE_TWO_LANE (12.4 m)`, `AUTO_MORPHING`. Selecting any fixed width locks width with **`0.000 m` drift forever** (aside from intentional `420 m` scenic pull-outs), keeping curves, banking, markings, and sightlines 1-to-1 realistic.
  * Road styles: **`FAST_SWEEPER`** (replaces sterile dead-straight ruler with real flowing high-speed sweeps mixed with straights), `GENTLE_FLOW`, `WINDING`, `SWITCHBACK`, `AUTO_MIXED`.
  * Terrain reliefs: **`HIGHLAND_VALLEY`** (minimum terrain floor — NEVER dead-flat plains; matches or exceeds *Slow Roads* mountain/hill relief framed by rolling ridges and distant alpine ranges), `ROLLING_HILLS`, `TRUE_MOUNTAINS` (sheer `120–260 m` cliffs, plunging `-58 m` to `-65 m` misty canyons), `AUTO_EXPLORER`.
  * World modes: `CUSTOM_FIXED` vs. `CONTINUOUS_INFINITE` + deterministic integer `world_seed` (fresh seed each session + `NEW SEED` button).
  * **5 Curated Premade Combos:**
    1. **Real World Auto** (Seed `515`: Auto Morph + Auto Mixed + Auto Explorer + Golden)
    2. **Alpine Pass** (Seed `101`: 2-Lane `9.0 m` + Winding + True Mountains + Golden)
    3. **Touge Rush** (Seed `207`: 1-Lane `4.4 m` + Switchback + True Mountains + Storm/Overcast)
    4. **Grand Tourer** (Seed `309`: Wide 2-Lane `12.4 m` + `FAST_SWEEPER` + `HIGHLAND_VALLEY` + Crisp)
    5. **Canyon Mid** (Seed `412`: Mid Touge `6.4 m` + Winding + True Mountains + Misty Dawn)

### 5.3 Eroded Alpine Geology, Mountain Self-Shadowing, 500-Station Proof & 3.6 km Clipmap Collar
* **Inigo Quilez Analytical Derivative-Warped Pseudo-Erosion:** Single-pass analytical quintic Hermite derivatives `(val, d/dx, d/dz)` + domain warping + golden octave rotation (`[[0.8, -0.6], [0.6, 0.8]] * 2.02`) + slope-gradient damping **`1.0 / (1.0 + e * dot(d, d))`** carving serrated alpine ridges, V-shaped hydraulic gullies, and talus/scree fans—eliminating smooth clay mounds.
* **3-Axis Triplanar Cliff Strata + Close-Up Detail + Self-Shadowing:**
  * True 3-axis Triplanar procedural rock strata & cliff fracture normals on steep slopes (`> 34°–35°` / `normal.y < 0.65`) eliminating vertical UV clay streaks, layered with a tiny **`512 px` micro-detail normal map tiled at `0.8 m`** for razor-sharp rock detail inches from the car.
  * **Analytical Heightmap Sun Self-Shadowing (`4–6` ray steps toward sun in terrain/road shader):** Distant `3.6 km` mountain peaks cast real alpine valley shadows at `~0.3 ms` cost, paired with real `DirectionalLight3D` cliff shadows (`220–260 m`, `3` splits, `blend_splits = false`), vertex concavity AO (`0.50..1.0` computed from neighbor-height concavity), upward **Hemisphere Ground Bounce** (`bounce_tint * base_col * bounce_factor * 0.28`), and quadratic height-pooled valley mist.
* **Strict Road-Corridor Carving & Mandatory Phase 1 Automated 500-Station Proof Test:**
  * Hard corridor clamp: for every terrain vertex `(vx, vz)`, compute exact signed horizontal distance `d` to nearest road spine (`sampleStep = 2 m`): if `d <= roadHalfWidth + 3.5 to 5.5 m`, force `terrainY <= roadY - 0.16 to -0.24 m`, then cubic-hermite `smoothstep` out to `roadHalfWidth + 16 to 20 m`, clamping max adjacent vertex deltas to eliminate sky spikes.
  * **Mandatory Automated Proof Test (Must Pass Before Zipping Phase 1):** Sample **`>= 500` stations across `0–5 km`** (explicitly including the tightest switchback/hairpin bends) × **`5` lateral offsets (`-hw`, `-0.5*hw`, `0`, `+0.5*hw`, `+hw`)** = `2,500+` exact samples and assert **`terrainHeight <= roadHeight - 0.05 m`** at EVERY single point (hard fail if even 1 point pokes through).
* **3.6 km Nested Square-to-Circle Clipmap Horizon Collar (`1` Draw Call):**
  * `Ring 0` traces the exact rectangular world-space outer perimeter of the active `5×8` terrain chunk grid (`144` border verts matching exact carved border height -> `0.00 m` seam gap, ZERO exposed `16 m` cut-off walls, ZERO interior vertices that can poke through active roads or canyons).
  * Expands logarithmically across `15` concentric rings out to **`3,600 m`** (`Camera3D.far = 4500–5000`) into layered snow-dusted alpine massifs blended smoothly into atmospheric aerial perspective.
* **Chunk Mesh Specs:** `CHUNK_SIZE = 128.0 m`, `TERRAIN_SUBDIVS = 40` (`3.2 m` step), padded `43×43` (`subdivisions + 3`) border grid for bit-identical cross-chunk normals, `CHUNK_HALF_X = 2`.

### 5.4 World-Locked Intermittent Danger Barriers, 420 m Pull-Outs & Async Streaming Core
* **Zero-Sliding World-Locked Barriers (`idx = floor(s / spacing)`, `worldS = idx * spacing` — NEVER relative to `car.s`):**
  * Evaluated independently on Left and Right sides with verified `cross(forward, up)` lateral sign (`RailL` physically on driver LEFT, `RailR` on driver RIGHT) across `120–350 m` deterministic stretches:
    * **`SILVER_METAL` (`~25–35%` of sharpest outer cliff bends/drop-offs ONLY):** Profiled corrugated galvanized steel W-beam guardrail on dark posts with sloped end-caps capping every start/end cleanly.
    * **`OPEN_SHOULDER`:** Zero barrier — raw exposed cliff drop-offs, open grass/wildflower shoulders, unobstructed off-road driving.
    * **`WOOD_RAIL`:** Real open 2-rail rustic dark-timber post-and-rail fence (genuine air gaps between posts and rails, NEVER flat brown boxes) on gentler embankments.
    * **`DRY_STONE`:** Tapered weathered mossy dry-stone wall along rolling highlands.
  * **1-Draw-Call `MultiMesh` `12 m` Alpine Delineator Posts:** Retroreflective white/amber/dark alpine markers lining open cliff edges (amber on drop-off side, white on inner side).
* **Built 420 m Scenic Overlook Pull-Outs:** Every `420 m`, a `56 m` raised cosine bell widens the canyon-overlook shoulder by `+3.5 m`, flattens banking by `65%`, and wraps road mesh, edge markings, Jolt colliders, terrain carving, and barriers cleanly around the bay.
* **Zero-Hitch Async Streaming, 500 m Floating Origin & Profiler Core:**
  * **`WorkerThreadPool` Background Streamer:** Mutex-safe spine queries, pure-array worker threads computing terrain chunks and horizon collar off the main thread, committing **`<= 2` `ArrayMesh` uploads per frame** on the main thread, and removing expired chunk nodes **last-to-first** (Godot 4.8 `~200×` faster removal path) — eliminates Bug 8 (`4–8 FPS` freeze).
  * **`500 m` XZ Floating-Origin Rebasing:** Snapped to `128 m` chunk multiples (`rebase_distance_m = 500.0`, `origin_group = &"floating_origin"`, `shader_global_name = &"world_origin_offset"`, signal `origin_shifted(offset: Vector3)`); shifts `world_root` children on XZ (preserving mountain altitude Y), syncs `RigidBody3D` via `PhysicsServer3D.body_set_state(rb.get_rid(), PhysicsServer3D.BODY_STATE_TRANSFORM, xform)`, accumulates into `cumulative_offset`, and pushes to global shader parameter `world_origin_offset` (eliminating 32-bit float jitter past 100+ km).
  * **Dark-Backed `CurveRibbon` HUD:** Lowered Y-anchor + translucent dark rounded backing pill (`alpha ~0.54`), sampling next `150–220 m` (`12 × 18 m`) of road curvature + player chevron + gold dot when a scenic pull-out is within `108 m`.
  * **`PerfHUD` + Dynamic Thermal Scaler + Boot Shader Pre-Warm:** Live EMA GPU/CPU ms (`<= 14.5 ms` Green / `<= 16.6 ms` Yellow / `> 16.6 ms` Red), FPS, Scale %, Vis/Shd 3D Draw Calls, VRAM/RAM MB; thermal scaler floor **`0.75`** (**never below `0.85` pre-SGSR 2.0**); off-screen boot shader pre-warming.

---

## 6. Phase 2 (Sandboxes 2A & 2B) — Payback 3 Benchmark, Zero-PC 2-Track Path-Tracing Gate, Dynamic 24h Sky, Volumetrics & RainFX Puddles

### 6.1 Payback 3 (Dec 2026) Mobile Benchmark & Why Hope 3D Aims Higher
* **What Payback 3 Ships on Android (~300–500 MB):** Real-time Path Tracing, Volumetric Fog, Sun + Moon Shadows, Real-Time Reflections, Lamp Highlights, HDR, Shutter Angle, and Dynamic Resolution Scaling (DRS).
* **Where Payback 3 Falls Short — And How Hope 3D Beats It:**
  * Payback 3 blurs heavily under aggressive DRS and drops to `~15–18 FPS` with thermal overheating at `100%` native resolution because it spreads its GPU budget across a sprawling `1,000 km²` low-poly GTA city.
  * Hope 3D dedicates **100% of Snapdragon 8 Elite / Adreno 830 compute and tile bandwidth** to **ONE ultra-dense alpine mountain corridor + ONE hero car**, replacing blurry DRS with **Qualcomm SGSR 2.0** (`0.75` floor) + genuine scanned photogrammetry assets + AgX HDR + EV100 auto-exposure.

### 6.2 Zero-PC 2-Track Phone-Only Path-Tracing Hardware Gate (Run at Start of Sandbox 2B)
Before committing lighting code in Sandbox 2B, execute this exact hardware gate directly on Snapdragon 8 Elite / Adreno 830:
* **Track A — True Native Hardware Ray Tracing (Zero PC, Zero C++):**
  * Run a 30-line Godot 4.8 `RenderingDevice` BLAS/TLAS acceleration-structure feature probe directly on Adreno 830 under the `mobile` Vulkan renderer using pure GDScript + `.glsl` compute `CompositorEffect` (modeled on Godot Asset Library #5657 `RayTracingCompositorEffect`).
  * If BLAS/TLAS hardware RT is supported and fits within our `14.5 ms` GPU cap, build **1-ray/pixel + ReSTIR spatiotemporal reservoir reuse + Edge-Stopping Spatial A-Trous Temporal Denoising** (plus id Tech 8 **World Radiance Cache + 6 Cascaded `16×16×16` Irradiance Volumes** updated interleaved `1 cascade/frame`, firing `16–64` visibility rays/probe; **Surfel-Based GI** & **Cascade Light Grids** ~30 MB VRAM supporting up to 30,000 decals preserved in R&D vault).
* **Track B — Guaranteed Phone-Only Compute Path Tracing (Zero C++, Zero PC, Sharp 60 FPS):**
  * If stock Android Godot 4.8 `mobile` blocks BLAS/TLAS extensions, immediately deploy pure Vulkan compute **Radiance Cascades** (exploits the penumbra theorem: high spatial res near, high angular res far for crisp noise-free GI, reflections, and soft shadows purely in compute/fragment shaders) / **`SSRT_GI_CompositorEffect`** + **Analytical SDF World Shadows** + **Multi-Bounce Hemisphere GI (`* 0.28`)** + **Crevice AO** + **Froxel Volumetric Fog** + **Tangent-Plane/SSR Puddles** + **Qualcomm SGSR 2.0**.

### 6.3 Sandbox 2A — Dynamic 24-Hour Physical Sky, 3D Volumetric Clouds, Froxel Fog & Mad Max Storms
* **Half-Res Physical Sky Shader (`shader_type sky; render_mode use_half_res_pass;`):**
  * Renders ~4× faster on mobile while feeding real-time clouded sky radiance directly into scene ambient IBL and specular reflections.
  * **Rayleigh Scattering** (deep cobalt zenith shifting to warm amber/crimson at low solar elevation), **Mie Scattering** (silver-gold forward scatter halo around sun disk & hazy backlit valleys), and **Ozone Absorption** (deep twilight blues/purples), paired with **Gran Turismo 7 compact precomputed atmospheric scattering LUT** for ultra-cheap distant aerial perspective without per-pixel sky raymarching.
  * **Drifting 3D Raymarched Volumetric Clouds (`50%` Half-Res):** Multi-layer clouds with temporal reprojection, blue-noise dithering, multi-octave weather maps, bright silver-lined sunlit rims (Beer-Lambert/powder), dark ambient-lit undersides, synced to `global_wind_vec`.
  * **`2048×2048` Beer Shadow Maps:** Casts massive rolling dark cloud shadows rapidly across alpine mountains, forests, and wet asphalt without expensive secondary raymarching.
  * **Continuous 24-Hour Sun/Moon Cycle (`LOCKED` vs. `24H CYCLE` Toggle):** `RenderBackend` smoothly orbits `SunLight`, updates sky/horizon/fog continuously across 24 hours, and transitions solar energy to cool moonlight + car `SpotLight3D` headlights at night with zero mesh rebuilds.
  * **Curated 12 Dramatic 4K Pure Sky HDRIs (Lighting Reference / Optional Static Mood Mode — Flat Skies Permanently Banned):**
    * *Permanently Banned:* `syferfontein_0d_clear_puresky`, `syferfontein_1d_clear_puresky`, `kloofendal_43d_clear_puresky`, featureless flat grey domes.
    * *Approved 5 Dramatic Buckets:*
      * `day_sun_clouds`: `kloofendal_48d_partly_cloudy_puresky`, `kloofendal_38d_partly_cloudy_puresky`, `sunflowers_puresky`, `fouriesburg_mountain_cloudy`
      * `sunset_golden_rays`: `qwantani_sunset_puresky`, `evening_road_01_puresky`, `industrial_sunset_02_puresky`, `glasshouse_sunset`
      * `dawn_mist_clouds`: `kloofendal_28d_misty_puresky`, `qwantani_mid_morning_puresky`, `kloofendal_misty_morning_puresky`
      * `storm_dense_clouds`: `wasteland_clouds_puresky`, `kloppenheim_02_puresky`, `approaching_storm`
      * `twilight_clouds`: `qwantani_dusk_2_puresky`, `kloppenheim_06_puresky`, `kloppenheim_01_puresky`
* **Froxel Volumetric Fog, 6-Way Scattering, God Rays & Valley Mist:**
  * **Froxel Volumetric Fog (`160×90×64` Half-Res, Temporal Blue-Noise Reprojection):** Divides camera frustum into a 3D voxel grid injecting fog density, sunlight scattering, and car headlight beams for a single cheap 3D texture lookup per pixel (zero slicing artifacts).
  * **Six-Way Volumetric Light Scattering:** Packs directional light absorption and scattering across `+X/-X/+Y/-Y/+Z/-Z` into 3 textures so sunlight shafts and headlights wrap realistically through mountain mist, tire smoke, and storm clouds.
  * **Quarter-Res Screen-Space Radial God Rays:** Soft, angle-faded crepuscular sunlight shafts slicing diagonally past mountain ridges, cloud breaks, and pine canopies into humid valley air during dawn, partly cloudy day, and golden sunset (aligned to live sun vector, zero hard quad edges).
  * **World-Height Valley Mist:** `depth_below = max(0.0, valley_mist_height - v_world_pos.y)` with quadratic curve `mist_t * mist_t * valley_mist_strength` pooling dense mist strictly inside deep canyon pockets while keeping foreground asphalt sharp.
* **Mad Max-Scale Thunderstorms & Snowstorms:**
  * **In-Cloud Sheet Lightning:** Injects transient embedded point lights directly into the volumetric cloud shader and froxel fog grid (multiplying light energy against cloud density noise) so towering thunderheads explode violently from within prior to a strike.
  * **Procedural Branching 3D Bolts & `100 ms` World Flash:** Midpoint-displacement 3D forked lightning bolts with super-bright HDR hot inner core + soft outer bloom; on strike, snaps a secondary shadow-casting directional light to the bolt's azimuth for **`80–150 ms` (`100 ms` target)** so trees, cliffs, and wet car bodywork cast flashing silhouettes, synced to speed-of-sound delayed thunder.

### 6.4 Sandbox 2B — RainFX Hybrid Tangent-Plane + SSR Fresnel Puddles, Weather Particles & Post-Processing
* **Hybrid Tangent-Plane + SSR + Cubemap Fresnel Puddles (Kills Phase 1B Roughness Blobs):**
  * Align the **Planar Reflection camera** dynamically to the car's **local road tangent plane** covering the nearest **`0–60 m`** of wet road, rendered at **`1/3` resolution (`0.33×`)** with grass and small props culled from the reflection pass (~75% cheaper, visually indistinguishable on rippled Fresnel water)—keeping reflections 100% aligned on banked and climbing mountain curves.
  * Blend smoothly beyond `60 m` into **SSR + real-time sky/valley cubemap** further down the bend.
  * Gate strictly via **Schlick Fresnel** (near-100% crisp mirror reflectance at low grazing driving angles mirroring 3D clouds, dark cliffs, overhanging trees, headlights, and crimson taillights; steep downward views expose soaked dark asphalt grain and cracks underneath) and physical height depressions (wheel ruts, tar cracks, drainage edges via `1024×1024` rain accumulation heightmap; drier along center road crown — NEVER 2D stickers).
* **Exact Assetto Corsa RainFX 4-Effect Wetness Equations (`uWetness 0..1`, `uRainIntensity 0..1`):**
  1. **Albedo Darkening:** Multiply porous asphalt/terrain/cliff albedo by `mix(1.0, 0.38, puddleMask * uWetness)` (~30–35% / ~32% general wet darkening across terrain, cliffs, and road; up to ~62% in soaked puddles).
  2. **Normal Flattening:** `mix(asphaltNormal, vec3(0, 0, 1), puddleMask * 0.92 * uWetness)` keeps standing water glass-sharp while damp shoulders stay coarse.
  3. **Roughness & Clearcoat Contrast:** `mix(asphaltRoughness * 0.85, 0.03, puddleMask * uWetness)` (puddle roughness **`0.02–0.05`**, `0.03` target vs. damp/dry **`0.75–0.78`**); `clearcoat = uWetness * 0.9`, `clearcoatRoughness = mix(0.28, 0.04, puddleMask)`.
  4. **Animated Concentric Raindrop Ripples:** When `uRainIntensity > 0`, perturb puddle normals inside `puddleMask > 0.5` with time-animated expanding concentric ripple rings.
* **Strict Reflection, Anti-Plastic & Bloom Clamps:**
  * Dry weathered asphalt/gravel stays matte and coarse (zero plastic gloss or unexplained shines where no light source exists).
  * Restrict road mirror/SSR reflections strictly to **`roughness < 0.15 && wetness > 0.25`** (zero stretched vertical mirror smears on dry gravel or dry asphalt).
  * Exclude BMW M3 body paint and glass from noisy low-res screen-space SSR.
  * Clamp bloom luminance threshold **`> 1.25–1.38`** (`glow_hdr_luminance_cap = 6.0`; HDR automotive emissives `> 1,500-nit` equivalent) so wet speculars never cause blinding white-orange flares across asphalt.
* **Weather States & Soft Radial Gaussian Micro-Particles:**
  * **Default Startup Weather:** **`CLEAR (DRY)`**. Explicit states: `CLEAR (DRY)` | `MIST` | `RAIN` | `STORM` | `SNOW` + quick `RAIN: ON / OFF` HUD toggle. Selecting `CLEAR` immediately sets rain meshes 100% hidden (`visible = false`), `uWetness = 0.0`, rain audio gain `0.0`, and restores sunlit/cloudy sky.
  * **Rain Streaks:** Thin, soft, wind-slanted translucent rain streaks inside a `30 m` camera box pushed strictly outside a **`2.6 m` camera bubble** (NEVER thick bright vertical bars or clipping through camera lens; 100% hidden in `CLEAR`).
  * **Soft Radial Gaussian + fBM Puff Sprites (`transparent = true`, `depth_draw_never`, `NormalBlending`, zero dark borders):** Sunlit dust motes, evening forest-edge fireflies, drifting spring petals, swirling autumn leaves, falling winter snow, wet rear-tire spray & tire smoke (**strictly gated on `speedKmh > 12 && !isPaused`** — zero particles at `0 km/h` or paused), off-road dust, winter snow spray, and subtle twin-quad exhaust vapor.
* **Filmic Post-Processing, SGSR 2.0 & Style Presets:**
  * **Qualcomm SGSR 2.0** temporal upscaling reconstructing native sharpness from `0.75–1.00` internal render scale.
  * **AgX Tonemapping (`tonemap_mode = 4`) + Physical EV100 Auto-Exposure** (~`0.5 s` blinding sunlight eye adaptation exiting dark forest canopies or cliff tunnels).
  * **3 Signature Cinema Lighting Presets:** *Golden Sunset* (warm amber rim light + sunlit valley mist), *Moody Storm* (deep slate contrast + dark soaked asphalt + crimson taillight reflections), *Crisp Overcast Daylight* (diffused cool light + rich emerald pines + clean puddles) — plus 4 `RenderBackend` base moods (`GOLDEN_AFTERNOON` `wet=0.62/mist=0.48`, `STORMY_OVERCAST` `wet=0.86/mist=0.70`, `MISTY_DAWN` `wet=0.74/mist=0.66`, `CRISP_ALPINE` `wet=0.32/mist=0.35`).
  * **4 `STYLE` Color-Grading Film LUTs:** *Photoreal Natural*, *Warm Golden Sunset*, *Muted Vintage*, *Cool Twilight*.
  * **Optional 1-Pass "Dashcam Realism" Optical Imperfection Filter:** Lightweight toggleable post-process adding subtle barrel lens distortion, slight chromatic edge dispersion, fine CMOS sensor grain, and subtle speed-reactive edge vignette (`~0.18` strength).

---

## 7. Phase 3 (Sandbox 3) — Driving Soul: Jolt 4-Raycast Pacejka Physics, Split/Tilt Controls, 7-Mode Camera Rig & Minimal HUD

### 7.1 Jolt 5.6.0 4-Raycast `RigidBody3D` Suspension + Pacejka Magic Formula Tires
* **Physics Architecture (Replaces `VehicleBody3D` & Permanently Bans Terrain-Normal Snapping):**
  * Plain **`RigidBody3D`** running on **Jolt Physics 5.6.0 (`60 Hz` + physics interpolation)** with **4 allocation-free `_into` downward raycasts** (FL, FR, RL, RR) querying road Jolt colliders (`ConcavePolygonShape3D`) and off-road terrain heightfields directly.
  * Computes **Hooke's Law spring-damper math (`F = -kx - cv`)** + **Pacejka Magic Formula** empirical lateral/longitudinal tire grip curves (~120 lines pure math).
  * **Authentic Weight Transfer & Anti-Rollover Stability:** Visible nose dive under hard braking, rear squat on throttle, natural cornering body roll into banked curves, speed-dependent aerodynamic downforce, progressive drift slip angles, real gravitational fall physics over crests, **`±35°` anti-rollover stability clamp (`±40°` max airborne)** + gentle uprighting stabilization (prevents flipping upside-down on curbs/hills while keeping genuine suspension bounce).
* **Dual Toggleable Handling Presets (`VEHICLE` / `SETTINGS`):**
  * **`REALISTIC` (Sim):** Authentic weight transfer, suspension stiffness, genuine understeer/oversteer, longer wet braking distances, full surface grip limits, and drift slip with tire smoke/spray.
  * **`ARCADE` (Forgiving / Chill):** Assisted stability control, boosted lateral cornering grip, snappier acceleration, effortless controlled drifts without spinouts.
* **Surface-Reactive Traction Multipliers & True Off-Road Freedom:**
  * Dry Asphalt **`1.00`** | Wet Asphalt / Puddles **`0.78`** (+ deep puddle hydroplaning drag & yaw tug) | Loose Gravel Shoulder **`0.68`** | Off-Road Grass / Mud **`0.58`** | Winter Snow / Ice **`0.48–0.50`**.
  * **True Off-Road Freedom:** ZERO invisible walls along open road edges (`OPEN_SHOULDER`). Sample terrain height & surface normal independently under all 4 wheels anywhere on the heightfield (applying off-road drag, uneven bumpiness, and dirt/grass/snow kickup). Solid physical collision triggers ONLY against an actual physical barrier mesh (`SILVER_METAL`, `DRY_STONE`, `WOOD_RAIL`) or sheer vertical rock cliffs. `RESET` smoothly restores car onto nearest road node.
* **Gearbox, Reverse & Mobile Steering Filter:**
  * 6-speed automatic/sequential transmission with realistic RPM drops and brief gear-shift torque cuts.
  * **Reverse Gear (`R`):** Braking smoothly brings car to `0 km/h`; holding `BRAKE/REV` for **`0.35 s`** while stopped engages smooth Reverse.
  * **Speed-Sensitive Steering + Counter-Steer Damping:** Tight responsive turn-in at low speeds, progressive steering attenuation above `100 km/h` + subtle counter-steer damping so raw Pacejka physics never feel twitchy on touch glass or tilt sensors.
  * **Android Haptics:** Tuned phone vibration pulses for gear shifts, rumble strips, gravel shoulders, guardrail scrapes, and close thunder shockwaves.

### 7.2 Controls & Curve-Aware Pure-Pursuit Autodrive (Strictly NO Combined Joystick)
* **Split Multi-Touch Controls:** Independent Left `<` / `>` steer pads (+ optional toggleable `HANDBRAKE / DRIFT` button) on bottom-left; separate progressive `BRAKE/REV` and `GAS` (+ optional `BOOST`) pedals on bottom-right. Tracked strictly by **`pointerId`** (`Map<pointerId, ControlAction>`) across press/release/cancel so holding Steer + Gas simultaneously never sticks, drops inputs, or conflicts with 360° camera orbit dragging.
* **Gyroscope Tilt-to-Steer:** Full DeviceOrientation/accelerometer steering with ON/OFF toggle, portrait/landscape axis mapping, sensitivity slider, deadzone slider, and 1-tap **Recalibrate Tilt** button.
* **Full Slow Roads Keyboard Shortcuts (Bluetooth Keyboard / Future Desktop):**
  * `W/S` or `Up/Down`: Gas / Brake / Reverse | `A/D` or `Left/Right`: Steer | `Space`: Handbrake | `Shift`: Boost | `R`: Reset to road | `F`: Toggle Autodrive | `C`: Cycle camera | `U`: Hide/Show HUD | `H/L`: Headlights | `Q/E`: Cycle weather/season | `M`: Mute audio | `Mouse Scroll Wheel`: Adjust Autodrive target speed | `` ` `` (backquote): Free-fly photo camera | `Esc`: Close open drawer/panel.
* **Curve-Aware `[ AUTODRIVE ]` (Cruise AI):**
  * Pure-Pursuit + Cross-Track Error spline controller: dynamic lookahead `L = clamp(12 + speedKmh * 0.25, 14, 38)` meters along right-lane centerline (`laneOffset = +roadHalfWidth * 0.42`, centered on 1-lane roads).
  * Steering sign strictly verified via 2D cross product (`forward.x * toTarget.z - forward.z * toTarget.x`) so it always steers INTO corners, never into cliffs.
  * Reads upcoming curvature **`30–90 m`** ahead to modulate speed cleanly (`65–95 km/h` straights down to `35–45 km/h` tight hairpins; live `- / +` target cruise speed `40–140 km/h`); clean automatic transmission upshifting past 2nd gear; instant smooth handoff on manual steer or tap.

### 7.3 7-Mode Camera Rig, Visceral Speed Immersion & Complete Minimal HUD
* **7-Mode Camera Rig (`CAM` Cycle):**
  1. **Chase (360° Free Orbit):** True car-centered spherical coordinates (`pivot = car.pos + (0, 1.15, 0)`, unclamped `orbitYaw` `-∞..+∞`, horizontal drag `-dx * 0.007`, clamped `orbitPitch` `0.10..1.15 rad` / `4°–78°`, `orbitDistance = 4.8–5.2 m`, pinch-to-zoom `3.5–9.0 m`, speed-reactive pull-back `3.5–4.5 m` dynamic band + FOV expansion + lateral G-force cornering sway + suspension/RPM micro-shake, hard terrain floor clamp `camY = max(camY, terrainHeight(camX, camZ) + 0.6..0.9 m)`). **`Auto-Center` defaults to OFF** (toggleable 4 s idle gentle recenter while moving; double-tap canvas or `RECENTER` snaps smoothly behind car).
  2. **Far Scenic Chase (`7–10 m`).**
  3. **Cockpit / Interior View:** Positioned at true driver eye-level below roof headliner and slightly forward toward windshield (`camera.near = 0.08`, clear windshield transmission) so black roof headliner NEVER blocks the top 40% of screen while framing road + real BMW dashboard and rotating steering wheel.
  4. **Dashcam / Windshield First-Person Cam:** Core 12th Hour / Bodycam speed-immersion view paired with optional 1-pass Dashcam optical-imperfection shader.
  5. **Hood Cam** (rolls physically with chassis suspension).
  6. **Bumper Cam** (maximum low-to-asphalt sense of speed).
  7. **Cinematic Orbit** & **Free-Fly Photo Mode** (plus automatic panoramic showcase camera when parked at scenic rest stops).
* **Physical Sense-of-Speed Feedback:** Speed- and engine-RPM-driven camera micro-shake/jitter, rushing peripheral wind/mist edge particles, **metallic guardrail scrape sparks** triggered by side collision traces along steel W-beams, and **pooled/detached native `Trail3D`** wet tire spray & skid ribbons.
* **Complete Minimal Mobile-First HUD & Universal UX:**
  * Responsive across portrait & landscape with zero right-edge button cutoff and zero invisible pause overlays blocking taps (tapping `Paused`, `GAS`, or steering clears pause cleanly).
  * **Top Bar:** Frosted-glass backed **`KILOMETERS`** odometer (+ optional `ALT` / toggleable `PerfHUD`) top-left; dark-backed **`CurveRibbon`** top-center; **`KM/H`** speedometer + **`Gear (R / 1–6)`** + physics badge top-right.
  * **Bottom Bar:** `WORLD` | `SEASON` (`DYNAMIC`/`SPRING`/`SUMMER`/`AUTUMN`/`WINTER`) | `TIME` | `WTHR` (`CLEAR`/`MIST`/`RAIN`/`STORM`/`SNOW` + `RAIN: ON/OFF`) | `STYLE` | `VEHICLE` | locked-slot **`[ AUTODRIVE -/+ ]`** | `CAM` | `RESET` | `JOURNAL` | `MUSIC` | `AUDIO` | `SETTINGS`.
  * **Universal Menu Close & Hide HUD:** Single `activePanel` state, prominent top-right **`✕ CLOSE`** button on EVERY drawer/panel, clickable transparent outside backdrop (tap anywhere outside or `Esc` to close), plus 1-tap **`HIDE / SHOW HUD`** icon.
  * **Full Settings Drawer:** Physics Mode (`REALISTIC`/`ARCADE`), Control Mode (`Split Touch` / `Tilt` + deadzone/sensitivity/calibrate / `Keyboard`), Auto-Center Camera toggle, Handbrake toggle, Rest Stops `ON/OFF`, Time Cycle (`LOCKED` / `24H CYCLE`), Graphics & Thermal Tuning (Quality Low/Med/High/Ultra, SGSR 2.0, Shadows, Tree Density 50%–100%, Dashcam Filter ON/OFF), Backup Export, and `"Assets powered by Poly Haven (CC0)"` attribution.

---

## 8. Phase 4 (Sandbox 4) — Real Photorealistic Assets, Untouched BMW M3 E92 Optics, PBR Terrain, 3-Tier Living Forest & 4-Season Morph

### 8.1 Controlled One-Time Read-Only Asset Migration & Local Preview Gallery Gate
* **Authorized Phase 4 Migration From Retired `h/`:** Perform ONE explicit user-approved read-only copy of verified raw textures, 12 dramatic HDRIs, `.glb` nature models, 4 cafe props, and untouched `bmw_m3_e92.glb` from `/storage/emulated/0/Download/Hope/h/` into `hope-3-d-/assets/` (**strictly ZERO `.import` files copied, ZERO BMW M4 files, NEVER modifying anything inside `h/`**).
* **Mandatory Cleanup, Dequantization & Preview Gallery Gate:**
  * Filter out `7,200`-tri pebbles (`stone_01`, `rock_07`, `rock_09`) and `~21.8k`-tri `1.55 m` saplings (`fir_sapling`, `pine_sapling_small`) until decimated/LOD'd via headless Blender CLI in GitHub Codespaces.
  * Fix biome tagging bugs: re-tag `island_tree_02` OUT of `CONIFER` (twisted coastal broadleaf); move `quiver_tree_01`/`02` OUT of generic temperate `BROADLEAF` (arid anomalies only).
  * Keep **Float32 canopy dequantization protection** (`dequantizeToFloat32()`) so quantized `Int16` attributes never collapse tree canopies.
  * Audit EVERY imported asset inside the **Local Asset Preview Gallery** before wiring into `hope-3-d-`; enforce **Zero-Silent-Fallback** high-contrast red diagnostic halt on any missing `res://` asset path.
  * Keep `VehicleData.tres`, `BiomeData.tres`, and future user drop-in asset overrides (`.glb` cars/trees, `.hdr` skies, `.mp3`/`.ogg` audio) cleanly modular.

### 8.2 Untouched Hero Car (`bmw_m3_e92.glb`) & Forza Horizon 6 Automotive Optics
* **Sole Active Hero Vehicle:** **`bmw_m3_e92.glb`** (strictly read-only, untouched at **`37,866,508` bytes**; BMW M4 permanently deleted due to `384,129` GLB corruption errors) configured via `VehicleData.tres`.
* **Untouched GLB Hierarchy & Safe Rigging Rules:**
  * Mount `gltf.scene` inside ONE outer wrapper `carRoot -> carVisualGroup`; apply real-world scaling (`~4.6 m` length), `-Z` forward normalization, and grounding ONLY to that outer wrapper. NEVER call `.computeVertexNormals()`, `.center()`, `.mergeVertices()`, or mutate body/bumper/fender/trunk/spoiler/glass/interior transforms.
  * Check `mesh.matrixWorld.determinant() < 0` on mirrored halves to prevent inverted half-black normals; force `DoubleSide` on all tire/rim/wheel meshes (fixes hollow see-through wheel arches).
  * Ground tires strictly via actual wheel-mesh `Box3/AABB.min.y` (`+0.015 m` clearance) so bumpers never sink into asphalt.
  * **Wheel Pivots:** Nest front wheels as `steerPivot (yaw Y, ±32°) -> spinPivot (roll X, distance/wheelRadius) -> wheelMesh` anchored at exact local AABB center; keep brake calipers/discs stationary inside the hub.
  * **Real BMW Steering Wheel Rotation (`int_sw_*`):** Inspect cockpit nodes first; wrap separated BMW-logo steering wheel in `steeringColumnPivot` at exact world AABB center tilted **`~20.13°`** (`20°–25°`) toward driver so local Z runs down the steering shaft, rotating ONLY local Z (`-steerAngle * 3.5`, smoothly damped up to `±270°–360°`). If fused into dashboard, leave 100% untouched (NEVER replace with fake procedural wheel).
* **Forza-Grade Car Optical Stack:**
  * **3-Layer Automotive Paint BRDF:** (1) Angle-dependent base pigment flop across curved fenders, (2) high-frequency tiled randomized metallic micro-flake normal map (**pruned/faded past `12–15 m`** from camera), (3) top dielectric clearcoat (`IOR ~1.56`, smooth/orange-peel normal, steep Fresnel).
  * **Hybrid Off-Screen Reflections:** Sharp near-field reflections + time-sliced dynamic reflection cubemap (or Phase 2B Track A RT), **excluding car body & glass from noisy screen-space SSR**.
  * **Micro-Surface, Glass & Motion FX:** `1024×1024` velocity-streaking rain-beading masks/normals (**pruned/faded past `12–15 m`**) + **wiper-cleared windshield rain mask**; dual-surface forward glass (high Fresnel exterior over darkened low-roughness interior); **`>1,500`-nit HDR emissives**; **`2×` supersampled** badge/grille/vent/carbon textures; procedural **Radial Wheel Motion Blur** (`V = ω × r`, near-zero GPU cost); **glowing hot brake rotors** under heavy braking; subtle **exhaust heat-haze distortion**; suspension-modulated **custom Underbody Contact AO** pass/decal (mandatory on `mobile` since SSAO is Forward+-only).
  * **Lighting & Night Bugs:** Forward-pointing **IES `SpotLight3D` headlights** (authentic sharp automotive beam cutoffs & bright center hotspots, `warm-white 0xfff4e0`, anchored at exact front lens coords aimed `(±0.7 m, -0.5 m, -30 m)`, zero giant cones or rear glare boxes) + **tiny moths/insects fluttering inside headlight beams when stopped/parked at night**; crisp crimson LED taillights (`#ff1100`, `3.5` cruising -> `8.0` braking HDR emissive + subtle rear red bounce light `distance 6, intensity 1.8` on wet puddles); white reverse lights (`ext_reverse_emissive`) in `R`.

### 8.3 2K/4K ASTC PBR Terrain, Adaptive POM, RVT, Snow Ruts, 3-Tier Living Forest & 4-Season Morph
* **PBR Terrain & Road Surface Upgrades:**
  * World-space tiled (`u = worldX / 7..8`, `v = worldZ / 7..8`, `RepeatWrapping`, `normalScale = 1.4–1.5`, max `8×` anisotropy) 2K/4K ASTC PBR triplanar maps (`lichen_rock` / `aerial_rocks_02` / `Ground068` cliffs on slopes `> 34°–35°`, `Asphalt022` / `asphalt_02` / `asphalt_07` hero road, `forest_ground_04` / `grass_path_2` valleys).
  * **`512 px` Close-Up Micro-Detail Normal Layer (`0.8 m` tile, `< 1 MB` VRAM)** on cliffs and asphalt.
  * **Adaptive POM (Parallax Occlusion Mapping):** Recessed 3D asphalt cracks, tar seams, cobbles, and cliff strata using **`8–12` steps at `0–20 m`** fading smoothly to standard normal map past **`25 m`**.
  * **Runtime Virtual Texturing (RVT):** Writes terrain albedo/roughness/normals into an RVT so cliff bases, mossy boulders, tree roots, and gravel verges blend seamlessly into terrain with zero hard polygon seams.
  * **Real-Time 3D Snow & Mud Tire Deformation:** Orthographic depth camera beneath terrain following the car records wheel impressions into a scrolling render texture; terrain vertex shader physically depresses 3D ruts in snow, mud, or wet gravel and recalculates normals (disabled on low-tier Mali).
* **Assetto-Style 3-Tier Forest & Full 3-Layer Ground Cover (Zero Bare Ground, `< 30` Total Draw Calls):**
  * **Tier 1 (`0–180 m`; dense undergrowth ring `0–95 m`):** Full-detail `MultiMeshInstance3D` real 3D `.glb` trees (`8–22 m` tall, `8k–25k` tris, random Y-rotation, `0.75×–1.55×` scale, subtle natural tint variance, starting `6.5–14 m` off asphalt, strictly excluding `roadHalfWidth + 6.0 m`), dense 3D grass/ferns/shrubs/wildflowers/moss/stumps/logs filling every gap between trunks and hugging verges, mossy boulders & cliff outcrops (strictly outside `+4.0 m`, rejecting slopes `> 42°–45°`).
  * **Tier 2 (`180–550 m`):** Pooled instanced 3D tree clusters & **Normal-Mapped Octahedral Impostors (`180–220 m+` switch — NEVER closer than `180 m` on Snapdragon 8 Elite)** densely blanketing hillsides and deep valleys (`localTreeDensity` exported for audio).
  * **Tier 3 (`550–4,000 m`):** Distant alpine forest ridge silhouettes fading smoothly into valley mist (NEVER 2D cards within `0–500 m`).
  * **Exact World Ground-Seating Formula (Zero Floating Trunks/Rocks):** Trees `y = terrainHeight(x, z) - (minY * scale) - 0.18`; undergrowth `-0.12`; boulders/rocks `-0.30` to `-0.35`.
  * **Next-Gen Vegetation Shaders & Advanced R&D Vault:**
    * **GPU Compute Bezier Grass (Ghost of Tsushima):** `1M+` actual geometric grass blades scattered via compute with clumping + frustum/occlusion culling (zero crossed-quad alpha overdraw), shaped as cubic Bezier curves (`15` verts near -> `7` verts mid), outward-tilted normals, distance normal blending (kills aliasing sparkle), base-to-tip translucency.
    * **Alpha-to-Coverage (`ALPHA_ANTIALIASING_ALPHA_TO_COVERAGE`) + Godot 4.8 Mipmap Alpha-Test Coverage Preservation** (`alpha_scissor_threshold = 0.35–0.45`, `DoubleSide`, `depth_draw_opaque`) — smooth, crisp pine needles with `MSAA 2x` and zero mipmap thinning.
    * **Spherical Canopy Normals** (soft volumetric sunlight wrapping across conifer/broadleaf crowns) + **View-Dependent Backlit Foliage SSS** + **Screen-Door Dithered Cross-Fade LODs**.
    * **Hierarchical Pivot-Baked Unified Wind Field:** Vertex-encoded trunk/branch/leaf-cluster pivots driven by one shared 2D Perlin/curl `global_wind_vec` syncing trunk bend, branch whip, rapid leaf flutter, grass waves, airborne leaves, clouds, valley mist, tire spray, and rain slant.
    * *Advanced Geometry R&D Vault Preserved:* **Concurrent Binary Trees (CBT)** GPU dynamic terrain tessellation, **Virtualized Geometry / Meshlet Cluster Hierarchies (`64–128` tri clusters)**, and **GPU-Driven Hi-Z Occlusion Culling / Indirect Draw Lists**.
* **Unified Continuous 4-Season Transformation (`season_phase 0.0 -> 4.0`, Zero Mesh Rebuilds, Zero White Flash):**
  * Fires immediately on manual `SEASON` lock AND evolves smoothly every `2.0 km` in `DYNAMIC` mode across terrain, cliffs, road surface, foliage shaders, grip, sky/fog temperature, and particles.
  * **Strict Snow Clamp:** Clamp terrain snow blend weight strictly to **`0.0`** whenever `season != WINTER` (eliminates summer white-patch glitches).
  * **Spring (`0.0`):** `grass_path_2` + `forest_ground_04`, `lichen_rock` cliffs, dark tarmac; blooming `jacaranda_tree`/sakura, bright green broadleafs, lush `fern_02`, wildflower carpets (`flower_gazania`); drifting pink/white petals.
  * **Summer (`1.0`):** `forest_ground_04` + `forrest_ground_01` emerald floor, dry warm gravel verges, cracked asphalt; towering deep-green conifers (`fir_tree_01`, `pine_tree_01`), dense `shrub_03`/`shrub_04`, tall `grass_medium_02`; warm sunbeams & dust.
  * **Autumn (`2.0`):** `forest_leaves_02` + `brown_mud_leaves_01` fallen leaf carpet, damp dark rock, leaf-strewn edges; fiery crimson/amber/golden broadleaf leaf shift (preserving original GLB brown bark), dark pines + fallen logs/stumps; swirling orange leaves & thick valley mist.
  * **Winter (`3.0`):** `Snow015`/`Snow014` photogrammetry snow ground, frosted cliffs, `asphalt_snow` slushy road (grip `0.48–0.50`); snow accumulation on conifer upward normals (`normal.y > 0.45`), frost-dusted boulders, bare frosted `dead_quiver_branch_02`, summer flowers hidden; falling snow & tire snow spray.

---

## 9. Phase 5 (Sandbox 5) — 6-Axis Infinite Biome Matrix, Roadside Set Pieces, Global Flora Registry, Built 3D Cafes & Discovery Journal

### 9.1 Full 6-Axis Continuous Infinite Biome Matrix (`2.5–6.0 km` Smooth Persistence)
Samples 6 independent out-of-phase low-frequency noise waves along spline arc-length `s` (noise frequencies lowered 10× from early prototypes so each topography and road surface persists smoothly for **`2.5–6.0 km`** — zero biome whiplash):
1. **Topography:** Coastal Ledge <-> Highland Valley <-> Tight Forested Gorge <-> Asymmetric Pacific Mountain Cliff Pass (uphill mossy rock-cut cliff / deep misty valley drop) <-> High Alpine Switchbacks.
2. **Climate & Moisture:** Arid Canyon Rock <-> Temperate Highland Grass <-> Damp Mossy Pacific Rainforest <-> Freezing Alpine Snowline.
3. **4-Season Engine:** `DYNAMIC` continuous evolution or manual lock (`SPRING` / `SUMMER` / `AUTUMN` / `WINTER`).
4. **Road Surface & Wear:** Dark Highway (`asphalt_07`) <-> Cracked Mountain Tarmac (`Asphalt022`/`asphalt_02`) <-> Narrow Mossy Country Lane <-> Packed Gravel/Dirt Rally (`Gravel022`/`gravel_stones`) <-> Snowy/Slushy Winter Pass (`asphalt_snow`).
5. **World-Locked Contextual Barriers & Roadside Set Pieces:** Independent Left/Right `OPEN_SHOULDER`, `SILVER_METAL`, `DRY_STONE`, `WOOD_RAIL` + set pieces every `~1–2 km`:
   * Animated mossy uphill cliffside **waterfalls/streams** (scrolling water/foam shader + mist splash; exports `nearestWaterfallDist`).
   * Stone/timber **ravine viaduct bridges**.
   * Short **rock-cut cliff tunnels/overhangs** (exports `inTunnel` `0..1` for acoustic reverb).
   * Weathered curve chevron signs & night-reflective cat's-eye road studs.
   * Gentle ambient wildlife (gliding valley birds, deer near forest edges constrained clear of asphalt).
6. **Shared `WindEngine`:** Exports live `windVector`, `windSpeed (km/h)`, and `gustWave (0..1)` intensifying in Rain/Storm and on exposed cliff drop-offs.

### 9.2 Global Iconic Seasonal Flora Registry & Storage-Smart Variety Multiplier
Combine **12–15 real 3D tree silhouettes** (with separated bark + leaf materials swapping photographed 2K leaf/blossom textures across seasons) + **6–8 dedicated rare hero GLBs** (6 `PENDING_MANUAL_PACK` exotic hero slots explicitly tracked) + **8–10 bush/flower clusters** = **40+ distinct global looks** without bloating phone storage:
* **Spring:** Japan Yoshino Cherry Blossom (Sakura), India/SA Jacaranda & Gulmohar, Northern Europe Silver Birch, Pacific NW Young Douglas Fir | Bushes/Flowers: Wisteria, Himalayan Rhododendron, Dutch Tulips & wild daisies, bracken ferns | *Rare Hero:* **Sakura & Wisteria Waterfall Hollow**.
* **Summer:** USA California Giant Sequoia & Ponderosa Pine, Italy/Greece Tuscan Cypress & Olive, India Banyan & Teak, Coastal Coconut Palm & Sea Grape | Bushes/Flowers: Provence Lavender, Mediterranean Bougainvillea, Sunflowers, blackberry brambles, tall meadow grass | *Rare Hero:* **Ancient Giant Redwood Cathedral / Cliffside Lavender & Cypress Overlook**.
* **Autumn:** Japan Momiji Crimson Maple, Korea/China Golden Ginkgo, Canada Sugar Maple, Alps/Siberia Golden Larch & Quaking Aspen | Bushes/Flowers: Scottish Purple Heather, crimson Sumac, Pampas Grass, mossy logs with wild mushrooms | *Rare Hero:* **Golden Ginkgo & Crimson Maple Sanctuary**.
* **Winter:** Norway/Canada Snow-Laden Norway Spruce, Siberia Frosted Silver Fir, Nordics Rime-Frosted White Birch, Himalayas Deodar Cedar | Bushes/Flowers: Winter Holly (bright red berries), frosted blue Juniper, Snowdrops, icicle rock ledges | *Rare Hero:* **Frozen Alpine Cedar & Starlight Ridge**.
* **Rare Climate Anomalies (Any Season):** Madagascar Giant Baobab, Yemen (Socotra) Dragon's Blood Tree, Hawaii/Philippines Rainbow Eucalyptus, USA Desert Joshua Tree | Bushes/Flowers: Agave, prickly pear, canyon sagebrush, Bird of Paradise, monstera | *Rare Hero:* **Lone Ancient Baobab Sunset Crest / Rainbow Eucalyptus Rainforest Gorge**.

### 9.3 Three Built 3D Mountain Cafes, Scenic Stops & Persistent Discovery Journal
* **Secluded Turnout Placement (`2.5–5.5 km`, default `3.5 km`):** Deterministically carve a flat gravel-and-stone **Roadside Pull-Off Parking Bay (`12 m wide × 28 m long`, `15–30 m` off main road)** ONLY at dramatic panoramic valley overlook bends (never facing a blank dirt wall).
* **3 Architectural 3D Stop Types** (built from real PBR `weathered_planks`, `stone_wall_04`, `lichen_rock` + verified Poly Haven props `wooden_picnic_table`, `standing_chalkboard_01`, `wooden_lantern_01`, `wooden_table_02`):
  * **Type A — Mountain Roadside Cafe ("Alpine Timber Cafe"):** Real 3D timber-and-stone cabin pavilion, pitched dark wood roof, stone chimney, warm emissive glowing interior glass windows + warm point light at sunset/dusk/storm, covered porch with wood railing, cantilevered valley viewing deck, 2–3 `wooden_picnic_table`s + `wooden_table_02`, `standing_chalkboard_01` menu sign, glowing `wooden_lantern_01`s + overhead warm cafe string-light bulbs, framed by a cliff waterfall and lush perimeter trees/wildflowers/ferns/mossy boulders (leaving valley sightline open).
  * **Type B — Panoramic Timber Overlook Deck:** Cantilevered weathered-wood viewing platform over deep misty valley, safety railings, `wooden_picnic_table`, stone trailhead wall, glowing lanterns, hero trees + wildflower garden.
  * **Type C — Hidden Rare Flora & Waterfall Sanctuary:** Stone-edged turnout beside animated mossy cliff waterfall, wooden footbridge/bench, glowing lantern post, thick curated seasonal hero grove + ferns/shrubs/wildflowers.
* **Subtle Organic Clues (Zero Arcade Arrows):** Within `250 m`, trigger wind-blown petals/golden leaves/fireflies/mist across the road + richer birdsong/water audio + weathered wooden advance sign `150 m` ahead (`☕ MOUNTAIN CAFE 150M` / `⛰ SCENIC OVERLOOK 150M`).
* **"Park & Enjoy View" Mode:** Triggers strictly inside parking bay (`dist < 28–35 m` & `speed < 15–18 km/h`), displaying frosted-glass toast `✦ RARE FLORA DISCOVERED: <Name> (<Country> · <Season>)` + `[ PARK & ENJOY VIEW ]`. Entering idles/silences the BMW engine so nature sounds take over 100%, hides driving HUD, frames a cinematic vantage capturing 3D Cafe/Deck + parked BMW M3 + open valley + clouds, enables 360° orbit + gentle drift, shows trip distance/time stats, provides a live **Time / Season / Weather Scrubber**, and adds `.png` screenshot capture.
* **Persistent Botanical Field Guide (`JOURNAL` saved in `user://`):** Tracks **`X / 16 Found`** discovered vs. undiscovered landmarks with country, season, botanical note, and a **`DRIVE HERE`** button warping straight to that seed & distance. **Milestone Unlocks at 3, 6, 10, and 14 discoveries:** Region Vibe Biases (Japan Autumn, Scottish Highlands, Indian Monsoon Ghats, Pacific Northwest Storm, Nordic Winter, Mediterranean Coast), Photo Mode Cinematic Film LUTs, and rare sky spectacles (Golden Sunbeam Mist, Starlight Aurora).

---

## 10. Phase 6 (Sandbox 6) — Forza-Grade Binaural HRTF, Pitch-Synchronous Granular BMW M3 & Wind-Coupled Audio Engine

* **Spatial Audio Backbone:** **FMOD Studio** (free indie tier `< $200K` revenue) via Godot FMOD GDExtension — official stable Android ARM64 binaries, built-in **Binaural HRTF** surround spatializer (shapes frequencies per ear for above/behind/passing immersion on headphones/earbuds), canyon/tunnel reverb buses, and granular RPM playback. *(Valve's `stechyo/godot-steam-audio` was archived Oct 2026 in alpha with crash warnings — strictly sandbox-only if ever tested; FMOD is locked primary.)*
* **Master Bus & Mixer:** Master DynamicsCompressor/limiter preventing clipping, wired to HUD `AUDIO` mute button + **3 independent volume buses/sliders**: **Engine / Tires**, **Living Environment**, and **Music** (with optional gentle music auto-ducking during heavy thunder or high RPM).
* **Pitch-Synchronous Granular BMW M3 E92 Engine Synthesis (Zero Buzzing / Zero Chipmunking):**
  * Slices real BMW M3 **S65 V8** (plus S54/S58 reference) dyno sweep recordings (idle to redline: Idle, 2000, 3500, 5500, 7500 RPM) into **`10–50 ms` firing-cycle grains** scrubbed and crossfaded cleanly by live RPM (with a 4-layer asymmetric waveshaped S65 V8 firing-order DSP fallback strictly labeled `NEEDS_MANUAL_AUDIO` while stems are absent).
  * **Multi-Stem Load Blending:** Separate **ACC (On-Throttle / heavy load)** and **DCC (Off-Throttle / coast & overrun)** granular streams.
  * **Split 3D Car Emitters:** Induction/intake roar anchored at front hood; exhaust note + deceleration overrun crackle/burble/backfires at rear tailpipes; subtle transmission gear whine; realistic 6-speed gear-shift RPM drops & brief torque/audio cuts; smooth idle/silence during *Park & Enjoy View*.
* **Real-Time Acoustic Raycasting & Doppler:**
  * Allocation-free left, right, and upward audio raycasts every frame: nearby sheer rock cliff walls route exhaust into slap-back canyon delay; rock-cut cliff tunnels/overhangs (`inTunnel > 0`) trigger deep resonant tunnel reverb; cockpit/dashcam view engages interior cabin low-pass + chassis vibration resonance filter.
  * Active Doppler shift on passing trees, cliffs, barriers, and optional Phase 7 traffic.
* **Living Wind-Coupled Weather, Canopy & Surface Soundscape:**
  * **5+ Continuous Wind States:** Morphs seamlessly across slow breeze -> normal wind -> stormy gusts -> rainy wind -> stormy+rainy howling gale driven by `WindEngine` (bandpass noise, equal-power gust scatterers, speed-linked side-mirror aerodynamic whistle).
  * **Shivering Trees & Clapping Leaves:** 3D spatialized canopy cluster emitters (**max `12` on Snapdragon 8 Elite**, **`4` on mid-range/Mali**) using granular leaf synthesis driven by `localTreeDensity × WindEngine.gustWave` (soft dry rustle -> violent pine-needle hiss, rapid wet leaf clapping, low wood creaking; stopping near dense pines fills the air with shivering leaves, bare alpine rock fades it out).
  * **3-Layer Multi-Surface Rain Ecosystem:** (1) Crisp high-frequency rain pattering on car metal roof & windshield (interior-filtered in cockpit), (2) dense mid-range rain on asphalt & splashing puddles, (3) wide distance-filtered forest canopy downpour.
  * **Speed-of-Sound Delayed Multi-Stage Thunder:** Trigger delayed strictly by **`t = d / 343 s`** from visual lightning strike distance `d`. Strikes `< 400 m` fire violent unfiltered electromagnetic crack + shockwave boom (+ Android haptic pulse); distant strikes (`1–5 km`) pass through aggressive low-pass filter + valley reverb tails.
  * **Waterfalls, Biome Ambience & Surface Tires:** Spatial rushing water scaled by `nearestWaterfallDist`; Spring/Summer morning birdsong; warm Summer night crickets; speed-scaled surface tire layers (dry rubber hum, wet water-spray hiss/splash, off-road gravel/grass scrub + loose gravel fender pings, winter snow hiss, progressive lateral drift squeal, metallic steel guardrail scrape, dull mechanical barrier impact thud).
* **Persistent Custom Phone Music Player (`MUSIC` Drawer):** Auto-loads local phone `.mp3/.ogg/.m4a` tracks persisted across sessions in `user://` + Play/Pause, Next, Previous, Shuffle, Remove, track title HUD toast, built-in soothing **Alpine Ambient Synth Pad** fallback if empty.

---

## 11. Phase 7 — Vertical Slice Merge, 15-Minute Thermal Burn, High-Stakes Mode, AFME 2.0 / Mali Scalability & APK Export

* **Vertical Slice Integration:** Promote all verified Phase 1–6 sandboxes cleanly into `scenes/main/main.tscn`, preserving modular `<= 300`-line boundaries and data-driven `.tres` configs (`VehicleData.tres`, `BiomeData.tres`).
* **15-Minute Continuous Snapdragon 8 Elite Thermal Burn Test:** Drive continuously for 15 minutes across day/sunset/storm/night cycles verifying sustained **`<= 14.5 ms` GPU time**, zero thermal throttle collapse, zero memory leaks, and zero Vulkan errors.
* **AFME 2.0 (120 Hz Hardware Frame-Gen) & Mid-Range / Mali Scalability Pass:**
  * Expose optional **Adreno Frame Motion Engine 2.0 (AFME 2.0)** toggle for ultra-fluid 120 Hz presentation on top of a rock-solid base 60 FPS (`<= 14.5 ms`).
  * Tune and lock Mid-Range / Mali scalability dials: internal scale `67% -> 50%`, impostor switch pulled in (`180 m -> 95 m` / `35 m` low tier), reflection cubemap `1 face/frame`, GI cascades every 2nd frame, halved Bezier grass density, fewer POM steps, snow/mud depth cam OFF, max 3D canopy audio emitters `12 -> 4`, lower cloud raymarch steps, toggleable `MSAA 2x / FXAA`.
* **Optional Toggleable High-Stakes Mode (Solo Chill Remains Core Default):**
  * **Oncoming AI Traffic** navigating narrow 1-lane / 2-lane mountain passes (with headlights & Doppler audio).
  * **Sudden Mountain Wildlife / Deer Crossings** with genuine momentum/collision consequences (no rewind safety net).
  * **Scenic Pull-Out Roadside Gas & Cafe Stops** (optional refuel / NOS boost / discovery checkpoints).
  * **Optional Brief Slow-Motion Focus Ability** (GTA V Franklin-style) for threading ultra-tight high-speed gaps.
* **Native Release Android ARM64 APK Export:** Export signed APK directly on-device via Godot's free **GABE** app or zero-PC cloud **GitHub Actions** Gradle workflow (`./gradlew generateGodotTemplates` / release ARM64 APK).

---

## 12. Complete Measured 60-Item Asset Inventory, Storage Budget, Polycount/Tag Audit, CC0 Pipelines & Open-Source Research Vault

### 12.1 Storage & Asset Footprint Budget (Android Internal Storage)
* **Recommended Free Phone Storage Before Full Asset Import:** `5–10 GB` free during temp ZIP extraction/import; delete raw `.zip` archives immediately after extraction for a clean **`~1.8–2.5 GB`** final project footprint:
  * 2K PBR terrain / cliff / ground / barrier (`~20` sets @ `30–33 MB`) = `500–700 MB`
  * 4K road PBR (`4–5` sets @ `105–124 MB`) = `400–550 MB`
  * 4K Pure Sky HDRIs (`12–15` files) = `300–450 MB`
  * 3D photogrammetry nature `.glb` models = `400–700 MB`
  * BMW M3 E92 (`37.8 MB`) + audio stems (`80–150 MB`) = `120–190 MB`

### 12.2 Complete Measured Inventory Table (First 60 of 82 Downloaded Assets — `resolved_assets.json` Audit)
* **4K PureSky HDRIs (`#1–11`):**
  | # | Asset ID | Bucket | Measured Size | Status / Audit Flag |
  | :- | :--- | :--- | :--- | :--- |
  | 1 | `syferfontein_1d_clear_puresky` | `dawn_mist` | `18.0 MB` | **BANNED** (flat clear sky) |
  | 2 | `kloofendal_misty_morning_puresky` | `dawn_mist` | `12.1 MB` | Approved |
  | 3 | `qwantani_dawn_puresky` | `dawn_mist` | `16.2 MB` | Approved |
  | 4 | `kloofendal_43d_clear_puresky` | `day_clear` | `17.6 MB` | **BANNED** (flat clear sky) |
  | 5 | `qwantani_afternoon_puresky` | `day_clear` | `16.8 MB` | Approved |
  | 6 | `qwantani_sunset_puresky` | `sunset_gold` | `16.1 MB` | Approved |
  | 7 | `belfast_sunset_puresky` | `sunset_gold` | `16.6 MB` | Approved |
  | 8 | `overcast_soil_puresky` | `storm_overcast` | `16.2 MB` | Approved |
  | 9 | `kloofendal_overcast_puresky` | `storm_overcast` | `16.2 MB` | Approved |
  | 10 | `qwantani_night_puresky` | `twilight_night` | `20.2 MB` | Approved |
  | 11 | `qwantani_dusk_2_puresky` | `twilight_night` | `17.1 MB` | Approved |
* **Poly Haven 2K/4K PBR Textures (`#12–28`):**
  * `12. asphalt_02` (`road_asphalt`) | `13. gravel_floor_04` (`road_gravel_fine`) | `14. dry_river_pebbles` (`road_pebbles`) | `15. forest_ground_04` (`ground_spring_summer`) | `16. forest_ground_01` (`ground_pine_floor`) | `17. grass_path_2` (`ground_grass`) | `18. asphalt_07` (`road_asphalt_worn`) | `19. brown_mud_leaves_01` (`ground_autumn_mud`) | `20. lichen_rock` (`cliff_wet_rock`) | `21. forest_leaves_02` (`ground_autumn`) | `22. aerial_rocks_02` (`cliff_rock_alt`) | `23. stone_wall` (`barrier_stone_wall_alt`) | `24. weathered_planks` (`barrier_timber`) | `25. brown_planks_09` (`barrier_timber_alt`) | `26. stone_wall_04` (`barrier_stone_wall`) | `27. asphalt_snow` (`road_asphalt_snow`) | `28. gravel_stones` (`road_gravel`).
  * *Additional Verified Poly Haven CC0 IDs:* `mossy_rock`, `rock_boulder_dry`, `leaves_forest_ground`, `forest_leaves_03`, `rusty_metal`, `metal_plate_02`.
* **AmbientCG 2K/4K PBR Textures (`#29–39`):**
  * `29. Asphalt022` (`road_asphalt_acg`) | `30. Gravel022` (`road_gravel_acg`) | `31. Rock064` (`ground_moss_acg`) | `32. Ground068` (`cliff_moss_rock_acg`) | `33. Snow015` (`ground_winter_snow_acg`) | `34. Snow014` (`ground_winter_snow_acg`) | `35. Ground037` (`ground_moss_acg`) | `36. Grass005` (`ground_meadow_grass_acg`) | `37. Grass004` (`ground_meadow_grass_acg`) | `38. Metal063` (`barrier_steel_acg`) | `39. CorrugatedSteel009` (`barrier_steel_acg`).
* **3D Trees & Saplings (`#40–49` — Exact Triangle Counts & Audit Flags):**
  | # | Tag | Asset ID | Measured Tris | Raw Height -> Scaled | Audit Action |
  | :- | :--- | :--- | :--- | :--- | :--- |
  | 40 | `SAPLING` | `fir_sapling_medium` | `19,783` | `8.693 m -> 8.5 m` | OK (medium conifer) |
  | 41 | `SAPLING` | `fir_sapling` | `21,921` | `1.301 m -> 1.55 m` | **POLYCOUNT TRAP:** Decimate/LOD before scattering |
  | 42 | `SAPLING` | `pine_sapling_small` | `21,716` | `1.299 m -> 1.55 m` | **POLYCOUNT TRAP:** Decimate/LOD before scattering |
  | 43 | `BROADLEAF` | `tree_small_02` | `22,494` | `4.543 m -> 3.407 m` | OK (apply seasonal tint shader) |
  | 44 | `BROADLEAF` | `jacaranda_tree` | `24,641` | `19.065 m -> 14.299 m` | OK (Spring hero broadleaf) |
  | 45 | `BROADLEAF` | `island_tree_01` | `22,391` | `2.611 m -> 3.737 m` | Coastal/warm broadleaf |
  | 46 | `CONIFER` | `island_tree_02` | `22,003` | `3.4 m -> 4.2 m` | **TAG BUG:** Twisted coastal broadleaf — re-tag OUT of `CONIFER` |
  | 47 | `BROADLEAF` | `island_tree_03` | `22,163` | `2.611 m -> 3.2 m` | Coastal/warm broadleaf |
  | 48 | `BROADLEAF` | `quiver_tree_01` | `22,493` | `2.715 m -> 3.2 m` | **TAG BUG:** Bare desert succulent — move OUT of temperate `BROADLEAF` |
  | 49 | `BROADLEAF` | `quiver_tree_02` | `22,487` | `1.468 m -> 2.202 m` | **TAG BUG:** Desert succulent — move OUT of temperate `BROADLEAF` |
* **3D Rocks, Cliffs & Pebbles (`#50–60` — Exact Triangle Counts & Audit Flags):**
  | # | Tag | Asset ID | Measured Tris | Raw Height -> Scaled | Audit Action |
  | :- | :--- | :--- | :--- | :--- | :--- |
  | 50 | `BOULDER` | `rock_moss_set_01` | `7,194` | `1.763 m -> 1.45 m` | Hero roadside boulder (LOD) |
  | 51 | `BOULDER` | `rock_moss_set_02` | `7,188` | `1.365 m -> 1.45 m` | Hero roadside boulder (LOD) |
  | 52 | `CLIFF` | `rock_face_01` | `7,200` | `3.563 m -> 3.6 m` | Uphill cliff outcrop |
  | 53 | `CLIFF` | `rock_face_02` | `7,197` | `2.471 m -> 3.6 m` | Uphill cliff outcrop |
  | 54 | `BOULDER` | `boulder_01` | `7,040` | `1.003 m -> 1.45 m` | Roadside boulder (LOD) |
  | 55 | `PEBBLE` | `stone_01` | `7,200` | `0.072 m -> 0.108 m` | **SEVERE POLYCOUNT TRAP:** NEVER scatter raw |
  | 56 | `PEBBLE` | `rock_07` | `7,200` | `0.144 m -> 0.216 m` | **SEVERE POLYCOUNT TRAP:** NEVER scatter raw |
  | 57 | `PEBBLE` | `rock_09` | `7,200` | `0.033 m -> 0.05 m` | **SEVERE POLYCOUNT TRAP:** NEVER scatter raw |
  | 58 | `BOULDER` | `namaqualand_boulders_01` | `7,192` | `0.251 m -> 0.377 m` | Decimate/LOD before scattering |
  | 59 | `CLIFF` | `namaqualand_cliff_01` | `7,197` | `4.959 m` | Cliff outcrop |
  | 60 | `CLIFF` | `namaqualand_cliff_02` | `7,200` | `7.166 m` | Cliff outcrop |
* **Pending Phase 4 Audit Checklist (`#61–82` & Dedicated Folders):** Confirm tall conifers (`fir_tree_01`, `pine_tree_01`, `pine_sapling_medium`), dense forest understory (`fern_02`, `shrub_03`, `shrub_04`, `grass_medium_02`, `flower_gazania`, fallen logs/stumps), rare hero flora (`6` `PENDING_MANUAL_PACK` exotic hero slots), 4 cafe props (`wooden_picnic_table`, `standing_chalkboard_01`, `wooden_lantern_01`, `wooden_table_02`), arid/coastal ground PBRs, untouched `bmw_m3_e92.glb` (`37,866,508` B), and BMW dyno/nature audio stems.

### 12.3 CC0 APIs, Zero-PC Cloud Tooling & Curated Open-Source Technical Vault
* **Zero-Key CC0 Asset APIs:**
  * **Poly Haven Public API:** `https://api.polyhaven.com/assets?t=textures|hdris|models` & `https://api.polyhaven.com/files/<asset_id>` (custom header `User-Agent: Hope3DDev/1.0`; Settings footer credit: `"Assets powered by Poly Haven (CC0)"`).
  * **AmbientCG API:** `https://ambientcg.com/api/v2/full_json`.
  * **Additional Free Sources:** Fab (Quixel free tier), Sketchfab (manual download for showroom cars), `mintdotgg/free-3d-models`, Freesound (CC0), Sonniss GDC Free Audio Bundles (BMW S54/S65/S58 dyno sweeps, rain-on-metal, wet tire spray, dry leaf gusts, clean thunder cracks).
* **Phone-Only Cloud Tooling (Zero PC Required):**
  * **GitHub Codespaces (`60` free core-hours/month):** Headless Blender CLI scripts (auto-generate 3 clean LOD tiers + baked normal maps + normal-mapped octahedral impostors), `astcenc` (4K/2K PNG -> ASTC `6×6`), FFmpeg/SoX (trim/align/normalize BMW dyno sweeps and weather foley stems).
  * **GitHub Actions (Free Linux Runners):** Compiles custom C++ GDExtensions (`scons platform=android target=template_release arch=arm64`), emergency patched Godot 4.8 Android export templates (`./gradlew generateGodotTemplates` with `forward_plus_adreno_memory.patch`), and signed release Android APKs.
* **Curated Open-Source Technical & Math Vault:**
  * **Rendering & GI:** SIGGRAPH Advances in Real-Time Rendering (`advances.realtimerendering.com`: Doom Eternal, id Tech 8, Ghost of Tsushima, Assassin's Creed Shadows); Qualcomm SGSR 2.0 (official GLSL); Radiance Cascades; Juan Linietsky (`reduz`) GPU-Driven Renderer Gist (`gist.github.com/reduz`); Godot Asset Library #5657 (`RayTracingCompositorEffect` + edge-stopping A-Trous denoiser); Arboria Engine (Virtualized Geometry / Meshlets for Godot 4); `TheAenema/Godot-Six-Way-Volumetric-Shader` & `vladyna/godot-volume-fog`; Concurrent Binary Trees (CBT) SIGGRAPH 2025.
  * **Physics & Vegetation:** Pacejka Magic Formula open-source tire equations; GeVP (Godot Engine Vehicle Physics) & VitaVehicle (GitHub); Sucker Punch GDC Talk (*Procedural Grass in Ghost of Tsushima*); Inigo Quilez analytical derivative-warped noise erosion math.
  * **Audio:** FMOD Studio Godot ARM64 GDExtension; Bungee Engine Audio (Godot Asset Library #5443); Jonas-Hack `Granular-Synthesis-for-Engine-Audio`; AngeTheGreat `engine-sim`.

---

## 13. Phase RT-R&D — Mobile Hybrid Path Tracing (Optional Hardware RT Tier)

*(Dedicated parallel, non-blocking R&D track inspired by Payback 3's mobile path-tracing toggle. Runs alongside the unified 8-phase roadmap and does **NOT** delay or rewrite Phase 1.)*

### 13.1 Two-Tier Architecture Lock (Standard Godot 4.8 — No Full Engine Fork)
* **Hard Engine Compatibility Rule:** Do **NOT** fork or recompile the entire Godot 4.8 engine unless strictly proven impossible otherwise. Live playtesting MUST remain 100% compatible with the standard **Godot 4.8 Android editor**.
* **Tier 1 (Primary — Pure Godot 4.8 + Vulkan Compute):**
  * Use Godot 4.8's native Vulkan `RenderingDevice` ray-tracing / ray-query APIs paired with a drop-in **`CompositorEffect`** and **GLSL compute shaders**.
  * Runs directly inside standard Godot 4.8 Android without custom engine binaries.
* **Tier 2 (Native Acceleration — Lightweight Cloud-Compiled GDExtension):**
  * Use the Linux cloud workspace to cross-compile a lightweight C++ **GDExtension** targeting Android **`arm64-v8a`** (`.so` shipped cleanly inside `addons/`) **ONLY** where GDScript cannot handle per-frame BLAS/TLAS updates, BVH culling, or temporal denoising within budget.

### 13.2 Mobile Budget, RT Bubble & Payback 3–Style Guardrails
* **Baseline First:** The existing Mobile Vulkan rasterization + shader stack remains the **default baseline** targeting the **`14.5 ms` GPU budget** (`60 FPS`, `2.2 ms` thermal margin) on Snapdragon 8 Elite / Adreno 830.
* **Toggleable Graphics Preset:** Expose hardware RT / path tracing strictly as an optional user-selectable preset (**`"Hybrid RT"`** / **`"Path Traced Reflections & 1-Bounce GI"`**) with **Dynamic Resolution Scaling (DRS)** support (paired with SGSR 2.0 once active in Phase 2).
* **Mandatory "RT Bubble" Acceleration Structure:** Restrict the TLAS strictly to **geometry and light sources within a tight radius around the camera/car** (nearest active road slice, hero car, nearby barriers/cliff faces/hero trees) rather than indexing the entire infinite mountain highway. Prevents BLAS/TLAS rebuild spikes and keeps Adreno memory footprint bounded.
* **Strict Runtime Vulkan Capability Check & Clean Fallback:**
  * Query Vulkan ray-query / RT extension support (`VK_KHR_ray_query` / acceleration structure support) at runtime before initializing the RT `CompositorEffect` or GDExtension path.
  * If unsupported on the device, or if FPS/thermals drop below safe thresholds, **fall back cleanly to the standard Mobile raster shaders with zero crashes**.
* **No Stubs / Live Hardware Gate:** Every RT shader, probe, and `.so` milestone must ship real working code (zero placeholder stubs or fake checkboxes) and be verified on real Android hardware via **screenshot + `PerfHUD` ms timing + debugger log feedback**.

### 13.3 Step-by-Step `Phase RT-R&D` Milestones (Non-Blocking)
* **Step RT-0 — Toolchain & Device Probe:**
  * Verify whether the cloud Linux workspace has **Android NDK**, **`scons` / `CMake`**, **`clang`**, and **`godot-cpp`** ready for Android `arm64-v8a` cross-compilation (installing any missing packages cleanly when RT-0 executes).
  * Build a minimal standalone Godot 4.8 diagnostic scene (`scenes/sandboxes/sandbox_rt_probe.tscn`) to query and log the exact Vulkan ray-tracing / ray-query capabilities exposed by Snapdragon 8 Elite / Adreno 830 inside the standard Godot 4.8 Android editor.
  * **Pass Gate:** Clear capability report from real device screenshot + debugger log confirming Tier 1 availability and whether Tier 2 GDExtension is needed.
* **Step RT-1 — Static RT Bubble Proof:**
  * Minimal `CompositorEffect` + GLSL compute shader proving **1-bounce reflections and/or hard/soft RT shadows** on a single static test road chunk inside an isolated RT Bubble, reporting live RT pass **`ms` timing in `PerfHUD`**.
  * **Pass Gate:** Verified live on Android hardware via screenshot + `PerfHUD` GPU ms + clean debugger log (`0` red errors).
* **Step RT-2 — Dynamic Road Integration & Temporal Denoiser:**
  * Hook the RT Bubble TLAS updater into the **floating-origin (`500 m` XZ)** chunk streamer (recycling expired chunks cleanly, compiling a lightweight `arm64-v8a` GDExtension `.so` only if profiling proves GDScript is the bottleneck).
  * Add **temporal reprojection / edge-stopping denoising**, wire the in-game **`"Hybrid RT"` / `"Path Traced Reflections & 1-Bounce GI"`** toggle + **DRS**, and enforce automatic fallback on thermal/FPS drops.
  * **Pass Gate:** Stable live on-device driving run with screenshot + `PerfHUD` ms + thermal check + debugger log verification.

