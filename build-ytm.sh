#!/usr/bin/env bash
set -e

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

echo "==> [2/4] Menyiapkan YouTube Music APK..."
INPUT_APK="$1"
if [ -z "$INPUT_APK" ] || [ ! -f "$INPUT_APK" ]; then
  echo "Mengunduh YouTube Music APK..."
  curl -sL -o "$WORK_DIR/ytm-base.apk" "https://files.catbox.moe/7e9ks2.apk"
  INPUT_APK="$WORK_DIR/ytm-base.apk"
fi

echo "==> [3/4] Melakukan Patching..."
OUTPUT_APK="$OUTPUT_DIR/YouTube-Music-Adblock-Only.apk"

java -jar "$TOOLS_DIR/revanced-cli.jar" patch \
  -p "$TOOLS_DIR/patches.rvp" \
  -b \
  --exclusive \
  -f \
  -e "Change package name" \
  -e "Hide music video ads" \
  -e "GmsCore support" \
  -o "$OUTPUT_APK" \
  "$INPUT_APK"

echo "==> [4/4] Selesai! File tersimpan di: $OUTPUT_APK"
