#!/usr/bin/env bash
# Copy the recitation test set off a USB-connected phone (USB debugging on).
# The files are in the app's own external folder, so no root is needed.
# Usage: bash tool/pull_recordings.sh [outdir]   (default: tool/downloads/recordings)
set -e
out="${1:-tool/downloads/recordings}"
mkdir -p "$out"
MSYS_NO_PATHCONV=1 adb pull /sdcard/Android/data/io.github.ksulaiman579.wird/files/recordings/. "$out"
echo "$(ls "$out" | grep -c '\.wav$') recordings in $out"
