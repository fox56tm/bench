#!/usr/bin/env python3
"""Compare results_galatic.csv against baseline results.csv (spla OpenCL + SuiteSparse:GraphBLAS)."""

import csv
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


def main():
    gal_path = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("results_galatic.csv")
    base_path = Path(sys.argv[2]) if len(sys.argv) > 2 else Path("results.csv")
    out_md = Path(sys.argv[3]) if len(sys.argv) > 3 else Path("comparison_galatic_vs_spla_gb.md")
    out_csv = Path(sys.argv[4]) if len(sys.argv) > 4 else Path("comparison_galatic_vs_spla_gb.csv")

    if not gal_path.exists():
        print(f"ERROR: {gal_path} not found", file=sys.stderr)
        sys.exit(1)
    if not base_path.exists():
        print(f"ERROR: {base_path} not found", file=sys.stderr)
        sys.exit(1)

    baseline = {}
    with base_path.open("r", encoding="utf-8") as f:
        for row in csv.DictReader(f):
            baseline[(row["graph"], row["semiring"])] = row

    gal_rows = []
    with gal_path.open("r", encoding="utf-8") as f:
        for row in csv.DictReader(f):
            gal_rows.append(row)

    csv_fields = [
        "graph",
        "semiring",
        "galatic_mean_ms",
        "galatic_min_ms",
        "spla_mean_ms",
        "spla_min_ms",
        "gb_mean_ms",
        "gb_min_ms",
        "spla_vs_galatic_mean_x",
        "gb_vs_galatic_mean_x",
        "galatic_nnz_R",
        "baseline_nnz_R",
        "galatic_checksum",
        "baseline_checksum",
        "match",
    ]

    md_lines = [
        "# Сравнение GALATIC (CUDA) vs spla (OpenCL) vs SuiteSparse:GraphBLAS",
        "",
        "| Граф | Полукольцо | GALATIC (mean / min) | spla (mean / min) | GraphBLAS (mean / min) | spla / GALATIC | GB / GALATIC | Совпадение (`nnz` / `checksum`) |",
        "| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :--- |",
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
            b = baseline.get((graph, sr), {})

            g_mean = to_float(g.get("mean_ms"))
            g_min = to_float(g.get("min_ms"))
            s_mean = to_float(b.get("spla_mean_ms"))
            s_min = to_float(b.get("spla_min_ms"))
            gb_mean = to_float(b.get("gb_mean_ms"))
            gb_min = to_float(b.get("gb_min_ms"))

            g_nnz = to_int(g.get("nnz_R"))
            b_nnz = to_int(b.get("spla_nnz_R"))
            g_cs = to_int(g.get("checksum"))
            b_cs = to_int(b.get("spla_checksum"))

            is_match = (
                g_nnz is not None
                and b_nnz is not None
                and g_nnz == b_nnz
                and g_cs is not None
                and b_cs is not None
                and g_cs == b_cs
            )
            if b:
                total += 1
                if is_match:
                    matches += 1

            s_ratio = (s_mean / g_mean) if (s_mean and g_mean) else None
            gb_ratio = (gb_mean / g_mean) if (gb_mean and g_mean) else None

            writer.writerow(
                {
                    "graph": graph,
                    "semiring": sr,
                    "galatic_mean_ms": f"{g_mean:.6f}" if g_mean is not None else "FAILED",
                    "galatic_min_ms": f"{g_min:.6f}" if g_min is not None else "FAILED",
                    "spla_mean_ms": f"{s_mean:.6f}" if s_mean is not None else "",
                    "spla_min_ms": f"{s_min:.6f}" if s_min is not None else "",
                    "gb_mean_ms": f"{gb_mean:.6f}" if gb_mean is not None else "",
                    "gb_min_ms": f"{gb_min:.6f}" if gb_min is not None else "",
                    "spla_vs_galatic_mean_x": f"{s_ratio:.3f}" if s_ratio is not None else "",
                    "gb_vs_galatic_mean_x": f"{gb_ratio:.3f}" if gb_ratio is not None else "",
                    "galatic_nnz_R": g_nnz if g_nnz is not None else "",
                    "baseline_nnz_R": b_nnz if b_nnz is not None else "",
                    "galatic_checksum": g_cs if g_cs is not None else "",
                    "baseline_checksum": b_cs if b_cs is not None else "",
                    "match": str(is_match) if b else "no_baseline",
                }
            )

            g_col = f"**{graph}**" if graph != last_graph else ""
            last_graph = graph
            gal_str = f"{g_mean:.2f} / {g_min:.2f} мс" if g_mean is not None else "FAILED"
            sp_str = f"{s_mean:.2f} / {s_min:.2f} мс" if s_mean is not None else "n/a"
            gb_str = f"{gb_mean:.2f} / {gb_min:.2f} мс" if gb_mean is not None else "n/a"
            sr_str = f"{s_ratio:.2f}×" if s_ratio is not None else "n/a"
            gbr_str = f"{gb_ratio:.2f}×" if gb_ratio is not None else "n/a"
            if not b:
                match_str = "нет baseline"
            elif is_match:
                match_str = f"**Да (100%)** (`{g_nnz:,}` / `{g_cs:,}`)".replace(",", " ")
            else:
                match_str = f"**Нет** (`{g_nnz}` vs `{b_nnz}` / `{g_cs}` vs `{b_cs}`)"

            md_lines.append(
                f"| {g_col} | `{sr}` | {gal_str} | {sp_str} | {gb_str} | {sr_str} | {gbr_str} | {match_str} |"
            )

    md_lines.extend(["", f"- **Совпадение `nnz(R)` и `checksum` с baseline:** {matches}/{total}"])
    out_md.write_text("\n".join(md_lines) + "\n", encoding="utf-8")
    print(f"Comparison written to {out_md} and {out_csv} ({matches}/{total} matched)")


if __name__ == "__main__":
    main()
