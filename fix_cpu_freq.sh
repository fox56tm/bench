#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# Lock (or --reset) CPU frequency, C-states, turbo, background timers, and IRQ affinity
# Modeled on Projects/graph_blas_triag_counting/scripts/fix_freq.sh
set -euo pipefail

MODE="lock"
TARGET_FREQ_ARG=""
for arg in "$@"; do
    case "$arg" in
        --reset|-r)
            MODE="reset"
            ;;
        -h|--help)
            echo "Usage: $0 [--reset | <freq_khz>]"
            echo "  Env overrides: CPU_FREQ_KHZ=<khz>  IRQ_AFFINITY=f00  SKIP_SERVICES=0"
            exit 0
            ;;
        *)
            TARGET_FREQ_ARG="$arg"
            ;;
    esac
done

CPU_FREQ_KHZ="${TARGET_FREQ_ARG:-${CPU_FREQ_KHZ:-}}"
IRQ_AFFINITY="${IRQ_AFFINITY:-f00}"
SKIP_SERVICES="${SKIP_SERVICES:-0}"

write_sysfs() {
    local val="$1"
    local path="$2"
    if [ -e "$path" ]; then
        printf '%s\n' "$val" | sudo tee "$path" > /dev/null 2>&1 || true
    fi
}

clamp() {
    local val="$1" lo="$2" hi="$3"
    if [ "$val" -lt "$lo" ]; then
        echo "$lo"
    elif [ "$val" -gt "$hi" ]; then
        echo "$hi"
    else
        echo "$val"
    fi
}

if [ "$MODE" = "reset" ]; then
    for s in /sys/devices/system/cpu/cpu*/cpuidle/state[1-9]*/disable; do
        write_sysfs 0 "$s"
    done
    write_sysfs 0 /sys/devices/system/cpu/intel_pstate/no_turbo
    write_sysfs 1 /sys/devices/system/cpu/cpufreq/boost

    for cpu_dir in /sys/devices/system/cpu/cpu[0-9]*/cpufreq; do
        [ -d "$cpu_dir" ] || continue
        lo="$(cat "$cpu_dir/cpuinfo_min_freq")"
        hi="$(cat "$cpu_dir/cpuinfo_max_freq")"
        write_sysfs powersave "$cpu_dir/scaling_governor"
        write_sysfs balance_performance "$cpu_dir/energy_performance_preference"
        write_sysfs "$lo" "$cpu_dir/scaling_min_freq"
        write_sysfs "$hi" "$cpu_dir/scaling_max_freq"
    done
    echo "CPU settings restored to defaults (powersave, C-states & turbo enabled)."
    exit 0
fi

sudo -v

if [ "$SKIP_SERVICES" != "1" ]; then
    for unit in \
        unattended-upgrades \
        bluetooth \
        sysstat-collect.timer \
        apt-daily-upgrade.timer \
        fwupd-refresh.timer \
        anacron.timer \
        systemd-tmpfiles-clean.timer \
        update-notifier-download.timer; do
        sudo systemctl stop "$unit" >/dev/null 2>&1 || true
    done
fi

# Disable deep C-states
for s in /sys/devices/system/cpu/cpu*/cpuidle/state[1-9]*/disable; do
    write_sysfs 1 "$s"
done

# Disable Turbo Boost by default when locking to base frequency; enable if explicit CPU_FREQ_KHZ is given
if [ -n "$CPU_FREQ_KHZ" ]; then
    write_sysfs 0 /sys/devices/system/cpu/intel_pstate/no_turbo
    write_sysfs 1 /sys/devices/system/cpu/cpufreq/boost
else
    write_sysfs 1 /sys/devices/system/cpu/intel_pstate/no_turbo
    write_sysfs 0 /sys/devices/system/cpu/cpufreq/boost
fi

# Lock scaling governor and min/max frequency per CPU
for cpu_dir in /sys/devices/system/cpu/cpu[0-9]*/cpufreq; do
    [ -d "$cpu_dir" ] || continue
    lo="$(cat "$cpu_dir/cpuinfo_min_freq")"
    hi="$(cat "$cpu_dir/cpuinfo_max_freq")"

    if [ -n "$CPU_FREQ_KHZ" ]; then
        target="$CPU_FREQ_KHZ"
    elif [ -r "$cpu_dir/base_frequency" ]; then
        target="$(cat "$cpu_dir/base_frequency")"
    else
        target="$hi"
    fi
    target="$(clamp "$target" "$lo" "$hi")"

    if grep -qw performance "$cpu_dir/scaling_available_governors" 2>/dev/null; then
        write_sysfs performance "$cpu_dir/scaling_governor"
    fi
    write_sysfs performance "$cpu_dir/energy_performance_preference"

    # Widen bounds first, then lock min = max = target
    write_sysfs "$lo" "$cpu_dir/scaling_min_freq"
    write_sysfs "$hi" "$cpu_dir/scaling_max_freq"
    write_sysfs "$target" "$cpu_dir/scaling_max_freq"
    write_sysfs "$target" "$cpu_dir/scaling_min_freq"
done

# Keep battery charging thresholds stable (Huawei MateBook sysfs, if present)
if [ -e /sys/devices/platform/huawei-wmi/charge_control_thresholds ]; then
    write_sysfs "85 90" /sys/devices/platform/huawei-wmi/charge_control_thresholds
fi

# Move interrupts to E-cores
for irq_aff in /proc/irq/*/smp_affinity; do
    printf '%s\n' "$IRQ_AFFINITY" | sudo tee "$irq_aff" > /dev/null 2>&1 || true
done

echo "CPU frequency locked:"
echo "  cpu0 governor=$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor 2>/dev/null || echo n/a) min=$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_min_freq 2>/dev/null || echo n/a) kHz max=$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_max_freq 2>/dev/null || echo n/a) kHz no_turbo=$(cat /sys/devices/system/cpu/intel_pstate/no_turbo 2>/dev/null || echo n/a)"
