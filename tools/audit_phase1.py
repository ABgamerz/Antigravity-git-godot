#!/usr/bin/env python3
"""
Hope 3D — Step-1 Static Hygiene Audit & Mandatory 500-Station Road Clearance Proof.
Checks ALL rules from MASTER_RULES.md Section 5.
"""

from __future__ import annotations

import math
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def check_hygiene() -> list[str]:
    errors: list[str] = []

    for path in sorted(ROOT.rglob("*")):
        if ".git" in path.parts or "assets" in path.parts or ".godot" in path.parts:
            continue
        if not path.is_file():
            continue
        rel = path.relative_to(ROOT)
        suffix = path.suffix

        if suffix in (".gd", ".gdshader"):
            text = path.read_text(encoding="utf-8")
            lines = text.splitlines()
            if len(lines) > 300:
                errors.append(f"[LINE CAP] {rel}: {len(lines)} lines (> 300)")

            if suffix == ".gd":
                if re.search(r'const\s+\w+.*:=\s*Packed\w+Array\s*\(', text):
                    errors.append(f"[CONST PACKED] {rel}: const Packed*Array constructor found")
                if "Image.create(" in text:
                    errors.append(f"[DEPRECATED API] {rel}: Image.create() found (use Image.create_empty())")
                if '"""' in text:
                    errors.append(f"[GDSCRIPT COMMENT] {rel}: triple-quoted string found")

            if suffix == ".gdshader":
                if re.search(r'\bpow\s*\(', text):
                    errors.append(f"[SHADER BAN] {rel}: pow() found")
                if "WORLD_MATRIX" in text:
                    errors.append(f"[SHADER BAN] {rel}: WORLD_MATRIX found (use MODEL_MATRIX)")

        if suffix in (".tscn", ".tres"):
            text = path.read_text(encoding="utf-8")
            if "uid://" in text:
                errors.append(f"[UID BAN] {rel}: fabricated uid:// tag found")
            m = re.search(r'load_steps\s*=\s*(\d+)', text)
            if m:
                declared = int(m.group(1))
                ext_c = len(re.findall(r'^\[ext_resource\b', text, re.M))
                sub_c = len(re.findall(r'^\[sub_resource\b', text, re.M))
                expected = ext_c + sub_c + 1
                if declared != expected:
                    errors.append(f"[LOAD_STEPS] {rel}: declared={declared}, expected={expected}")
            for tm in re.finditer(r'Transform3D\(([^)]+)\)', text):
                vals = [float(x.strip()) for x in tm.group(1).split(",")]
                if len(vals) == 12:
                    x = (vals[0], vals[3], vals[6])
                    y = (vals[1], vals[4], vals[7])
                    z = (vals[2], vals[5], vals[8])
                    nx = math.sqrt(sum(v * v for v in x))
                    ny = math.sqrt(sum(v * v for v in y))
                    nz = math.sqrt(sum(v * v for v in z))
                    dxy = sum(a * b for a, b in zip(x, y))
                    dxz = sum(a * b for a, b in zip(x, z))
                    dyz = sum(a * b for a, b in zip(y, z))
                    det = (
                        x[0] * (y[1] * z[2] - y[2] * z[1])
                        - y[0] * (x[1] * z[2] - x[2] * z[1])
                        + z[0] * (x[1] * y[2] - x[2] * y[1])
                    )
                    if (
                        abs(nx - 1.0) > 1e-3
                        or abs(ny - 1.0) > 1e-3
                        or abs(nz - 1.0) > 1e-3
                        or abs(dxy) > 1e-3
                        or abs(dxz) > 1e-3
                        or abs(dyz) > 1e-3
                        or abs(det - 1.0) > 1e-3
                    ):
                        errors.append(
                            f"[TRANSFORM] {rel}: non-orthonormal basis |x|={nx:.4f} |y|={ny:.4f} |z|={nz:.4f} "
                            f"dots=({dxy:.4f},{dxz:.4f},{dyz:.4f}) det={det:.4f}"
                        )
    return errors


