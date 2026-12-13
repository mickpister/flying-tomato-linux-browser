#!/usr/bin/env bash
# One-click Debian/Ubuntu Linux installer for DINS Debian Linux Browser (v0.01).
# Installs dependencies, registers CLI command `dins-browser`, and installs the desktop entry
# with the Flying Tomato Rebel Mascot icon. Supports `--headless-crawler` to skip desktop shortcuts.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
HEADLESS=0

for arg in "$@"; do
  case "$arg" in
    --headless|--headless-crawler) HEADLESS=1 ;;
  esac
done

echo "=== Installing DINS Debian Linux Browser v0.01 ==="
if ! command -v node >/dev/null 2>&1; then
  echo "Error: Node.js >= 22.6.0 is required on Debian/Ubuntu." >&2
  exit 1
fi

NODE_MAJOR="$(node -p 'Number(process.versions.node.split(".")[0])')"
if [ "$NODE_MAJOR" -lt 22 ]; then
  echo "Error: Node.js >= 22.6.0 required for OpenSSL 3.5+ X25519MLKEM768 support (found $(node -v))." >&2
  exit 1
fi

cd "$APP_DIR"
npm install --omit=dev --no-audit --no-fund
chmod +x "$APP_DIR/debian/launch-browser.sh" "$APP_DIR/debian/install-browser.sh" "$APP_DIR/debian/build-deb.sh"

mkdir -p "$HOME/.local/bin"
ln -sf "$APP_DIR/debian/launch-browser.sh" "$HOME/.local/bin/dins-browser"

if [ "$HEADLESS" -eq 0 ]; then
  mkdir -p "$HOME/.local/share/applications" "$HOME/.local/share/icons/hicolor/256x256/apps"
  cp "$APP_DIR/ui/logo.png" "$HOME/.local/share/icons/hicolor/256x256/apps/flying-tomato-linux-browser.png"
  cat > "$HOME/.local/share/applications/flying-tomato-linux-browser.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=DINS Debian Linux Browser
GenericName=Flying Tomato Sovereign Browser
Comment=Dual-mode .tomato DINS & Fail-Closed Exit Relay Browser with ZK-Gopher Search (v0.01)
Exec=$HOME/.local/bin/dins-browser
Icon=flying-tomato-linux-browser
Terminal=false
Categories=Network;WebBrowser;Security;
Keywords=DINS;tomato;I2P;garlic;gopher;post-quantum;privacy;
EOF
  echo "Installed desktop launcher: $HOME/.local/share/applications/flying-tomato-linux-browser.desktop"
else
  echo "Headless crawler mode: skipped desktop shortcut registration."
fi

echo "Done! Run 'dins-browser' (Destructive RAM mode), 'dins-browser --persistent', or 'dins-browser --headless-crawler'."
