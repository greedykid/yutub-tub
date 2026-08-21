#!/usr/bin/env bash
set -e

# ==============================================================================
# YouTube Minimalist AdBlock Builder (ReVanced CLI)
# Fitur:
# - Video Ads Removed (Iklan video)
# - General Ads Removed (Iklan beranda/feed/banner)
# - GMS Core Support (Bisa login akun Google via GmsCore / microG)
# ==============================================================================

WORK_DIR="$(pwd)/workspace"
OUTPUT_DIR="$(pwd)/dist"
mkdir -p "$WORK_DIR" "$OUTPUT_DIR"

echo "==> [1/5] Menyiapkan Tools ReVanced..."

# Fetch latest ReVanced CLI
CLI_URL=$(curl -s https://api.github.com/repos/ReVanced/revanced-cli/releases/latest | grep "browser_download_url.*-all.jar" | cut -d '"' -f 4 | head -n 1)
if [ -z "$CLI_URL" ]; then
    echo "Gagal mengambil URL ReVanced CLI, fallback ke URL direct..."
    CLI_URL="https://github.com/ReVanced/revanced-cli/releases/download/v6.0.0/revanced-cli-6.0.0-all.jar"
fi
echo "Mengunduh CLI dari: $CLI_URL"
curl -sL -o "$WORK_DIR/revanced-cli.jar" "$CLI_URL"

# Fetch latest Patches (Anddea / ReVanced)
PATCHES_URL=$(curl -s https://api.github.com/repos/anddea/revanced-patches/releases/latest | grep "browser_download_url.*\.mpp" | cut -d '"' -f 4 | head -n 1)
if [ -z "$PATCHES_URL" ]; then
    PATCHES_URL=$(curl -s https://api.github.com/repos/anddea/revanced-patches/releases/latest | grep "browser_download_url.*\.jar" | cut -d '"' -f 4 | head -n 1)
fi
echo "Mengunduh Patches bundle dari: $PATCHES_URL"
curl -sL -o "$WORK_DIR/patches.rvp" "$PATCHES_URL"

# Integrations (if exists in bundle)
INTEGRATIONS_URL=$(curl -s https://api.github.com/repos/anddea/revanced-integrations/releases/latest | grep "browser_download_url.*\.apk" | cut -d '"' -f 4 | head -n 1)
if [ -n "$INTEGRATIONS_URL" ]; then
    echo "Mengunduh Integrations dari: $INTEGRATIONS_URL"
    curl -sL -o "$WORK_DIR/integrations.apk" "$INTEGRATIONS_URL"
fi

echo "==> [2/5] Menyiapkan YouTube APK Sumber..."
INPUT_APK="$1"

if [ -z "$INPUT_APK" ] || [ ! -f "$INPUT_APK" ]; then
    if [ -n "$YOUTUBE_APK_URL" ]; then
        echo "Mengunduh YouTube APK dari environment YOUTUBE_APK_URL..."
        curl -sL -o "$WORK_DIR/youtube-base.apk" "$YOUTUBE_APK_URL"
        INPUT_APK="$WORK_DIR/youtube-base.apk"
    else
        echo "Error: File YouTube APK tidak ditemukan!"
        echo "Cara pakai: ./build.sh <path_ke_youtube_base.apk>"
        exit 1
    fi
fi

echo "YouTube APK Input: $INPUT_APK"

echo "==> [3/5] Memulai Proses Patching (AdBlock + GmsCore Login Saja)..."

# Filter patch yang hanya berhubungan dengan Adblock & Login:
# - video-ads
# - general-ads
# - gms-core-support

EXTRA_ARGS=""
if [ -f "$WORK_DIR/integrations.apk" ]; then
    EXTRA_ARGS="-m $WORK_DIR/integrations.apk"
fi

OUTPUT_APK="$OUTPUT_DIR/YouTube-Adblock-Only.apk"

java -jar "$WORK_DIR/revanced-cli.jar" patch \
    -b "$WORK_DIR/patches.rvp" \
    $EXTRA_ARGS \
    --exclusive \
    -i "video-ads" \
    -i "general-ads" \
    -i "gms-core-support" \
    -o "$OUTPUT_APK" \
    "$INPUT_APK"

echo "==> [4/5] Memeriksa APK Hasil Build..."
if [ -f "$OUTPUT_APK" ]; then
    echo "Berhasil! File tersimpan di: $OUTPUT_APK"
    ls -lh "$OUTPUT_APK"
else
    echo "Gagal membuat patched APK!"
    exit 1
fi

echo "==> [5/5] Selesai!"
