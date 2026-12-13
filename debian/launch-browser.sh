#!/usr/bin/env bash
# Native Debian/Ubuntu Linux launcher for DINS Debian Linux Browser (v0.01).
# Starts the encrypted loopback server (127.0.0.1:8790) and opens an isolated browser window
# (zero host cookies/history in Destructive mode; automatic RAM-burn cleanup on exit).
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
PORT="${TOMATO_BROWSER_PORT:-8790}"
MODE="${TOMATO_BROWSER_MODE:-destructive}"
HEADLESS=0

for arg in "$@"; do
  case "$arg" in
    --persistent) MODE="persistent" ;;
    --destructive) MODE="destructive" ;;
    --headless-crawler) HEADLESS=1 ;;
    --port=*) PORT="${arg#--port=}" ;;
  esac
done

if ! command -v node >/dev/null 2>&1; then
  echo "Error: Node.js >= 22.6.0 is required. Install via Debian/NodeSource and retry." >&2
  exit 1
fi

if [ "$HEADLESS" -eq 1 ]; then
  exec node "$APP_DIR/src/browser-server.mjs" --headless-crawler
fi

TMP_PROFILE="$(mktemp -d /tmp/dins-browser-profile.XXXXXX)"
SERVER_PID=""
cleanup() {
  if [ -n "$SERVER_PID" ] && kill -0 "$SERVER_PID" 2>/dev/null; then
    kill -TERM "$SERVER_PID" 2>/dev/null || true
    wait "$SERVER_PID" 2>/dev/null || true
  fi
  rm -rf "$TMP_PROFILE"
}
trap cleanup EXIT INT TERM

TOMATO_BROWSER_PORT="$PORT" TOMATO_BROWSER_MODE="$MODE" node "$APP_DIR/src/browser-server.mjs" &
SERVER_PID=$!

# Wait up to 8s for loopback server readiness
URL="http://127.0.0.1:${PORT}"
for _ in $(seq 1 40); do
  if curl -fsS "${URL}/api/bootstrap" >/dev/null 2>&1; then
    break
  fi
  sleep 0.2
done

if [ -z "${DISPLAY:-}" ] && [ -z "${WAYLAND_DISPLAY:-}" ]; then
  echo "[DINS Browser] No X11/Wayland display detected; encrypted loopback UI running at ${URL}"
  wait "$SERVER_PID"
  exit 0
fi

# Launch isolated native app window with zero shared host browser profile
if command -v chromium >/dev/null 2>&1; then
  chromium --app="$URL" --user-data-dir="$TMP_PROFILE" --no-first-run --disable-background-networking --disable-sync
elif command -v chromium-browser >/dev/null 2>&1; then
  chromium-browser --app="$URL" --user-data-dir="$TMP_PROFILE" --no-first-run --disable-background-networking --disable-sync
elif command -v google-chrome >/dev/null 2>&1; then
  google-chrome --app="$URL" --user-data-dir="$TMP_PROFILE" --no-first-run --disable-background-networking --disable-sync
elif command -v epiphany >/dev/null 2>&1; then
  epiphany --application-mode --profile="$TMP_PROFILE" "$URL"
elif command -v firefox-esr >/dev/null 2>&1; then
  firefox-esr --new-instance --profile "$TMP_PROFILE" "$URL"
elif command -v firefox >/dev/null 2>&1; then
  firefox --new-instance --profile "$TMP_PROFILE" "$URL"
else
  echo "[DINS Browser] Open ${URL} in your Debian desktop browser."
  wait "$SERVER_PID"
fi