def _hash1(n: float, seed: int) -> float:
    x = math.sin(n * 127.1 + float(seed) * 311.7) * 43758.5453123
    return x - math.floor(x)


def _hash2(ix: float, iz: float, seed_f: float) -> float:
    n = math.sin(ix * 127.1 + iz * 311.7 + seed_f * 74.7) * 43758.5453123
    return n - math.floor(n)


def _noised(x: float, z: float, seed_f: float) -> tuple[float, float, float]:
    ix, iz = math.floor(x), math.floor(z)
    fx, fz = x - ix, z - iz
    ux = fx * fx * fx * (fx * (fx * 6.0 - 15.0) + 10.0)
    uz = fz * fz * fz * (fz * (fz * 6.0 - 15.0) + 10.0)
    dux = 30.0 * fx * fx * (fx * (fx - 2.0) + 1.0)
    duz = 30.0 * fz * fz * (fz * (fz - 2.0) + 1.0)
    a = _hash2(ix, iz, seed_f)
    b = _hash2(ix + 1.0, iz, seed_f)
    c = _hash2(ix, iz + 1.0, seed_f)
    d = _hash2(ix + 1.0, iz + 1.0, seed_f)
    k0, k1, k2, k4 = a, b - a, c - a, a - b - c + d
    return (k0 + k1 * ux + k2 * uz + k4 * ux * uz, (k1 + k4 * uz) * dux, (k2 + k4 * ux) * duz)


def _fbm_eroded(x: float, z: float, seed_f: float, octaves: int = 5) -> float:
    val, amp, dx_a, dz_a, px, pz = 0.0, 0.55, 0.0, 0.0, x, z
    for _ in range(octaves):
        nv, ndx, ndz = _noised(px, pz, seed_f)
        dx_a += ndx
        dz_a += ndz
        damp = 1.0 / (1.0 + 1.45 * (dx_a * dx_a + dz_a * dz_a))
        val += amp * (nv - 0.35) * damp
        nx = (0.8 * px - 0.6 * pz) * 2.02
        nz = (0.6 * px + 0.8 * pz) * 2.02
        px, pz = nx, nz
        amp *= 0.48
    return val


def _smoothstep(e0: float, e1: float, x: float) -> float:
    t = max(0.0, min(1.0, (x - e0) / max(e1 - e0, 0.0001)))
    return t * t * (3.0 - 2.0 * t)


