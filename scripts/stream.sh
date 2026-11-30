#!/usr/bin/env bash
# Loop-stream one broadcast segment — ASMR stream (stream #2).
# One run = one YouTube broadcast: ffmpeg connects (auto-start begins the
# broadcast), loops the source video LOOP_COUNT+1 times, then exits
# (auto-stop ends the broadcast, YouTube archives it as a video < 12h,
# so its watch hours qualify).
#
# Resilience (mirrors the hardened 911 stream.sh, 2026-11-30): if ffmpeg
# dies mid-segment, retry inside the SAME run after 10s — YouTube's grace
# window reattaches a quick reconnect to the SAME broadcast. Elapsed time
# is tracked across attempts so the total never exceeds the cap. Before
# streaming, an integrity gate refuses a corrupt/truncated video file.
set -euo pipefail

: "${YOUTUBE_STREAM_KEY:?missing YOUTUBE_STREAM_KEY}"

VIDEO_FILE="${VIDEO_FILE:-video.mp4}"

# --- PREP values: set after ffprobe of the ASMR source (see PREP.md) ---
# SEGMENT_SECONDS: every broadcast is capped at exactly 19,800s = 5h30m
# (Habl's safety setting, 2026-11-30) via ffmpeg -t. LOOP_COUNT only needs
# to supply ENOUGH material: plays = LOOP_COUNT+1, and
#   plays x source_seconds must be >= 19,800.
#   ASMR source verified 2026-11-30: 7,418.7s (2:03:39), so 3 plays
#   (LOOP_COUNT=2, i.e. -stream_loop 2) supply 22,256s >= the 19,800s cap.
LOOP_COUNT="${LOOP_COUNT:-2}"
SEGMENT_SECONDS="${SEGMENT_SECONDS:-19800}"
# SCALE: match the source orientation so nothing is distorted.
#   vertical source  -> 1080:1920   (default, same as the 911 stream)
#   landscape source -> 1920:1080
SCALE="${SCALE:-1080:1920}"
# Integrity expectations for the RE-ENCODED video.mp4 (set at launch):
#   MIN_BYTES: floor for the file size; DUR_MIN/DUR_MAX: duration window.
MIN_BYTES="${MIN_BYTES:-487000000}"
# Gate values FINAL, set 2026-11-30 from the verified re-encode:
# asmr_stream.mp4 = 974,345,079 bytes, duration 7,418.78s.
# MIN_BYTES = ~50% of the real size; duration window = source +/-2%.
DUR_MIN="${DUR_MIN:-7270}"
DUR_MAX="${DUR_MAX:-7567}"
# -----------------------------------------------------------------------

RTMP_URL="rtmp://a.rtmp.youtube.com/live2/${YOUTUBE_STREAM_KEY}"
MAX_ATTEMPTS="${MAX_ATTEMPTS:-6}"

# Integrity gate: never stream a corrupt or truncated file.
if [ ! -f "${VIDEO_FILE}" ]; then echo "FAIL: ${VIDEO_FILE} missing"; exit 1; fi
SIZE=$(stat -c%s "${VIDEO_FILE}")
echo "video size: ${SIZE} bytes"
if [ "${SIZE}" -lt "${MIN_BYTES}" ]; then echo "FAIL: video too small - corrupt download"; exit 1; fi
DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "${VIDEO_FILE}")
echo "video duration: ${DUR}s"
awk "BEGIN{exit !(${DUR} > ${DUR_MIN} && ${DUR} < ${DUR_MAX})}" || { echo "FAIL: unexpected duration"; exit 1; }

START_TS=$(date +%s)
ATTEMPT=0
while true; do
  NOW_TS=$(date +%s)
  ELAPSED=$(( NOW_TS - START_TS ))
  REMAINING=$(( SEGMENT_SECONDS - ELAPSED ))
  if [ "${REMAINING}" -le 0 ]; then
    echo "Segment cap reached across attempts. Broadcast segment finished."
    break
  fi
  ATTEMPT=$(( ATTEMPT + 1 ))
  echo "ffmpeg attempt ${ATTEMPT}/${MAX_ATTEMPTS}: streaming ${REMAINING}s of this segment."
  # Upscale so YouTube assigns the HD bitrate ladder. Stream-time re-encode,
  # x264 veryfast, 2s keyframes (YouTube live requirement), 6000 kbps.
  FFMPEG_RC=0
  ffmpeg -hide_banner -loglevel warning -stats \
    -re -stream_loop "${LOOP_COUNT}" -i "${VIDEO_FILE}" -t "${REMAINING}" \
    -vf "scale=${SCALE}:flags=lanczos,fps=30,format=yuv420p" \
    -c:v libx264 -preset veryfast -b:v 6000k -maxrate 6000k -bufsize 12000k \
    -g 60 -keyint_min 60 -sc_threshold 0 \
    -c:a aac -b:a 128k -ar 44100 \
    -f flv "${RTMP_URL}" || FFMPEG_RC=$?
  if [ "${FFMPEG_RC}" -eq 0 ]; then
    echo "Broadcast segment finished cleanly."
    break
  fi
  echo "ffmpeg exited with code ${FFMPEG_RC} on attempt ${ATTEMPT}."
  if [ "${ATTEMPT}" -ge "${MAX_ATTEMPTS}" ]; then
    echo "All ${MAX_ATTEMPTS} attempts failed - giving up this segment (handover still fires)."
    exit 1
  fi
  echo "Retrying in 10s - inside YouTube's reconnect grace window, so the same broadcast should reattach."
  sleep 10
done
