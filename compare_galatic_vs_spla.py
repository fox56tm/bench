#!/usr/bin/env python3
"""Compare results_galatic.csv (CUDA) against results_spla.csv (OpenCL) on the same GPU."""

import csv
import os
import sys
from pathlib import Path


def to_float(v):
    try:
        return float(v)
    except (TypeError, ValueError):
        return None


def to_int(v):
    try:
        return int(v)
    except (TypeError, ValueError):
        return None


def load_iters(path):
    iters = {}
    if path is None or not path.exists():
        return iters
    with path.open("r", encoding="utf-8") as f:
        for row in csv.DictReader(f):
            key = (row["graph"], row["semiring"])
            it = to_int(row.get("iter"))
            if it is not None:
                iters.setdefault(key, {})[it] = {
                    "nnz": to_int(row.get("nnz_R")),
                    "checksum": to_int(row.get("checksum")),
                    "hash": (row.get("hash") or "").strip().lower(),
                }
    return iters


def main():
    gal_path = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("results_galatic.csv")
    spla_path = Path(sys.argv[2]) if len(sys.argv) > 2 else Path("results_spla.csv")
    out_md = Path(sys.argv[3]) if len(sys.argv) > 3 else Path("comparison_galatic_vs_spla.md")
    out_csv = Path(sys.argv[4]) if len(sys.argv) > 4 else Path("comparison_galatic_vs_spla.csv")
    gal_iters_path = Path(sys.argv[5]) if len(sys.argv) > 5 else None
    spla_iters_path = Path(sys.argv[6]) if len(sys.argv) > 6 else None

    if not gal_path.exists():
        print(f"ERROR: {gal_path} not found", file=sys.stderr)
        sys.exit(1)
    if not spla_path.exists():
        print(f"ERROR: {spla_path} not found", file=sys.stderr)
        sys.exit(1)

    spla_map = {}
    with spla_path.open("r", encoding="utf-8") as f:
        for row in csv.DictReader(f):
            spla_map[(row["graph"], row["semiring"])] = row

    gal_rows = []
    with gal_path.open("r", encoding="utf-8") as f:
        for row in csv.DictReader(f):
            gal_rows.append(row)

    gal_iters_map = load_iters(gal_iters_path)
    spla_iters_map = load_iters(spla_iters_path)
    has_iter_checks = bool(gal_iters_map) and bool(spla_iters_map)

    csv_fields = [
        "graph",
        "semiring",
        "N",
        "nnz_A",
        "galatic_mean_ms",
        "galatic_min_ms",
        "spla_mean_ms",
        "spla_min_ms",
        "spla_vs_galatic_mean_x",
        "spla_vs_galatic_min_x",
        "galatic_nnz_R",
        "spla_nnz_R",
        "galatic_checksum",
        "spla_checksum",
        "galatic_hash",
        "spla_hash",
        "iters_matched",
        "iters_total",
        "failed_iters",
        "match",
    ]

    tile_desc = (
        f"Threads={os.environ.get('THREADS', '256')}, "
        f"BlocksPerMP={os.environ.get('BLOCKS_PER_MP', '1')}, "
        f"NNZPerThread={os.environ.get('NNZ_PER_THREAD', '2')}, "
        f"InputPerThread={os.environ.get('INPUT_PER_THREAD', '4')}, "
        f"RetainPerThread={os.environ.get('RETAIN_PER_THREAD', '2')}, "
        f"MaxChunks={os.environ.get('MAX_CHUNKS', '16')}, "
        f"MaxChunksGen={os.environ.get('MAX_CHUNKS_GEN', '256')}, "
        f"PathOpts={os.environ.get('PATH_OPTIONS', '8')}"
    )

    md_lines = [
        "# Сравнение GALATIC (CUDA) vs spla (OpenCL) на одной GPU",
        "",
        f"- Общий тайл: `{tile_desc}`",
        "",
        "| Граф | Полукольцо | GALATIC (mean / min) | spla OpenCL (mean / min) | spla / GALATIC (`mean`) | spla / GALATIC (`min`) | Совпадение (`nnz` / `checksum` / `hash`) |",
        "| :--- | :--- | :---: | :---: | :---: | :---: | :--- |",
    ]

    last_graph = None
    matches = 0
    total = 0

    with out_csv.open("w", encoding="utf-8", newline="") as f_out:
        writer = csv.DictWriter(f_out, fieldnames=csv_fields)
        writer.writeheader()

        for g in gal_rows:
            graph = g["graph"]
            sr = g["semiring"]
            s = spla_map.get((graph, sr), {})

            g_mean = to_float(g.get("mean_ms"))
            g_min = to_float(g.get("min_ms"))
            s_mean = to_float(s.get("mean_ms"))
            s_min = to_float(s.get("min_ms"))

            g_nnz = to_int(g.get("nnz_R"))
            s_nnz = to_int(s.get("nnz_R"))
            g_cs = to_int(g.get("checksum"))
            s_cs = to_int(s.get("checksum"))
            g_hash = (g.get("hash") or "").strip().lower()
            s_hash = (s.get("hash") or "").strip().lower()

            hash_ok = (not g_hash or not s_hash or g_hash == s_hash)
            final_match = (
                g_nnz is not None
                and s_nnz is not None
                and g_nnz == s_nnz
                and g_cs is not None
                and s_cs is not None
                and g_cs == s_cs
                and hash_ok
            )

            g_it = gal_iters_map.get((graph, sr), {})
            s_it = spla_iters_map.get((graph, sr), {})
            iters_matched = None
            iters_total = None
            failed_iters = []
            if has_iter_checks and (g_it or s_it):
                all_iters = sorted(set(g_it.keys()) | set(s_it.keys()))
                iters_total = len(all_iters)
                iters_matched = 0
                for it in all_iters:
                    gi = g_it.get(it)
                    si = s_it.get(it)
                    if (
                        gi is not None
                        and si is not None
                        and gi["nnz"] is not None
                        and gi["nnz"] == si["nnz"]
                        and gi["checksum"] is not None
                        and gi["checksum"] == si["checksum"]
                        and gi["hash"]
                        and gi["hash"] == si["hash"]
                    ):
                        iters_matched += 1
                    else:
                        failed_iters.append(it)
                is_match = (iters_total > 0 and iters_matched == iters_total and final_match)
            else:
                is_match = final_match

            if s:
                total += 1
                if is_match:
                    matches += 1

            mean_x = (s_mean / g_mean) if (s_mean and g_mean) else None
            min_x = (s_min / g_min) if (s_min and g_min) else None

            writer.writerow(
                {
                    "graph": graph,
                    "semiring": sr,
                    "N": g.get("N") or s.get("N") or "",
                    "nnz_A": g.get("nnz_A") or s.get("nnz_A") or "",
                    "galatic_mean_ms": f"{g_mean:.6f}" if g_mean is not None else "FAILED",
                    "galatic_min_ms": f"{g_min:.6f}" if g_min is not None else "FAILED",
                    "spla_mean_ms": f"{s_mean:.6f}" if s_mean is not None else "FAILED",
                    "spla_min_ms": f"{s_min:.6f}" if s_min is not None else "FAILED",
                    "spla_vs_galatic_mean_x": f"{mean_x:.3f}" if mean_x is not None else "",
                    "spla_vs_galatic_min_x": f"{min_x:.3f}" if min_x is not None else "",
                    "galatic_nnz_R": g_nnz if g_nnz is not None else "",
                    "spla_nnz_R": s_nnz if s_nnz is not None else "",
                    "galatic_checksum": g_cs if g_cs is not None else "",
                    "spla_checksum": s_cs if s_cs is not None else "",
                    "galatic_hash": g_hash,
                    "spla_hash": s_hash,
                    "iters_matched": iters_matched if iters_matched is not None else "",
                    "iters_total": iters_total if iters_total is not None else "",
                    "failed_iters": " ".join(str(x) for x in failed_iters),
                    "match": str(is_match) if s else "no_spla",
                }
            )

            g_col = f"**{graph}**" if graph != last_graph else ""
            last_graph = graph
            gal_str = f"{g_mean:.2f} / {g_min:.2f} мс" if g_mean is not None else "FAILED"
            sp_str = f"{s_mean:.2f} / {s_min:.2f} мс" if s_mean is not None else "FAILED"
            mx_str = f"{mean_x:.2f}×" if mean_x is not None else "n/a"
            mn_str = f"{min_x:.2f}×" if min_x is not None else "n/a"
            if not s:
                match_str = "нет spla"
            elif iters_total is not None:
                if is_match:
                    match_str = f"**Да ({iters_matched}/{iters_total})** (`{g_nnz:,}` / `{g_cs:,}`)".replace(",", " ")
                else:
                    fail_preview = ",".join(str(x) for x in failed_iters[:5])
                    if len(failed_iters) > 5:
                        fail_preview += ",..."
                    match_str = f"**Нет ({iters_matched}/{iters_total}, fail: [{fail_preview}])**"
            elif is_match:
                match_str = f"**Да (100%)** (`{g_nnz:,}` / `{g_cs:,}`)".replace(",", " ")
            else:
                match_str = f"**Нет** (`{g_nnz}` vs `{s_nnz}` / `{g_cs}` vs `{s_cs}`)"

            md_lines.append(
                f"| {g_col} | `{sr}` | {gal_str} | {sp_str} | {mx_str} | {mn_str} | {match_str} |"
            )

    md_lines.extend(["", f"- **Совпадение `nnz(R)` и `checksum` (GALATIC vs spla):** {matches}/{total}"])
    out_md.write_text("\n".join(md_lines) + "\n", encoding="utf-8")
    print(f"Comparison written to {out_md} and {out_csv} ({matches}/{total} matched)")


if __name__ == "__main__":
    main()