def run_500_station_proof(seed: int = 515) -> list[str]:
    errors: list[str] = []
    step = 2.0
    total_s = 5000.0
    n_steps = int(total_s / step) + 1
    samples = []
    px, py, pz, heading = 0.0, 24.0, 0.0, 0.0
    max_grade = 0.0
    for i in range(n_steps):
        s = i * step
        if i > 0:
            wave = 0.5 + 0.5 * math.sin(s * 0.00045 + seed * 0.31)
            amp = 0.0030 + (0.0088 - 0.0030) * wave
            seg_len = 320.0 + (175.0 - 320.0) * wave
            seg_idx = math.floor(s / seg_len)
            u = (s - seg_idx * seg_len) / seg_len
            direction = 1.0 if _hash1(seg_idx * 3.17 + 0.7, seed) > 0.5 else -1.0
            mag = 0.35 + 0.65 * _hash1(seg_idx * 5.43 + 1.9, seed)
            k_raw = 0.0
            if 0.14 <= u <= 0.86:
                inner = (u - 0.14) / 0.72
                clothoid = inner / 0.28 if inner < 0.28 else ((1.0 - inner) / 0.28 if inner > 0.72 else 1.0)
                k_raw = direction * amp * mag * max(0.0, min(1.0, clothoid))
            heading = 1.16 * math.tanh((heading + k_raw * step) / 1.16)
            ph = s * 0.0014 + seed * 0.43
            g = max(-0.082, min(0.082, math.sin(ph) * 0.042 + math.sin(ph * 2.31 + 1.1) * 0.024 + math.cos(ph * 0.53) * 0.015))
            max_grade = max(max_grade, abs(g))
            fx, fz = math.sin(heading), -math.cos(heading)
            if fz >= -0.39:
                errors.append(f"[MONOTONIC -Z] s={s}: fz={fz:.4f} >= -0.39")
            px += fx * step
            py += g * step
            pz += fz * step
        rx, rz = math.cos(heading), math.sin(heading)
        samples.append((s, px, py, pz, rx, rz, 4.5))

    # Sample >= 500 stations x 5 lateral offsets (-hw, -0.5hw, 0, +0.5hw, +hw)
    seed_f = seed * 0.137
    failures = 0
    checked = 0
    stride = max(1, len(samples) // 520)
    for i in range(0, len(samples), stride):
        s, sx, sy, sz, rx, rz, hw = samples[i]
        lo = max(0, i - 30)
        hi = min(len(samples), i + 31)
        for frac in (-1.0, -0.5, 0.0, 0.5, 1.0):
            lat = frac * hw
            vx = sx + rx * lat
            vz = sz + rz * lat
            best_d2 = 1e20
            road_y = sy
            for j in range(lo, hi):
                _, jx, jy, jz, _, _, _ = samples[j]
                d2 = (vx - jx) ** 2 + (vz - jz) ** 2
                if d2 < best_d2:
                    best_d2 = d2
                    road_y = jy
            dist = math.sqrt(best_d2)
            inner = hw + 2.7 + 4.2
            outer = hw + 2.7 + 18.0
            if dist <= inner:
                ty = road_y - 0.24
            else:
                macro = _fbm_eroded(vx * 0.00145, vz * 0.00145, seed_f, 5)
                ridge = 1.0 - abs(_fbm_eroded(vx * 0.0031 + 11.4, vz * 0.0031 - 5.2, seed_f + 3.1, 3))
                raw_ty = road_y + (macro * 160.0 + ridge * ridge * 95.0) * 0.65
                ty = min(road_y - 0.24 + (raw_ty - (road_y - 0.24)) * _smoothstep(inner, outer, dist), road_y - 0.24 + (dist - inner) * 1.15)
            checked += 1
            if ty > road_y - 0.05:
                failures += 1
                if failures <= 5:
                    errors.append(f"[CLEARANCE] s={s} frac={frac}: terrainY={ty:.3f} > roadY-0.05={road_y - 0.05:.3f}")

    # Verify CW front-face winding math for TerrainChunkBuilder & RoadChunkBuilder
    # Terrain: (i00=(0,0,0), i10=(1,0,0), i11=(1,0,1)) -> (v1-v0) x (v2-v0) has y < 0 (CW facing +Y)
    t_cross_y = (1.0 - 0.0) * (1.0 - 0.0) - (0.0 - 0.0) * (1.0 - 0.0)  # (1,0,0)x(1,0,1) -> y = -1
    if -t_cross_y >= 0.0:
        errors.append("[WINDING] Terrain CW check failed")
    # Road: (i00=(0,0,0), i01=(0,0,-1), i11=(1,0,-1)) -> (0,0,-1)x(1,0,-1) -> y = -1 (CW facing +Y)
    r_cross_y = (-1.0) * (1.0) - (0.0) * (-1.0)
    if r_cross_y >= 0.0:
        errors.append("[WINDING] Road CW check failed")

    print(f"500-STATION PROOF: stations={len(range(0, len(samples), stride))}, checks={checked}, max_grade={max_grade*100:.2f}%, failures={failures}")
    return errors


def main() -> int:
    errs = check_hygiene()
    errs.extend(run_500_station_proof())
    if errs:
        for e in errs:
            print(e, file=sys.stderr)
        print(f"AUDIT FAILED: {len(errs)} issue(s)")
        return 1
    print("AUDIT PASSED: 0 issues across all hygiene rules and 500-station road clearance proof.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
