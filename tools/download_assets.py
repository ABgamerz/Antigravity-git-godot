#!/usr/bin/env python3
"""
Hope 3D — Verified CC0 Asset Downloader (Poly Haven + AmbientCG)

Follows MASTER_RULES.md Rule 6 & MASTER_SPEC.md Section 12:
- Zero banned flat HDRIs (syferfontein_*, kloofendal_43d_clear_puresky)
- Zero raw polycount traps (stone_01, rock_07, rock_09, fir_sapling, pine_sapling_small)
- Fixed biome tags (island_tree_02 -> COASTAL_BROADLEAF, quiver_tree_01 -> ARID_SUCCULENT)
- Strict zero-placeholder tracking for manual-only assets (bmw_m3_e92.glb, audio stems)
- Downloads into assets/ (gitignored binaries) and writes assets/asset_manifest.json
"""

from __future__ import annotations

import json
import os
import sys
import urllib.error
import urllib.request
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ASSETS_DIR = ROOT / "assets"
USER_AGENT = "Hope3DDev/1.0"

# Approved 4K Pure Sky HDRIs (flat skies strictly excluded per Rule 7)
POLYHAVEN_HDRIS = [
    ("kloofendal_misty_morning_puresky", "dawn_mist"),
    ("qwantani_dawn_puresky", "dawn_mist"),
    ("qwantani_afternoon_puresky", "day_sun_clouds"),
    ("kloofendal_48d_partly_cloudy_puresky", "day_sun_clouds"),
    ("qwantani_sunset_puresky", "sunset_golden_rays"),
    ("belfast_sunset_puresky", "sunset_golden_rays"),
    ("overcast_soil_puresky", "storm_dense_clouds"),
    ("kloofendal_overcast_puresky", "storm_dense_clouds"),
    ("wasteland_clouds_puresky", "storm_dense_clouds"),
    ("approaching_storm", "storm_dense_clouds"),
    ("qwantani_dusk_2_puresky", "twilight_clouds"),
    ("qwantani_night_puresky", "twilight_clouds"),
]

# Approved Poly Haven PBR textures: (id, resolution, role)
# 4K strictly for hero road asphalt; 2K for terrain/cliffs/ground/barriers
POLYHAVEN_TEXTURES = [
    ("asphalt_02", "4k", "road_asphalt"),
    ("asphalt_07", "4k", "road_asphalt_worn"),
    ("asphalt_snow", "2k", "road_asphalt_snow"),
    ("gravel_stones", "2k", "road_gravel"),
    ("forest_ground_04", "2k", "ground_spring_summer"),
    ("grass_path_2", "2k", "ground_grass"),
    ("forest_leaves_02", "2k", "ground_autumn"),
    ("brown_mud_leaves_01", "2k", "ground_autumn_mud"),
    ("lichen_rock", "2k", "cliff_wet_rock"),
    ("aerial_rocks_02", "2k", "cliff_rock_alt"),
    ("mossy_rock", "2k", "cliff_moss_rock"),
    ("stone_wall_04", "2k", "barrier_stone_wall"),
    ("weathered_planks", "2k", "barrier_timber"),
]

# Approved AmbientCG PBR textures: (id, resolution_label, role)
AMBIENTCG_TEXTURES = [
    ("Asphalt022", "2K-JPG", "road_asphalt_acg"),
    ("Gravel022", "2K-JPG", "road_gravel_acg"),
    ("Ground068", "2K-JPG", "cliff_moss_rock_acg"),
    ("Snow015", "2K-JPG", "ground_winter_snow_acg"),
    ("Grass005", "2K-JPG", "ground_meadow_grass_acg"),
    ("CorrugatedSteel009", "2K-JPG", "barrier_steel_acg"),
    ("Metal063", "2K-JPG", "barrier_steel_frame_acg"),
]

