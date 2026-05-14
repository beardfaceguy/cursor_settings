#!/usr/bin/env bash
set -euo pipefail

# Install or uninstall the memory monitor systemd user service.

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
UNIT_DIR="${HOME}/.config/systemd/user"

install() {
    mkdir -p "$UNIT_DIR"
    cp "$SCRIPT_DIR/mem-monitor.service" "$UNIT_DIR/"
    cp "$SCRIPT_DIR/mem-monitor.timer" "$UNIT_DIR/"

    systemctl --user daemon-reload
    systemctl --user enable --now mem-monitor.timer

    echo "Installed and started mem-monitor.timer"
    systemctl --user status mem-monitor.timer --no-pager
}

uninstall() {
    systemctl --user disable --now mem-monitor.timer 2>/dev/null || true
    rm -f "$UNIT_DIR/mem-monitor.service" "$UNIT_DIR/mem-monitor.timer"
    systemctl --user daemon-reload

    echo "Uninstalled mem-monitor"
}

case "${1:-install}" in
    install)   install ;;
    uninstall) uninstall ;;
    *)
        echo "Usage: $(basename "$0") [install|uninstall]" >&2
        exit 1
        ;;
esac
