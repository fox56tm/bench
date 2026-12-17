#!/usr/bin/env python3
import argparse
import csv
import json
import math
import os
import statistics
from collections import defaultdict
from pathlib import Path


def percentile(sorted_vals, p):
    if not sorted_vals:
        return 0.0
    if len(sorted_vals) == 1:
        return sorted_vals[0]
    k = (len(sorted_vals) - 1) * (p / 100.0)
    f = math.floor(k)
    c = math.ceil(k)
    if f == c:
        return sorted_vals[int(k)]
    return sorted_vals[f] * (c - k) + sorted_vals[c] * (k - f)


def fmt_dims(d0, d1, d2):
    if d0 == 0 and d1 == 0 and d2 == 0:
        return "NULL"
    dims = [str(d0)]
    if d1 != 0 or d2 != 0:
        dims.append(str(d1))
    if d2 != 0:
        dims.append(str(d2))
    return "x".join(dims)


def parse_run(run_dir: Path):
    csv_path = run_dir / "raw_profile.csv"
    meta_path = run_dir / "profile_meta.json"
    if not csv_path.exists() or not meta_path.exists():
        return None

    with open(meta_path, "r", encoding="utf-8") as f:
        meta = json.load(f)

    rows = []
    with open(csv_path, "r", encoding="utf-8") as f:
        reader = csv.DictReader(f)
        for r in reader:
            rows.append({
                "iter": int(r["iter"]),
                "type": r["type"],
                "name": r["name"],
                "exec_us": float(r["exec_us"]),
                "queue_delay_us": float(r["queue_delay_us"]),
                "submit_delay_us": float(r["submit_delay_us"]),
                "t_queued": int(r["t_queued"]),
                "t_submit": int(r["t_submit"]),
                "t_start": int(r["t_start"]),
                "t_end": int(r["t_end"]),
                "gws": (int(r["gws0"]), int(r["gws1"]), int(r["gws2"])),
                "lws": (int(r["lws0"]), int(r["lws1"]), int(r["lws2"])),
                "bytes": int(r["bytes"]),
            })

    kernels = [r for r in rows if r["type"] == "KERNEL"]
    transfers = [r for r in rows if r["type"] in ("H2D", "D2H", "D2D")]

    total_gpu_us = sum(r["exec_us"] for r in kernels)
    total_xfer_us = sum(r["exec_us"] for r in transfers)
    total_delay_us = sum(r["queue_delay_us"] + r["submit_delay_us"] for r in rows)

    wall_ms = float(meta.get("wall_clock_ms", 0.0))
    measured_iters = max(1, int(meta.get("measured_iters", 1)))
    wall_per_iter_ms = wall_ms / measured_iters
    total_gpu_ms = total_gpu_us / 1000.0
    total_xfer_ms = total_xfer_us / 1000.0
    total_delay_ms = total_delay_us / 1000.0

    # Group kernels by (name, gws, lws)
    k_groups = defaultdict(list)
    for r in kernels:
        k_groups[(r["name"], r["gws"], r["lws"])].append(r)

    kernel_stats = []
    for (name, gws, lws), grp in k_groups.items():
        execs = sorted(r["exec_us"] for r in grp)
        delays = [r["queue_delay_us"] + r["submit_delay_us"] for r in grp]
        tot_ms = sum(execs) / 1000.0
        avg_us = statistics.mean(execs)
        med_us = statistics.median(execs)
        p95_us = percentile(execs, 95)
        min_us = execs[0]
        max_us = execs[-1]
        std_us = statistics.stdev(execs) if len(execs) > 1 else 0.0
        avg_del = statistics.mean(delays)
        pct_gpu = (sum(execs) / total_gpu_us * 100.0) if total_gpu_us > 0 else 0.0
        kernel_stats.append({
            "name": name,
            "calls": len(grp),
            "total_ms": tot_ms,
            "pct_gpu": pct_gpu,
            "avg_us": avg_us,
            "median_us": med_us,
            "p95_us": p95_us,
            "min_us": min_us,
            "max_us": max_us,
            "stddev_us": std_us,
            "avg_delay_us": avg_del,
            "gws": gws,
            "lws": lws,
        })
    kernel_stats.sort(key=lambda x: x["total_ms"], reverse=True)

    # Group transfers by type
    xfer_stats = []
    for op_type in ("H2D", "D2H", "D2D"):
        grp = [r for r in transfers if r["type"] == op_type]
        if not grp:
            xfer_stats.append({
                "type": op_type, "calls": 0, "total_mb": 0.0,
                "total_ms": 0.0, "avg_us": 0.0, "bw_gbs": 0.0
            })
            continue
        tot_bytes = sum(r["bytes"] for r in grp)
        tot_us = sum(r["exec_us"] for r in grp)
        avg_us = tot_us / len(grp)
        bw_gbs = (tot_bytes / (tot_us * 1e-6) / 1e9) if tot_us > 0 else 0.0
        xfer_stats.append({
            "type": op_type,
            "calls": len(grp),
            "total_mb": tot_bytes / (1024.0 * 1024.0),
            "total_ms": tot_us / 1000.0,
            "avg_us": avg_us,
            "bw_gbs": bw_gbs,
        })

    res_map = {kr["name"]: kr for kr in meta.get("kernel_resources", [])}

    # Automated Bottleneck Flags
    flags = []
    if kernel_stats:
        top3 = kernel_stats[:3]
        top3_pct = sum(k["pct_gpu"] for k in top3)
        if top3_pct > 50.0:
            names = ", ".join(f"`{k['name']}` ({k['pct_gpu']:.1f}%)" for k in top3)
            flags.append(f"**Top-3 Heavy Kernels (>50% GPU time):** {names} account for **{top3_pct:.1f}%** of total GPU kernel time.")

    if wall_ms > 0 and (total_xfer_ms / wall_ms) > 0.20:
        flags.append(f"**Transfer Bottleneck (>20% wall-clock):** Memory transfers take {total_xfer_ms:.3f} ms ({total_xfer_ms / wall_ms * 100.0:.1f}% of wall-clock).")

    for kr in meta.get("kernel_resources", []):
        if kr.get("private_mem_size", 0) > 0:
            flags.append(f"**Register Spilling Risk:** `{kr['name']}` uses {kr['private_mem_size']} B of private memory.")

    seen_lws_warn = set()
    for k in kernel_stats:
        kr = res_map.get(k["name"])
        lws0 = k["lws"][0]
        if lws0 == 0:
            key = (k["name"], "NULL")
            if key not in seen_lws_warn:
                seen_lws_warn.add(key)
                flags.append(f"**Unspecified LWS (`NULL`):** `{k['name']}` launched with `LWS = NULL`.")
        elif kr and kr.get("pref_wg_multiple", 0) > 0 and (lws0 % kr["pref_wg_multiple"] != 0):
            key = (k["name"], lws0)
            if key not in seen_lws_warn:
                seen_lws_warn.add(key)
                flags.append(f"**Suboptimal LWS Multiple:** `{k['name']}` LWS[0]={lws0} is not a multiple of preferred WG multiple ({kr['pref_wg_multiple']}).")

        if k["avg_us"] > 0 and k["avg_delay_us"] > 0.30 * k["avg_us"]:
            flags.append(f"**High Launch/Queue Delay (>30% exec):** `{k['name']}` (GWS={fmt_dims(*k['gws'])}, LWS={fmt_dims(*k['lws'])}) avg delay {k['avg_delay_us']:.1f} us vs exec {k['avg_us']:.1f} us.")

        if k["avg_us"] > 0 and k["calls"] > 1 and (k["stddev_us"] / k["avg_us"]) > 0.15:
            flags.append(f"**High Timing Variance (StdDev/Avg > 0.15):** `{k['name']}` (GWS={fmt_dims(*k['gws'])}) CV = {k['stddev_us'] / k['avg_us']:.2f} (StdDev={k['stddev_us']:.1f} us, Avg={k['avg_us']:.1f} us).")

    return {
        "meta": meta,
        "wall_ms": wall_ms,
        "wall_per_iter_ms": wall_per_iter_ms,
        "measured_iters": measured_iters,
        "total_gpu_ms": total_gpu_ms,
        "total_xfer_ms": total_xfer_ms,
        "total_delay_ms": total_delay_ms,
        "kernel_stats": kernel_stats,
        "xfer_stats": xfer_stats,
        "flags": flags,
        "total_events": len(rows),
    }