# Approved Poly Haven 3D Models: (id, corrected_biome_tag, notes)
# Excludes raw 7.2k-tri pebbles & 21.8k-tri small saplings per Rule 6
POLYHAVEN_MODELS = [
    ("fir_sapling_medium", "CONIFER", "8.5 m medium conifer"),
    ("tree_small_02", "BROADLEAF", "Apply seasonal tint shader"),
    ("jacaranda_tree", "BROADLEAF_SPRING_HERO", "Spring hero broadleaf"),
    ("island_tree_02", "COASTAL_BROADLEAF", "Re-tagged OUT of CONIFER per Rule 6"),
    ("quiver_tree_01", "ARID_SUCCULENT", "Moved OUT of temperate BROADLEAF per Rule 6"),
    ("rock_moss_set_01", "BOULDER", "Hero roadside boulder (LOD in Phase 4)"),
    ("rock_moss_set_02", "BOULDER", "Hero roadside boulder (LOD in Phase 4)"),
    ("rock_face_01", "CLIFF", "Uphill cliff outcrop"),
    ("boulder_01", "BOULDER", "Roadside boulder"),
    ("fern_02", "UNDERSTORY_FERN", "Lush wet cliff/forest fern"),
    ("shrub_03", "UNDERSTORY_SHRUB", "Forest edge shrub"),
    ("shrub_04", "UNDERSTORY_SHRUB", "Forest edge shrub"),
    ("grass_medium_02", "UNDERSTORY_GRASS", "Tall meadow grass"),
    ("flower_gazania", "UNDERSTORY_FLOWER", "Wildflower carpet"),
    ("wooden_picnic_table", "CAFE_PROP", "Alpine Timber Cafe prop"),
    ("standing_chalkboard_01", "CAFE_PROP", "Menu sign prop"),
    ("wooden_lantern_01", "CAFE_PROP", "Glowing cafe/deck lantern"),
    ("wooden_table_02", "CAFE_PROP", "Porch table prop"),
]

MANUAL_REQUIRED = [
    {
        "id": "bmw_m3_e92.glb",
        "category": "hero_vehicle",
        "expected_bytes": 37866508,
        "status": "MANUAL_REQUIRED",
        "reason": "Copy read-only from /storage/emulated/0/Download/Hope/h/ or download manually (Sketchfab requires login). Zero placeholder cars allowed.",
    },
    {
        "id": "bmw_s65_v8_dyno_stems",
        "category": "audio_stems",
        "status": "MANUAL_REQUIRED",
        "reason": "Freesound/Sonniss GDC dyno sweep stems (ACC/DCC) for Phase 6.",
    },
]


def fetch_json(url: str) -> dict:
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=30) as resp:
        return json.loads(resp.read().decode("utf-8"))


def download_file(url: str, dest: Path) -> int:
    dest.parent.mkdir(parents=True, exist_ok=True)
    if dest.exists() and dest.stat().st_size > 0:
        return dest.stat().st_size
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=120) as resp, open(dest, "wb") as f:
        while True:
            chunk = resp.read(1024 * 1024)
            if not chunk:
                break
            f.write(chunk)
    return dest.stat().st_size


def pick_polyhaven_hdri(data: dict, res: str = "4k") -> str | None:
    hdri = data.get("hdri", {})
    if res in hdri and "hdr" in hdri[res]:
        return hdri[res]["hdr"]["url"]
    return None


def download_polyhaven_hdris(manifest: list[dict]) -> None:
    out_dir = ASSETS_DIR / "hdri"
    for asset_id, bucket in POLYHAVEN_HDRIS:
        try:
            data = fetch_json(f"https://api.polyhaven.com/files/{asset_id}")
            url = pick_polyhaven_hdri(data, "4k")
            if not url:
                manifest.append({"id": asset_id, "type": "hdri", "status": "NOT_FOUND_4K"})
                continue
            dest = out_dir / f"{asset_id}_4k.hdr"
            size = download_file(url, dest)
            print(f"[HDRI] {asset_id} ({bucket}) -> {size / (1024*1024):.1f} MB", flush=True)
            manifest.append({
                "id": asset_id,
                "type": "hdri",
                "bucket": bucket,
                "source": "polyhaven_cc0",
                "path": str(dest.relative_to(ROOT)),
                "bytes": size,
                "status": "DOWNLOADED",
            })
        except Exception as e:
            print(f"[HDRI ERROR] {asset_id}: {e}", file=sys.stderr, flush=True)
            manifest.append({"id": asset_id, "type": "hdri", "status": f"ERROR: {e}"})


