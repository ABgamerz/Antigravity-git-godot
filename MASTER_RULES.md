# HOPE 3D — MASTER GOVERNANCE, HYGIENE & ANTI-REGRESSION RULES (`MASTER_RULES.md` v3.0)

**Active Project Root:** `/storage/emulated/0/Download/Hope/hope-3-d-/`  
**Enforcement Scope:** Mandatory for ALL Gemini architecture/code drops and ALL Antigravity file operations, audits, and Git checkpoints across the unified **8-Phase Master Plan (`Phase 0 -> Phase 7`)**. Violating any rule below is a hard build failure.

---

## Table of Contents
1. [Project Paths, Protected Zones & Backup Policy](#1-project-paths-protected-zones--backup-policy)
2. [Role Split, Anti-Drift & Antigravity Handoff Discipline](#2-role-split-anti-drift--antigravity-handoff-discipline)
3. [Isolated Sandbox Law & Modularity Caps](#3-isolated-sandbox-law--modularity-caps)
4. [Locked Godot 4.8 Engine, Mobile TBDR Discipline & Verified 4.8 Catches](#4-locked-godot-48-engine-mobile-tbdr-discipline--verified-48-catches)
5. [Mandatory Static Code, Shader, Scene Hygiene & 500-Station Proof Audits](#5-mandatory-static-code-shader-scene-hygiene--500-station-proof-audits)
6. [Asset Integrity, Read-Only Locks & Zero-Fallback Rules](#6-asset-integrity-read-only-locks--zero-fallback-rules)
7. [Non-Negotiable Design & 1-to-1 Realism Guardrails](#7-non-negotiable-design--1-to-1-realism-guardrails)
8. [Permanent Historical Bug Graveyard (Never Reintroduce)](#8-permanent-historical-bug-graveyard-never-reintroduce)
9. [Conflict-Resolution & Authority Hierarchy](#9-conflict-resolution--authority-hierarchy)
10. [Mandatory Pre-Merge Verification Checklist](#10-mandatory-pre-merge-verification-checklist)
11. [Zero "For Show" Specs (Mandatory Implementation Audit)](#11-zero-for-show-specs-mandatory-implementation-audit)
12. [Continuous Reality & Optimization R&D Mandate](#12-continuous-reality--optimization-rd-mandate)
13. [Ask Before Guessing (Anti-Confusion & 1-to-1 Realism Lock)](#13-ask-before-guessing-anti-confusion--1-to-1-realism-lock)
14. [Python Audits != Live Android Verification (On-Device Truth Gate)](#14-python-audits--live-android-verification-on-device-truth-gate)
15. [Optional Hardware Ray Tracing / Hybrid Path-Tracing Governance (`Phase RT-R&D`)](#15-optional-hardware-ray-tracing--hybrid-path-tracing-governance-phase-rt-rd)

---

## 1. Project Paths, Protected Zones & Backup Policy

* **Active Project Root (ONLY Authorized Write Zone):** `/storage/emulated/0/Download/Hope/hope-3-d-/`
* **STRICTLY PROTECTED LEGACY FOLDER (`/storage/emulated/0/Download/Hope/h/`):** Retired and permanently off-limits for editing, running, or modifying. **NEVER write to, edit, or delete anything inside `h/`.** The ONLY authorized exception in the entire project is a **single, explicit, user-approved one-time read-only copy of verified raw assets in Phase 4** (raw textures, HDRIs, `.glb` nature models, 4 cafe props, and untouched `bmw_m3_e92.glb` — strictly ZERO `.import` files and ZERO BMW M4 files).
* **Phase 0 Lock:** NEVER modify `project.godot`, `MASTER_SPEC.md`, or `MASTER_RULES.md` without explicit user approval.
* **Visual Reference Directory:** Keep all 9 target reference images + `.gdignore` inside `/storage/emulated/0/Download/Hope/hope-3-d-/docs/references/`.
* **Clean Root Rule:** NEVER copy `*_INSTRUCTIONS.txt`, temporary chat notes, or raw `.zip` archives into `hope-3-d-` (extract `.zip` drops cleanly and delete temp archives).
* **Milestone-Only External Backups:** Save full project backups (excluding `.godot/` cache and `*.zip`) to `/storage/emulated/0/Download/Hope3D_Backups/` **ONLY after major completed phases** (`phase_1` .. `phase_7`). Never leave backups solely inside an isolated coding-app container sandbox, and never create a fake `/sdcard` directory inside a container rootfs if shared Android storage is unmounted.

---

## 2. Role Split, Anti-Drift & Antigravity Handoff Discipline

* **Strict Division of Labor:**
  * **User (Creative Director & Hardware QA):** Tests live in Godot 4.8 on Android (Snapdragon 8 Elite / Adreno 830), reads real FPS / GPU ms / CPU ms / Draws / RAM, captures screenshots/clips, and gives final Keep vs. Roll Back approval. **User does NOT hand-edit code or run manual terminal commands.**
  * **Gemini (Lead Architect):** Plans architecture strictly against `MASTER_SPEC.md` & `MASTER_RULES.md`, writes complete verified math/GDScript/GLSL code, runs Step-1 Python static/geometry checks, packages clean single-`.zip` drops into `/storage/emulated/0/Download/`, and diagnoses on-device screenshots/errors.
  * **Antigravity (Execution, Wiring & Audit Agent):** Extracts `.zip` drops, places files verbatim inside `hope-3-d-`, wires scene paths, runs static hygiene audits, manages Git checkpoints/rollbacks, and executes headless Linux/cloud scripts.
* **Disk Beats Chat Memory:** Never rely on chat memory for specs or rules. Every confirmed technical or roadmap decision MUST be persisted into `MASTER_SPEC.md` and `MASTER_RULES.md` on disk.
* **Placement-First Handoff Law:** When Gemini supplies verbatim verified code in a Handoff Block or `.zip`, Antigravity MUST save it verbatim—**DO NOT rewrite math, shaders, or architecture**; only wire scene paths and report exact Godot 4.8 errors if any occur.
* **Pre-Flight Plan Rule:** Before editing existing project files, Antigravity lists exact file paths to create/modify and waits for user `"Go"` if outside an explicit single-command drop.
* **Git Safety Net:** Always run a Git checkpoint commit BEFORE modifying files and tag every passing phase (`phase-0-shell`, `phase-1-pass`, ..., `phase-7-v1.0`) so any regression rolls back instantly (`git reset --hard`).
* **Single-ZIP Multi-File Delivery:** Deliver multi-file code drops as one verified `.zip` into `/storage/emulated/0/Download/` to eliminate chat truncation or partial copy-paste errors.
* **Zero-Deletion Documentation Law:** Never summarize, compress, or drop technical details, parameters, math formulas, asset inventories, or historical bugs when updating `MASTER_SPEC.md` or `MASTER_RULES.md`.

---

## 3. Isolated Sandbox Law & Modularity Caps

* **Unified Phase-to-Sandbox Progression:** Follow ONLY the unified **8-Phase Master Plan (`Phase 0 -> Phase 7`)** locked in `MASTER_SPEC.md`. Never invent conflicting phase labels or cram multiple untested phases into one drop.
* **Sandbox-First Promotion Gate:** Build and verify every phase inside its isolated scene under `scenes/sandboxes/` first (never breaking `scenes/main/main.tscn`). Promote into `scenes/main/main.tscn` ONLY after passing live on-device verification (`0` red errors, `0` warnings, `>= 60 FPS`, GPU `<= 14.5 ms`, user visual sign-off).
* **Single-Sandbox Edit Lock:** While iterating on an active sandbox, never edit files belonging to unrelated systems unless explicitly authorized.
* **300-Line Module Cap:** Keep every new `.gd` and `.gdshader` file cleanly modular (**`<= 300` lines**), communicating via signals, `.tres` data resources, or global shader uniforms—permanently preventing another 2,177-line `road_generator.gd` monolith.

---

## 4. Locked Godot 4.8 Engine, Mobile TBDR Discipline & Verified 4.8 Catches

* **Renderer Lock:** Godot 4.8 **Vulkan `mobile` renderer ONLY** on Android. Stock Android **`Forward+` is permanently banned** due to Adreno `SceneData` 1 GB driver memory crashes (Issue #126534). Keep all profile switches isolated inside `scripts/systems/render_backend.gd`.
* **Anti-Aliasing & Pipeline Lock:** **`TAA OFF` (PERMANENTLY BANNED)**, **`MSAA 2x`**, **`Debanding ON`**, **`SkyHQ ON`**, **`AgX`** (`tonemap_mode = 4`), **`Jolt Physics 5.6.0 (60 Hz + interpolation)`**, **`ASTC 6×6`**, **`Texture2D Streamed` (`512 MB`)**.
* **GPU Budget & Resolution Floor Lock:** Total frame limit `16.7 ms` (60 FPS); hard sustained GPU target **`<= 14.5 ms`** (`2.2 ms` thermal margin). Forest draw calls strictly **`< 30`** (`< 150` scene-wide). Dynamic Thermal Resolution Scaler floor **`0.75`** (**never below `0.85` until SGSR 2.0 is active in Phase 2**).
* **Shadow & Shader Consolidation Lock:** Maximum **5–8 master shaders** project-wide fed via Texture Arrays; `DirectionalLight3D` shadows `220–260 m` (`3` splits) with **`directional_shadow_blend_splits = false`**, terrain cliff shadow casting **ON**, tiny grass/ferns/flowers/pebbles `castShadow = false`.
* **Zero Per-Frame Heap Allocations & Reverse Removal:** Never allocate temporary arrays, dictionaries, or raycast queries inside `_process()` or `_physics_process()`. Use Godot 4.8 allocation-free `_into` physics/audio queries and remove/recycle chunk child nodes **last-to-first** (`~200×` faster in Godot 4.8).
* **Mandatory Godot 4.8 Android Mobile Guards:**
  1. Textures `> 2048 px` MUST use **`Texture2D Streamed`** importer (standard images -> ASTC, NOT DDS/KTX).
  2. Enable native **Mipmap Alpha-Test Coverage Preservation** + **Alpha-to-Coverage (`ALPHA_ANTIALIASING_ALPHA_TO_COVERAGE`)** on foliage cutout textures.
  3. Built-in SSAO, screen-space contact shadows, and multi-bounce AO are **Forward+ only** -> custom underbody Contact AO and terrain vertex/crevice AO are mandatory on `mobile`.
  4. Pool or detach native **`Trail3D`** ribbons on wheel lift (toggling `emitting` back on clears prior ribbon).
  5. Use `profile` (not `astc_format`) in `Image.compress`; use `NOTIFICATION_ENTER_WORLD` / `NOTIFICATION_EXIT_WORLD` on `Node3D`; never inherit from inner classes of the same GDScript; avoid triple-quoted string comments (`"""..."""`) in GDScript.
  6. If black triangular shadow flicker (Issue #123808) occurs on Adreno Vulkan Mobile, set Android Swappy mode to **`PIPELINE_FORCED_ON`**.
  7. **Android Editor Rule:** Always use **Gboard** inside Godot 4.8 Android Editor (Samsung Keyboard inserts random text into scripts). Keep Android battery setting on **Unrestricted** for Godot.

---

## 5. Mandatory Static Code, Shader, Scene Hygiene & 500-Station Proof Audits

Every `.gd`, `.gdshader`, `.tscn`, and `.tres` file MUST pass ALL static checks before leaving Python:
1. **Zero Fabricated `uid://` Tags:** Omit `uid` on newly generated `.tscn`/`.tres` files so Godot 4.8 assigns valid UIDs on import.
2. **Exact `load_steps` Integrity:** Verify `load_steps = count(ext_resource) + count(sub_resource) + 1` on every `.tscn` and `.tres` header.
3. **Orthonormal Right-Handed `Transform3D` Matrices:** `|x| = |y| = |z| = 1.0`, pairwise dot products `= 0.0`, `det = +1.0`.
4. **Verified Clockwise Front-Face Windings:** Mathematically verify CW front-face triangle winding on every procedural `ArrayMesh` / `SurfaceTool` mesh (terrain, road, skirts, horizon collar, barriers).
5. **Mobile `.gdshader` Bans:** **ZERO `pow()` calls** (replace with explicit multiplies/squaring to prevent ALU overhead & negative-base NaN black pixels) and **ZERO Godot 3 `WORLD_MATRIX`** (always use `MODEL_MATRIX`).
6. **GDScript `const` Constructor Ban:** NEVER initialize a `const` with a runtime constructor (`const X := PackedFloat32Array([...])`); ALWAYS declare as **`static var`**.
7. **Zero Deprecated APIs & Broken Paths:** Zero `Image.create()` calls (use `Image.create_empty()`); verify every `res://` path and `NodePath` resolves cleanly.
8. **Mandatory Phase 1 Automated 500-Station Road Clearance Proof Test:** Before zipping any road/terrain drop, run automated Python verification asserting: monotonic `-Z` road spine, bounded grades (`<= 8.2–8.5%`), CW windings, AND sampling **`>= 500` stations across `0–5 km`** (including tightest hairpins) × **`5` lateral offsets (`-hw`, `-0.5*hw`, `0`, `+0.5*hw`, `+hw`)** verifying **`terrainHeight <= roadHeight - 0.05 m`** at EVERY single point (hard fail if even 1 point pokes through).

---

## 6. Asset Integrity, Read-Only Locks & Zero-Fallback Rules

* **Absolute Ban on Low-Poly / Math Placeholder Nature & Vehicles:** NEVER ship procedural box/cylinder cars, cone/sphere/blob trees, geometric placeholder rocks, or close-up (`< 500 m`) 2D billboard tree cards in final phases.
* **Zero Silent Fallbacks:** NEVER hide missing assets behind `createFallbackTree()` or fake placeholders—halt with a high-contrast red diagnostic overlay naming the exact missing `res://` file path.
* **Read-Only Hero Car Lock:** NEVER modify, decimate, simplify, re-export, or overwrite `bmw_m3_e92.glb` (`37,866,508` bytes) on disk. **BMW M4 is permanently deleted/banned** (384,129 GLB errors).
* **Local Asset Preview Gallery Gate:** Audit every newly downloaded or migrated `.glb`, PBR texture set, and HDRI inside the Local Asset Preview Gallery before importing into `hope-3-d-`.
* **No Truncated Scrolling Screenshots for Manifest Audits:** Never audit large asset galleries via Android scrolling screenshots (Android silently cuts off at ~30 rows / 60 cards); inspect `resolved_assets.json` or terminal directory output directly.
* **Polycount & Biome Tagging Guards:**
  * NEVER scatter raw `7,200`-tri pebbles (`stone_01`, `rock_07`, `rock_09`) or `~21.8k`-tri `1.55 m` saplings (`fir_sapling`, `pine_sapling_small`) densely on mobile without headless Blender CLI decimation/LODs.
  * Re-tag `island_tree_02` OUT of `CONIFER` (twisted coastal broadleaf) and move `quiver_tree_01`/`02` OUT of temperate `BROADLEAF` (arid desert succulents only).
* **Strict PBR Color-Space & Compression Rule:** Albedo/Diffuse/Emissive = **sRGB**; Normal/Roughness/Metalness/AO/Height = **Linear (`NoColorSpace`)**. Compress shipped 2K/4K textures to **ASTC `6×6`** with mipmaps (`Texture2D Streamed` for `> 2048 px`).

---

## 7. Non-Negotiable Design & 1-to-1 Realism Guardrails

* **Zero Fidelity Downgrades for FPS:** Never strip volumetric clouds/fog, real mirror reflections, path-traced/compute GI, or dense forests to gain FPS—use TBDR math, half/quarter-res temporal amortization, **Qualcomm SGSR 2.0** (never blurry DRS), smart distance-LOD shader pruning, and the Dynamic Thermal Scaler (`0.75` floor).
* **True Unbounded Infinite Forward Road Lock:** Road streams forward endlessly forever—NEVER a finite A->B->A ping-pong strip.
* **Strict Terrain-Driven Lane Morphing (`AUTO` vs. Fixed):** Real-world terrain-locked lane morphing (`2.6–5.2 km` sustained corridors + clean `180 m` AASHTO merge tapers) runs **ONLY in `AUTO` mode**. ALL Fixed modes stay **100% locked (`0.000 m` drift)** to ONLY the selected mode, built 1-to-1 to real-world proportions.
* **Terrain Floor & Road Flow Lock:** Minimum terrain floor is **`HIGHLAND_VALLEY`** (never dead-flat plains); fast road style is AASHTO clothoid **`FAST_SWEEPER`** (never sterile dead-straight ruler highways).
* **Intermittent Danger Guardrail Lock:** Profiled corrugated galvanized steel W-beam guardrails cover ONLY **`~25–35%`** of sharpest outer cliff drop-offs, alternating with raw exposed `OPEN_SHOULDER` edges, open 2-rail rustic wood fences, tapered dry-stone walls, and `12 m` reflective delineators.
* **Road-Spine-First Lock:** Always build the road spine first and carve terrain via Road-First / 2D SDF—never revert to Slow Roads mountain-first heightmap routing.
* **Off-Road Freedom & Split Controls Lock:** Zero invisible walls on open shoulders; strictly **NO combined single driving joystick** (split `pointerId` touch pads + gyroscope tilt + full keyboard shortcuts).
* **Optical, Distance & Particle Clamps:**
  * Terrain snow blend strictly **`0.0`** whenever `season != WINTER`.
  * Road mirror/SSR reflections strictly **`roughness < 0.15 && wetness > 0.25`** (dry gravel/asphalt never smears).
  * Octahedral tree impostors strictly **`180–220 m+`** (NEVER closer than `180 m` on Snapdragon 8 Elite).
  * Rain streaks pushed outside **`2.6 m` camera bubble** and 100% hidden in `CLEAR (DRY)` (startup default).
  * Wet tire spray/smoke strictly gated on **`speedKmh > 12 && !isPaused`**.
  * Bloom luminance threshold **`> 1.25–1.38`** (`glow_hdr_luminance_cap = 6.0`).
  * Flat featureless HDRIs (`syferfontein_*`, `kloofendal_43d_clear_puresky`) permanently banned.

---

## 8. Permanent Historical Bug Graveyard (Never Reintroduce)

| # | Historical Bug | Root Cause | Permanent Prevention Rule |
| :--- | :--- | :--- | :--- |
| **1** | **Phase 1B `const PackedFloat32Array` Parse Crash (5 Red Errors)** | Runtime constructor used inside GDScript `const`. | Always use `static var` for `Packed*Array`; audit all `.gd` files. |
| **2** | **Auto-Explorer Modulo Wrap `14.2%` Grade Cliff** | Discontinuous `% 3.0` wrap boundary. | Use `C^∞` squared-cosine weights / smooth corridor aprons capping grades `<= 8.2%`. |
| **3** | **Finite A->B->A Strip & Meter-by-Meter Lane Wobble** | Running un-upgraded legacy `main.tscn` + sine-wave width oscillation. | Unbounded infinite forward AASHTO highway + `2.6–5.2 km` terrain-locked zones + `180 m` tapers ONLY in `AUTO` + explicit sandbox HUD banner. |
| **4** | **Instant Android Crash Enabling TAA (Forward+ Issue #126534)** | Forward+ `SceneData` by-value bloated Adreno private driver memory past `1 GB`. | Lock Godot 4.8 **`mobile` Vulkan**, **`TAA OFF`**, `MSAA 2x`, max 5–8 master shaders. |
| **5** | **2,177-Line Monolithic `road_generator.gd` Collapse & Blocking Walls** | One mega-script juggled mountain-first heightfields, async chunks, barriers, and flora. | Strict `300`-line module cap + Road-First 2D SDF carving + isolated sandboxes + Git tags. |
| **6** | **Main-Thread `4–8 FPS` Streaming Freeze** | Synchronous terrain array builds on main thread (`CHUNKS_PER_FRAME = 3`). | Offload chunk & horizon builds to `WorkerThreadPool` (`<= 2` commits/frame, reverse removal). |
| **7** | **Exposed 16 m Cut-Off Walls & Polar Ring Seams** | Active 5-chunk skirt exposed to sky or polar circle leaving rectangular corner cracks. | Exact-perimeter Nested Square-to-Circle `3.6 km` Clipmap Horizon Collar. |
| **8** | **Car Normal-Snapping, Orbiting Wheels, Inverted Half-Black Body, Backwards Headlights, Hollow Tires & Roof-Blocked Cockpit** | Copying terrain normals to chassis, mutating GLB children, `det < 0` mirrored panels, `FrontSide` tires, cockpit inside headliner. | Jolt 4-Raycast `RigidBody3D` + Pacejka; untouched GLB outer wrapper (`-Z`); `det < 0` check; `DoubleSide` tires; AABB-centered wheel pivots; cockpit below headliner (`near = 0.08`). |
| **9** | **Sliding Guardrails, Flat Box Fences & Flipped Left/Right Barriers** | Anchoring relative to `car.s`, solid box fences, or wrong cross-product sign. | Anchor strictly to fixed integer `floor(s / spacing) * spacing`; open 2-rail wood fences & profiled W-beams; verify `cross(forward, up)`. |
| **10** | **Blinding Wet Road Flares, Dry Smears, Square Paused Smoke & Toy Synth Audio** | Low bloom threshold, unrestricted SSR, un-gated point quads, raw wave oscillators. | Bloom `> 1.25–1.38`, `roughness < 0.15 && wetness > 0.25`, soft puff sprites gated `speedKmh > 12 && !isPaused`, FMOD ARM64 granular dyno synthesis. |
| **11** | **Catastrophic App-Sandbox Backup Wipe** | Clearing Android app data wiped internal container backups. | Milestone backups strictly in `/storage/emulated/0/Download/Hope3D_Backups/` + off-device cloud/Git. |

---

## 9. Conflict-Resolution & Authority Hierarchy

1. **On-Disk Authority:** `MASTER_SPEC.md` + `MASTER_RULES.md` inside `/storage/emulated/0/Download/Hope/hope-3-d-/` ALWAYS override chat memory or older notes.
2. **Newest Ground-Truth Lock Wins:**
   * Unified **8-Phase Master Plan (`Phase 0 -> Phase 7`)** overrides fragmented legacy Phase 1A/1B/1C and `alpine_gt` Sandbox 0–6 labels.
   * Godot 4.8 Vulkan `mobile` overrides Three.js / WebGPU / stock Android Forward+.
   * `/storage/emulated/0/Download/Hope/hope-3-d-/` overrides `/storage/emulated/0/Download/Hope/h/` & `alpine_gt/`.
   * **BMW M3 E92** (`37,866,508` B) overrides BMW M4.
   * **`500 m`** floating-origin rebasing overrides `2,000 m`.
   * **`0.75`** Dynamic Thermal Scaler floor (`0.85` pre-SGSR 2.0) overrides earlier `0.55` floor.
   * **`220–260 m` (`3` splits, `blend_splits = false`)** + analytical heightmap sun self-shadowing overrides legacy `100 m` / `2`-split blended shadows.
   * **`180–220 m+`** octahedral impostor floor overrides earlier `50–60 m` impostor switch.
   * **`HIGHLAND_VALLEY`** overrides `FLAT_VALLEY`; AASHTO **`FAST_SWEEPER`** overrides sterile `STRAIGHT`.
   * **`~25–35%` intermittent danger guardrails** override continuous guardrails.
   * **`TAA OFF` + `MSAA 2x`** overrides TAA; **Qualcomm SGSR 2.0** overrides blurry DRS.
   * **Zero-PC 2-Track Path-Tracing Gate** (Adreno BLAS/TLAS probe -> Track A Hardware RT vs. Track B Compute Radiance Cascades/`SSRT_GI`) governs Phase 2B, complemented by the parallel optional **`Phase RT-R&D`** track (Rule 15) inside standard Godot 4.8 (no full engine fork; optional Android `arm64-v8a` GDExtension `.so` only where GDScript cannot meet per-frame BLAS/TLAS, BVH culling, or denoiser budgets).
   * Jolt 4-Raycast `RigidBody3D` + Pacejka overrides `VehicleBody3D` & Rapier.

---

## 10. Mandatory Pre-Merge Verification Checklist (Per Phase)

Before promoting any sandbox into `scenes/main/main.tscn`, ALL boxes MUST pass:
- [ ] Git checkpoint commit created BEFORE applying changes.
- [ ] Zero edits/deletes inside `/storage/emulated/0/Download/Hope/h/`.
- [ ] Zero fabricated `uid://`, exact `load_steps`, orthonormal `Transform3D`, CW windings verified.
- [ ] Zero `const Packed*Array(...)`, zero `pow()`, zero `WORLD_MATRIX`, zero `Image.create()`, zero triple-quoted GDScript comments, all `.gd`/`.gdshader` `<= 300` lines.
- [ ] **Spec-to-Code Proof Checklist** (Rule 11) included and verified with zero stubs.
- [ ] Step-1 Python math/geometry audit + **500-station road clearance proof test** (for road/terrain changes) passed.
- [ ] **Live On-Device User Verification (Rule 14):** Confirmed on Snapdragon 8 Elite / Adreno 830 in Godot 4.8 `mobile` with **0 red errors, 0 warnings, >= 60 FPS, GPU <= 14.5 ms**, and visual sign-off against `docs/references/`.
- [ ] Passing phase tagged in Git (`phase-X-pass`); external backup saved to `/storage/emulated/0/Download/Hope3D_Backups/` on major phase completion.

---

## 11. Zero "For Show" Specs (Mandatory Implementation Audit)

Every trick, math formula, parameter, and realism rule in `MASTER_SPEC.md` that applies to the active phase/sandbox MUST be genuinely implemented in real working code/shaders—never silently skipped, watered down into a placeholder, or left as a fake stub. Every sandbox delivery MUST include a **Spec-to-Code Proof Checklist** mapping each required feature/trick to its exact script/shader and active function.

---

## 12. Continuous Reality & Optimization R&D Mandate

Never stop at merely repeating what is already written in `MASTER_SPEC.md`. On every phase and sandbox, actively think like a senior graphics/simulation engineer and actively hunt for superior classic AAA techniques, modern Godot 4.8 / Adreno 830 TBDR optimizations, or real-world optical/geological/engineering details that heighten realism without breaking our **`14.5 ms` GPU budget**—clearly explaining why each upgrade beats the baseline before building it in.

---

## 13. Ask Before Guessing (Anti-Confusion & 1-to-1 Realism Lock)

Whenever any requirement is ambiguous, conflicts with an earlier note, lacks exact file visibility from the user's current build, or risks deviating from **1-to-1 real-world behavior**, **STOP immediately and ask the user one concise, direct question** instead of guessing, inventing shortcuts, or shipping fake stubs.

---

## 14. Python Audits != Live Android Verification (On-Device Truth Gate)

Static Python hygiene audits, math proofs, and 500-station winding/clearance tests are **Step 1 pre-flight checks ONLY**—they NEVER prove how Godot 4.8 Android compiles, renders, or performs on real Adreno 830 silicon. A sandbox or phase is **NEVER** marked "passed," "fixed," or "complete" until live-verified by the user on Godot 4.8 Android with **0 red errors**, real **FPS / GPU ms** confirmation, and real visual/driving sign-off.

---

## 15. Optional Hardware Ray Tracing / Hybrid Path-Tracing Governance (`Phase RT-R&D`)

1. **Stay Inside Standard Godot 4.8 (No Full Engine Fork):**
   * Do **NOT** fork or recompile the entire Godot 4.8 engine unless strictly proven impossible otherwise—live playtesting MUST continue working inside the standard Godot 4.8 Android editor.
   * **Tier 1 (Primary):** Use Godot 4.8's native Vulkan `RenderingDevice` ray-tracing / ray-query APIs paired with a drop-in `CompositorEffect` and GLSL compute shaders.
   * **Tier 2 (Native Acceleration):** Cross-compile a lightweight C++ **GDExtension** targeting Android `arm64-v8a` (`.so` inside `addons/`) from the cloud Linux workspace **ONLY** where GDScript cannot handle per-frame BLAS/TLAS updates, BVH culling, or temporal denoising fast enough.
2. **Mobile Budget & Payback 3–Style Guardrails (Snapdragon 8 Elite / Adreno TBDR):**
   * The existing rasterization + shader stack remains the **default baseline** targeting the **`14.5 ms` GPU budget** (`60 FPS`).
   * Hardware RT / path tracing is strictly an **optional, toggleable graphics preset** (`"Hybrid RT"` / `"Path Traced Reflections & 1-Bounce GI"`) with **Dynamic Resolution Scaling (DRS)** support (paired with SGSR 2.0 once active in Phase 2).
   * **Mandatory "RT Bubble" Acceleration Structure:** ONLY geometry and light sources within a tight radius around the camera/car enter the TLAS—never the entire infinite mountain road—to prevent frame-time and memory spikes.
   * **Strict Runtime Vulkan Capability Check & Clean Fallback:** Query Vulkan ray-query / RT extension support at runtime. If unavailable, or if FPS/thermals drop below safe thresholds, **fall back cleanly to standard Mobile raster shaders without crashing**.
3. **Zero Placeholder Stubs & Real Android Proof Gate:**
   * Zero fake checkboxes, dummy toggles, or stubbed `.so`/compute passes. Every shader/extension milestone in `Phase RT-R&D` (`RT-0`, `RT-1`, `RT-2`) MUST be verified on real Android hardware via **screenshot + `PerfHUD` ms timing + debugger log feedback** before being marked passing.
4. **Milestone Isolation (Do Not Derail Phase 1):**
   * `Phase RT-R&D` runs as a **non-blocking parallel R&D track** (`Step RT-0 -> RT-1 -> RT-2`). NEVER delay, block, or rewrite Phase 1 (terrain & infinite AASHTO clothoid roads) for ray tracing.

