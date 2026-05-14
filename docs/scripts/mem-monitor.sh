#!/usr/bin/env bash
set -euo pipefail

# Memory usage monitor with KDE desktop notifications.
# Sends a warning via notify-send when RAM usage exceeds a configurable
# threshold. Uses a cooldown file to avoid notification spam.

THRESHOLD="${MEM_MONITOR_THRESHOLD:-80}"
COOLDOWN_SECS="${MEM_MONITOR_COOLDOWN:-300}"
COOLDOWN_FILE="${XDG_RUNTIME_DIR:-/tmp}/mem-monitor-last-notify"
TOP_N="${MEM_MONITOR_TOP_N:-5}"

usage() {
    cat <<EOF
Usage: $(basename "$0") [OPTIONS]

Options:
  -t, --threshold PCT   Notify when usage >= PCT (default: 80)
  -c, --cooldown SECS   Min seconds between notifications (default: 300)
  -n, --top N           Show top N memory consumers in notification (default: 5)
  -h, --help            Show this help
EOF
    exit 0
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        -t|--threshold) THRESHOLD="$2"; shift 2 ;;
        -c|--cooldown)  COOLDOWN_SECS="$2"; shift 2 ;;
        -n|--top)       TOP_N="$2"; shift 2 ;;
        -h|--help)      usage ;;
        *) echo "Unknown option: $1" >&2; exit 1 ;;
    esac
done

read_mem() {
    awk '/^MemTotal:/ {total=$2} /^MemAvailable:/ {avail=$2} END {
        used = total - avail
        pct = (used / total) * 100
        printf "%d %d %d %.1f\n", total, used, avail, pct
    }' /proc/meminfo
}

within_cooldown() {
    [[ -f "$COOLDOWN_FILE" ]] || return 1
    local last now elapsed
    last=$(cat "$COOLDOWN_FILE")
    now=$(date +%s)
    elapsed=$(( now - last ))
    (( elapsed < COOLDOWN_SECS ))
}

mark_notified() {
    date +%s > "$COOLDOWN_FILE"
}

top_consumers() {
    ps --no-headers -eo rss,comm --sort=-rss | head -n "$TOP_N" | awk '{
        mb = $1 / 1024
        printf "  %6.0f MB  %s\n", mb, $2
    }'
}

read -r total_kb used_kb avail_kb pct <<< "$(read_mem)"

if (( $(echo "$pct >= $THRESHOLD" | bc -l) )); then
    if within_cooldown; then
        exit 0
    fi

    used_gb=$(awk "BEGIN { printf \"%.1f\", $used_kb / 1048576 }")
    total_gb=$(awk "BEGIN { printf \"%.1f\", $total_kb / 1048576 }")
    avail_gb=$(awk "BEGIN { printf \"%.1f\", $avail_kb / 1048576 }")

    body="Using ${used_gb} GB of ${total_gb} GB (${pct}%)\n"
    body+="Available: ${avail_gb} GB\n\n"
    body+="Top consumers:\n$(top_consumers)"

    notify-send \
        --urgency=critical \
        --app-name="Memory Monitor" \
        --icon=dialog-warning \
        "Memory Usage: ${pct}%" \
        "$body"

    mark_notified
fi