def download_polyhaven_textures(manifest: list[dict]) -> None:
    for asset_id, res, role in POLYHAVEN_TEXTURES:
        out_dir = ASSETS_DIR / "textures" / "polyhaven" / asset_id
        try:
            data = fetch_json(f"https://api.polyhaven.com/files/{asset_id}")
            downloaded = {}
            total_bytes = 0
            for map_key in ("Diffuse", "nor_gl", "Rough", "AO", "Displacement"):
                node = data.get(map_key, {}).get(res, {})
                fmt = "jpg" if map_key == "Diffuse" and "jpg" in node else ("png" if "png" in node else ("jpg" if "jpg" in node else None))
                if not fmt:
                    continue
                url = node[fmt]["url"]
                dest = out_dir / f"{asset_id}_{map_key}_{res}.{fmt}"
                size = download_file(url, dest)
                downloaded[map_key] = str(dest.relative_to(ROOT))
                total_bytes += size
            if not downloaded:
                manifest.append({"id": asset_id, "type": "pbr_texture", "role": role, "status": "EMPTY"})
                continue
            print(f"[TEX-PH] {asset_id} ({res}, {role}) -> {total_bytes / (1024*1024):.1f} MB ({len(downloaded)} maps)", flush=True)
            manifest.append({
                "id": asset_id,
                "type": "pbr_texture",
                "role": role,
                "res": res,
                "source": "polyhaven_cc0",
                "maps": downloaded,
                "bytes": total_bytes,
                "status": "DOWNLOADED",
            })
        except Exception as e:
            print(f"[TEX-PH ERROR] {asset_id}: {e}", file=sys.stderr, flush=True)
            manifest.append({"id": asset_id, "type": "pbr_texture", "role": role, "status": f"ERROR: {e}"})


def download_ambientcg_textures(manifest: list[dict]) -> None:
    for asset_id, res_label, role in AMBIENTCG_TEXTURES:
        out_dir = ASSETS_DIR / "textures" / "ambientcg" / asset_id
        marker = out_dir / ".extracted"
        try:
            if marker.exists():
                size = sum(p.stat().st_size for p in out_dir.rglob("*") if p.is_file())
                manifest.append({
                    "id": asset_id,
                    "type": "pbr_texture",
                    "role": role,
                    "res": res_label,
                    "source": "ambientcg_cc0",
                    "path": str(out_dir.relative_to(ROOT)),
                    "bytes": size,
                    "status": "CACHED",
                })
                continue
            info = fetch_json(f"https://ambientcg.com/api/v2/full_json?id={asset_id}&include=downloadData")
            assets = info.get("foundAssets", [])
            if not assets:
                manifest.append({"id": asset_id, "type": "pbr_texture", "role": role, "status": "NOT_FOUND"})
                continue
            dl_list = assets[0].get("downloadFolders", {}).get("default", {}).get("downloadFiletypeCategories", {}).get("zip", {}).get("downloads", [])
            match = next((d for d in dl_list if d.get("attribute") == res_label), None)
            if not match:
                manifest.append({"id": asset_id, "type": "pbr_texture", "role": role, "status": f"NO_{res_label}"})
                continue
            zip_path = ASSETS_DIR / "_tmp" / f"{asset_id}_{res_label}.zip"
            download_file(match["downloadLink"], zip_path)
            out_dir.mkdir(parents=True, exist_ok=True)
            with zipfile.ZipFile(zip_path, "r") as zf:
                zf.extractall(out_dir)
            zip_path.unlink(missing_ok=True)
            marker.write_text("ok\n", encoding="utf-8")
            size = sum(p.stat().st_size for p in out_dir.rglob("*") if p.is_file())
            print(f"[TEX-ACG] {asset_id} ({res_label}, {role}) -> {size / (1024*1024):.1f} MB", flush=True)
            manifest.append({
                "id": asset_id,
                "type": "pbr_texture",
                "role": role,
                "res": res_label,
                "source": "ambientcg_cc0",
                "path": str(out_dir.relative_to(ROOT)),
                "bytes": size,
                "status": "DOWNLOADED",
            })
        except Exception as e:
            print(f"[TEX-ACG ERROR] {asset_id}: {e}", file=sys.stderr, flush=True)
            manifest.append({"id": asset_id, "type": "pbr_texture", "role": role, "status": f"ERROR: {e}"})