def render_run_section(title, data):
    meta = data["meta"]
    env = meta.get("env", {})
    wall_ms = data["wall_ms"]
    gpu_pct = (data["total_gpu_ms"] / wall_ms * 100.0) if wall_ms > 0 else 0.0
    xfer_pct = (data["total_xfer_ms"] / wall_ms * 100.0) if wall_ms > 0 else 0.0

    lines = []
    lines.append(f"## {title}")
    lines.append("")
    lines.append("### 1. Environment")
    lines.append(f"- **Platform:** {env.get('platform_name', '')} ({env.get('platform_version', '').strip()})")
    lines.append(f"- **Device:** {env.get('device_name', '')} ({env.get('device_version', '').strip()})")
    lines.append(f"- **Driver:** {env.get('driver_version', '')}")
    lines.append(f"- **Compute Units / Clock:** {env.get('compute_units', 0)} CUs @ {env.get('clock_mhz', 0)} MHz")
    lines.append(f"- **Memory (Global / Local):** {env.get('global_mem_bytes', 0) / (1024**3):.2f} GiB / {env.get('local_mem_bytes', 0) / 1024:.1f} KiB")
    lines.append(f"- **Iterations (Warmup / Measured):** {meta.get('warmup_iters', 0)} / {data['measured_iters']}")
    lines.append(f"- **Event Integrity:** {data['total_events']} events recorded, {meta.get('skipped_events', 0)} skipped, {meta.get('negative_durations', 0)} negative durations")
    lines.append("")

    lines.append("### 2. Summary")
    lines.append(f"- **Wall-clock time (total / per iter):** {wall_ms:.3f} ms / **{data['wall_per_iter_ms']:.3f} ms**")
    lines.append(f"- **Total GPU kernels time:** {data['total_gpu_ms']:.3f} ms (**{gpu_pct:.2f}%** of wall-clock)")
    lines.append(f"- **Total memory transfers (H2D+D2H+D2D):** {data['total_xfer_ms']:.3f} ms (**{xfer_pct:.2f}%** of wall-clock)")
    lines.append(f"- **Total queue overhead (`queue_delay + submit_delay`):** {data['total_delay_ms']:.3f} ms")
    lines.append("")

    lines.append("### 3. Kernels Breakdown")
    lines.append("| Kernel | Calls | Total (ms) | % GPU | Avg (us) | Median (us) | P95 (us) | Min (us) | Max (us) | StdDev (us) | Avg Delay (us) | GWS | LWS |")
    lines.append("| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- | --- |")
    for k in data["kernel_stats"]:
        lines.append(
            f"| `{k['name']}` | {k['calls']} | {k['total_ms']:.3f} | {k['pct_gpu']:.2f}% | "
            f"{k['avg_us']:.2f} | {k['median_us']:.2f} | {k['p95_us']:.2f} | {k['min_us']:.2f} | "
            f"{k['max_us']:.2f} | {k['stddev_us']:.2f} | {k['avg_delay_us']:.2f} | "
            f"{fmt_dims(*k['gws'])} | {fmt_dims(*k['lws'])} |"
        )
    lines.append("")

    lines.append("### 4. Memory Transfers")
    lines.append("| Operation | Calls | Total Bytes (MB) | Total (ms) | Avg (us) | Effective BW (GB/s) |")
    lines.append("| --- | ---: | ---: | ---: | ---: | ---: |")
    for x in data["xfer_stats"]:
        lines.append(
            f"| {x['type']} | {x['calls']} | {x['total_mb']:.4f} | {x['total_ms']:.3f} | {x['avg_us']:.2f} | {x['bw_gbs']:.2f} |"
        )
    lines.append("")

    lines.append("### 5. Kernel Resources")
    lines.append("| Kernel | Max WG Size | Pref WG Multiple | Local Mem (B) | Private Mem (B) |")
    lines.append("| --- | ---: | ---: | ---: | ---: |")
    for kr in sorted(meta.get("kernel_resources", []), key=lambda r: r["name"]):
        lines.append(
            f"| `{kr['name']}` | {kr['max_wg_size']} | {kr['pref_wg_multiple']} | {kr['local_mem_size']} | {kr['private_mem_size']} |"
        )
    lines.append("")

    lines.append("### 6. Automated Bottleneck Flags")
    if data["flags"]:
        for fl in data["flags"]:
            lines.append(f"- {fl}")
    else:
        lines.append("- No bottleneck flags triggered.")
    lines.append("")
    return "\n".join(lines)


