#!/usr/bin/env bash
#
# Midnight Channel — build & deploy to Osmar's iPhone 17 Pro Max.
# Watch app syncs to Apple Watch automatically over Bluetooth after install.
#
# Usage:
#   ./scripts/deploy.sh        # build → install → launch
#   ./scripts/deploy.sh --list # list connected devices and exit
#
set -euo pipefail

# ---- config ----------------------------------------------------------------
SCHEME="MidnightChannel"
PROJECT="MidnightChannel.xcodeproj"
BUNDLE_ID="com.osmarbetancourt.midnightchannel"
# Osmar's iPhone 17 Pro Max — hardcoded, never deploy elsewhere
DEVICE_ID="1FB1E545-EABB-5E0C-B76A-48FDE4216324"

cd "$(dirname "$0")/.."

# ---- colors ----------------------------------------------------------------
b()    { printf "\033[1m%s\033[0m\n" "$1"; }
ok()   { printf "\033[32m✓ %s\033[0m\n" "$1"; }
warn() { printf "\033[33m⚠ %s\033[0m\n" "$1"; }
err()  { printf "\033[31m✗ %s\033[0m\n" "$1" >&2; }

# ---- list mode -------------------------------------------------------------
if [[ "${1:-}" == "--list" ]]; then
  b "Connected devices:"
  xcrun devicectl list devices 2>/dev/null | grep -E "iPhone|iPad" || echo "  none found"
  exit 0
fi

ok "Targeting: Osmar's iPhone 17 Pro Max ($DEVICE_ID)"

# ---- generate xcode project ------------------------------------------------
b "Generating Xcode project..."
xcodegen generate --spec project.yml
ok "Project generated."

# ---- build -----------------------------------------------------------------
b "Building $SCHEME for device $DEVICE_ID..."
xcodebuild \
  -project "$PROJECT" \
  -scheme "$SCHEME" \
  -destination "id=$DEVICE_ID" \
  -allowProvisioningUpdates \
  -configuration Debug build 2>&1 | tail -5

ok "Build complete."

# ---- find .app path --------------------------------------------------------
APP_PATH=$(find ~/Library/Developer/Xcode/DerivedData -name "MidnightChannel.app" \
  -path "*/Debug-iphoneos/*" 2>/dev/null | head -1)

if [[ -z "$APP_PATH" ]]; then
  err "Could not find built .app in DerivedData."
  exit 1
fi
ok "App path: $APP_PATH"

# ---- install ---------------------------------------------------------------
b "Installing on device..."
xcrun devicectl device install app --device "$DEVICE_ID" "$APP_PATH" 2>&1 | tail -2
ok "Installed."

# ---- launch ----------------------------------------------------------------
b "Launching..."
if xcrun devicectl device process launch --device "$DEVICE_ID" "$BUNDLE_ID" 2>&1 | tail -1; then
  ok "Launched!"
else
  warn "Installed but launch failed."
  echo "  • Unlock your iPhone and try tapping the app icon."
  echo "  • First time? Settings → General → VPN & Device Management → Trust."
fi

echo ""
b "══════════════════════════════════════════════"
ok "MIDNIGHT CHANNEL is live on your iPhone!"
echo "  Watch app syncs over Bluetooth — open the Watch app on your"
echo "  iPhone to confirm the install, or just wait ~30s."
echo ""
echo "  One-time watch setup:"
echo "  Watch Settings → General → Return to Clock → Midnight Channel"
b "══════════════════════════════════════════════"
