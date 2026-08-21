#!/usr/bin/env bash
set -e

# ==============================================================================
# YouTube Minimalist AdBlock Builder (ReVanced CLI v6)
# ==============================================================================

WORK_DIR="$(pwd)/workspace"
OUTPUT_DIR="$(pwd)/dist"
TOOLS_DIR="$(pwd)/tools"
mkdir -p "$WORK_DIR" "$OUTPUT_DIR" "$TOOLS_DIR"

echo "==> [1/4] Menyiapkan ReVanced CLI & Patches..."
CLI_URL=$(curl -s https://api.github.com/repos/ReVanced/revanced-cli/releases/latest | jq -r '.assets[] | select(.name | endswith("-all.jar")) | .browser_download_url' | head -n 1)
if [ -z "$CLI_URL" ] || [ "$CLI_URL" == "null" ]; then
  CLI_URL="https://github.com/ReVanced/revanced-cli/releases/download/v6.0.0/revanced-cli-6.0.0-all.jar"
fi
curl -sL -o "$TOOLS_DIR/revanced-cli.jar" "$CLI_URL"
curl -sL -A "ReVanced/CLI" -o "$TOOLS_DIR/patches.rvp" "https://api.revanced.app/v5/patches.rvp"

echo "==> [2/4] Menyiapkan YouTube APK..."
INPUT_APK="$1"
if [ -z "$INPUT_APK" ] || [ ! -f "$INPUT_APK" ]; then
  if [ -f "youtube-base.apk" ]; then
    INPUT_APK="youtube-base.apk"
  else
    echo "Mengunduh YouTube APK base..."
    curl -sL -o "$WORK_DIR/youtube-base.apk" "https://github.com/bravedroid/apk-archive/releases/download/v1.0/youtube.apk"
    INPUT_APK="$WORK_DIR/youtube-base.apk"
  fi
fi

echo "==> [3/4] Melakukan Patching..."
OUTPUT_APK="$OUTPUT_DIR/YouTube-Adblock-Only.apk"

java -jar "$TOOLS_DIR/revanced-cli.jar" patch \
  -p "$TOOLS_DIR/patches.rvp" \
  -b \
  --exclusive \
  -f \
  -e "Video ads" \
  -e "Hide ads" \
  -e "GmsCore support" \
  -e "Spoof video streams" \
  -o "$OUTPUT_APK" \
  "$INPUT_APK"

echo "==> [4/4] Selesai! File tersimpan di: $OUTPUT_APK"