def main():
    script_dir = Path(__file__).resolve().parent
    parser = argparse.ArgumentParser(description="Generate OpenCL mxm profiling report.")
    parser.add_argument("--data-dir", type=Path, default=script_dir / "profile_data")
    parser.add_argument("--output", type=Path, default=script_dir / "mxm_report_report.md")
    args = parser.parse_args()

    runs = []
    if (args.data_dir / "raw_profile.csv").exists():
        d = parse_run(args.data_dir)
        if d:
            runs.append((d["meta"].get("label") or args.data_dir.name, d))
    else:
        for graph_dir in sorted(args.data_dir.iterdir()):
            if not graph_dir.is_dir() or graph_dir.name == "test":
                continue
            for semi_dir in sorted(graph_dir.iterdir()):
                if not semi_dir.is_dir():
                    continue
                d = parse_run(semi_dir)
                if d:
                    label = d["meta"].get("label") or f"{graph_dir.name}/{semi_dir.name}"
                    runs.append((label, d))

    if not runs:
        raise SystemExit(f"No profile data found under {args.data_dir}")

    out_lines = [
        "# OpenCL `mxm` Profiling Report (`spla`)",
        "",
        "## Overview",
        "",
        "| Run | Wall-Clock / iter (ms) | GPU Kernels (ms) | % Wall | Transfers (ms) | % Wall | Top Kernel |",
        "| --- | ---: | ---: | ---: | ---: | ---: | --- |",
    ]
    for label, d in runs:
        wall = d["wall_ms"]
        gpu_pct = (d["total_gpu_ms"] / wall * 100.0) if wall > 0 else 0.0
        xfer_pct = (d["total_xfer_ms"] / wall * 100.0) if wall > 0 else 0.0
        top_k = f"`{d['kernel_stats'][0]['name']}` ({d['kernel_stats'][0]['pct_gpu']:.1f}%)" if d["kernel_stats"] else "-"
        out_lines.append(
            f"| {label} | {d['wall_per_iter_ms']:.3f} | {d['total_gpu_ms']:.3f} | {gpu_pct:.1f}% | "
            f"{d['total_xfer_ms']:.3f} | {xfer_pct:.1f}% | {top_k} |"
        )
    out_lines.append("")

    for label, d in runs:
        out_lines.append(render_run_section(label, d))

    args.output.write_text("\n".join(out_lines), encoding="utf-8")
    print(f"Report written to {args.output}")


if __name__ == "__main__":
    main()
