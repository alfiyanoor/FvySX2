#!/usr/bin/env bash
# Applies FvySX2 branding and tweaks on top of an ARMSX2 source checkout.
# Usage: scripts/apply-branding.sh <path-to-armsx2-checkout>
set -euo pipefail

SRC="${1:?path to ARMSX2 checkout}"
APP_NAME="${APP_NAME:-FvySX2}"
ANDROID="$SRC/platforms/android"
GRADLE_FILE="$ANDROID/app/build.gradle.kts"
STRINGS="$ANDROID/app/src/main/res/values/strings.xml"

echo "== Branding: $APP_NAME =="

# 1. App name shown inside the app
sed -i "s|<string name=\"app_name\">ARMSX2</string>|<string name=\"app_name\">${APP_NAME}</string>|" "$STRINGS"
grep -q "<string name=\"app_name\">${APP_NAME}</string>" "$STRINGS" || { echo "FATAL: app_name not replaced"; exit 1; }

# 2. Turn off the in-app updater: it follows ARMSX2's releases, which would offer
#    to install the original ARMSX2 app, not FvySX2.
sed -i 's|buildConfigField("boolean", "IN_APP_UPDATER", "true")|buildConfigField("boolean", "IN_APP_UPDATER", "false")|' "$GRADLE_FILE"
grep -q '"IN_APP_UPDATER", "true"' "$GRADLE_FILE" && { echo "FATAL: updater still enabled"; exit 1; }

# 3. Custom icon, if branding/icon.png exists in this repo
HERE="$(cd "$(dirname "$0")/.." && pwd)"
if [[ -f "$HERE/branding/icon.png" ]]; then
  echo "Custom icon found: applying"
  python3 "$HERE/scripts/apply-icon.py" "$HERE/branding/icon.png" "$ANDROID/app/src/main/res"
fi

echo "== Branding done =="
