#!/usr/bin/env bash
# Two-pass EBU R128 loudness normalization (-16 LUFS / -1.5 dBTP) for AI music videos.
# Standard FFmpeg broadcast mastering command — works on MP4, MOV, WAV, or MP3 inputs.
#
# Usage:
#   ./tools/ebu-r128-loudnorm.sh input.mp4 output.mp4

set -euo pipefail

if [ "$#" -lt 2 ]; then
  echo "Usage: $0 <input_media> <output_media>" >&2
  exit 1
fi

INPUT="$1"
OUTPUT="$2"

TARGET_I="-16"
TARGET_TP="-1.5"
TARGET_LRA="7"

echo "[1/2] Measuring loudness of ${INPUT}..."
STATS=$(ffmpeg -hide_banner -i "$INPUT" \
  -af "loudnorm=I=${TARGET_I}:TP=${TARGET_TP}:LRA=${TARGET_LRA}:print_format=json" \
  -f null - 2>&1 | awk '/\{/,/\}/')

MEASURED_I=$(echo "$STATS" | grep '"input_i"' | sed -E 's/.*"input_i" *: *"([^"]+)".*/\1/')
MEASURED_TP=$(echo "$STATS" | grep '"input_tp"' | sed -E 's/.*"input_tp" *: *"([^"]+)".*/\1/')
MEASURED_LRA=$(echo "$STATS" | grep '"input_lra"' | sed -E 's/.*"input_lra" *: *"([^"]+)".*/\1/')
MEASURED_THRESH=$(echo "$STATS" | grep '"input_thresh"' | sed -E 's/.*"input_thresh" *: *"([^"]+)".*/\1/')
OFFSET=$(echo "$STATS" | grep '"target_offset"' | sed -E 's/.*"target_offset" *: *"([^"]+)".*/\1/')

echo "[2/2] Applying linear EBU R128 normalization -> ${OUTPUT}..."
ffmpeg -hide_banner -y -i "$INPUT" \
  -c:v copy \
  -af "loudnorm=I=${TARGET_I}:TP=${TARGET_TP}:LRA=${TARGET_LRA}:measured_I=${MEASURED_I}:measured_TP=${MEASURED_TP}:measured_LRA=${MEASURED_LRA}:measured_thresh=${MEASURED_THRESH}:offset=${OFFSET}:linear=true" \
  -ar 48000 -c:a aac -b:a 192k \
  -movflags +faststart \
  "$OUTPUT"

echo "Done: ${OUTPUT} normalized to ${TARGET_I} LUFS / ${TARGET_TP} dBTP."