def download_polyhaven_models(manifest: list[dict]) -> None:
    for asset_id, biome_tag, notes in POLYHAVEN_MODELS:
        out_dir = ASSETS_DIR / "models" / asset_id
        try:
            data = fetch_json(f"https://api.polyhaven.com/files/{asset_id}")
            gltf_node = data.get("gltf", {})
            res = "2k" if "2k" in gltf_node else ("1k" if "1k" in gltf_node else next(iter(gltf_node.keys()), None))
            if not res or "gltf" not in gltf_node[res]:
                manifest.append({"id": asset_id, "type": "model_gltf", "tag": biome_tag, "status": "NO_GLTF"})
                continue
            entry = gltf_node[res]["gltf"]
            total_bytes = 0
            main_dest = out_dir / f"{asset_id}_{res}.gltf"
            total_bytes += download_file(entry["url"], main_dest)
            for rel_path, inc in entry.get("include", {}).items():
                inc_dest = out_dir / rel_path
                total_bytes += download_file(inc["url"], inc_dest)
            print(f"[MODEL] {asset_id} ({res}, {biome_tag}) -> {total_bytes / (1024*1024):.1f} MB", flush=True)
            manifest.append({
                "id": asset_id,
                "type": "model_gltf",
                "res": res,
                "tag": biome_tag,
                "notes": notes,
                "source": "polyhaven_cc0",
                "path": str(main_dest.relative_to(ROOT)),
                "bytes": total_bytes,
                "status": "DOWNLOADED",
            })
        except Exception as e:
            print(f"[MODEL ERROR] {asset_id}: {e}", file=sys.stderr, flush=True)
            manifest.append({"id": asset_id, "type": "model_gltf", "tag": biome_tag, "status": f"ERROR: {e}"})


def main() -> int:
    ASSETS_DIR.mkdir(parents=True, exist_ok=True)
    # Prevent Godot from importing raw staging assets before Phase 4 Preview Gallery gate
    gdignore = ASSETS_DIR / ".gdignore"
    if not gdignore.exists():
        gdignore.write_text("", encoding="utf-8")

    manifest: list[dict] = []
    download_polyhaven_hdris(manifest)
    download_polyhaven_textures(manifest)
    download_ambientcg_textures(manifest)
    download_polyhaven_models(manifest)
    manifest.extend(MANUAL_REQUIRED)

    tmp_dir = ASSETS_DIR / "_tmp"
    if tmp_dir.exists():
        for p in tmp_dir.iterdir():
            p.unlink(missing_ok=True)
        tmp_dir.rmdir()

    total_bytes = sum(m.get("bytes", 0) for m in manifest if isinstance(m.get("bytes"), int))
    report = {
        "schema_version": "1.0",
        "attribution": "Assets powered by Poly Haven (CC0) and AmbientCG (CC0)",
        "total_downloaded_mb": round(total_bytes / (1024 * 1024), 2),
        "banned_excluded": [
            "syferfontein_0d_clear_puresky",
            "syferfontein_1d_clear_puresky",
            "kloofendal_43d_clear_puresky",
            "stone_01",
            "rock_07",
            "rock_09",
            "fir_sapling",
            "pine_sapling_small",
            "bmw_m4",
        ],
        "assets": manifest,
    }
    manifest_path = ASSETS_DIR / "asset_manifest.json"
    manifest_path.write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(f"DONE: {len(manifest)} entries, {report['total_downloaded_mb']} MB -> {manifest_path}", flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
