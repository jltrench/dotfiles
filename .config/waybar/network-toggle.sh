#!/usr/bin/env bash
set -euo pipefail

STATE_FILE="${XDG_RUNTIME_DIR:-/tmp}/waybar-ip-visible"

toggle() {
  if [[ -f "$STATE_FILE" ]]; then
    rm -f "$STATE_FILE"
  else
    : > "$STATE_FILE"
  fi
}

is_visible() {
  [[ -f "$STATE_FILE" ]]
}

ip_addr() {
  ip -4 route get 1.1.1.1 2>/dev/null | awk '{for (i=1;i<=NF;i++) if ($i=="src") {print $(i+1); exit}}'
}

if [[ "${1:-}" == "--toggle" ]]; then
  toggle
  exit 0
fi

IP="$(ip_addr || true)"
if [[ -z "$IP" ]]; then
  echo "<span color='#252525'>[ </span><span color='#afa193'><b>ip:</b></span><span color='#f6f1ea'> offline</span>"
  exit 0
fi

if is_visible; then
  echo "<span color='#252525'>[ </span><span color='#afa193'><b>ip:</b></span><span color='#f6f1ea'> $IP</span>"
else
  echo "<span color='#252525'>[ </span><span color='#afa193'><b>ip:</b></span><span color='#f6f1ea'> hidden</span>"
fi
