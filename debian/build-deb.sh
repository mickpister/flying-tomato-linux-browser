#!/usr/bin/env bash
# Builds a native Debian package `flying-tomato-linux-browser_0.01_all.deb` via dpkg-deb.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
PKG="flying-tomato-linux-browser"
VER="0.01"
STAGE="$(mktemp -d /tmp/deb-stage.XXXXXX)"
trap 'rm -rf "$STAGE"' EXIT

mkdir -p "$STAGE/DEBIAN" "$STAGE/opt/$PKG" "$STAGE/usr/local/bin" "$STAGE/usr/share/applications" "$STAGE/usr/share/icons/hicolor/256x256/apps"

cp -r "$APP_DIR/core" "$APP_DIR/src" "$APP_DIR/ui" "$APP_DIR/debian" "$APP_DIR/whitepaper" "$APP_DIR/package.json" "$APP_DIR/package-lock.json" "$STAGE/opt/$PKG/"
if [ -d "$APP_DIR/node_modules" ]; then
  cp -r "$APP_DIR/node_modules" "$STAGE/opt/$PKG/"
fi
chmod 755 "$STAGE/opt/$PKG/debian/launch-browser.sh" "$STAGE/opt/$PKG/debian/install-browser.sh"
ln -sf "/opt/$PKG/debian/launch-browser.sh" "$STAGE/usr/local/bin/dins-browser"
cp "$APP_DIR/ui/logo.png" "$STAGE/usr/share/icons/hicolor/256x256/apps/$PKG.png"

cat > "$STAGE/usr/share/applications/$PKG.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=DINS Debian Linux Browser
GenericName=Flying Tomato Sovereign Browser
Comment=Dual-mode .tomato DINS & Fail-Closed Exit Relay Browser with ZK-Gopher Search (v0.01)
Exec=/usr/local/bin/dins-browser
Icon=flying-tomato-linux-browser
Terminal=false
Categories=Network;WebBrowser;Security;
EOF

cat > "$STAGE/DEBIAN/control" <<EOF
Package: $PKG
Version: $VER
Section: net
Priority: optional
Architecture: all
Depends: nodejs (>= 22.6.0)
Maintainer: Flying Tomato Engineering Collective <rebel@rebel.tomato>
Description: Flying Tomato v0.01 DINS Debian Linux Browser
 Dual-mode sovereign browser resolving .tomato Decentralized Identity Naming
 System (DINS) domains over I2P garlic routing and fail-closed Exit Relay
 clearnet websites with live TLS X25519MLKEM768 certificate inspection,
 Android-compatible 24-word entropy ceremony, and embedded ZK-Gopher search.
EOF

OUT_DEB="$APP_DIR/${PKG}_${VER}_all.deb"
dpkg-deb --build --root-owner-group "$STAGE" "$OUT_DEB"
echo "Built Debian package: $OUT_DEB"
