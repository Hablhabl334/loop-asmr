# loop-asmr — 24/7 ASMR loop stream machine (stream #2)

Streams Habl's slime & glass balls ASMR video as a never-ending YouTube
live on the joker H15 channel, as ~5h24m broadcast segments that hand
over to each other automatically. Twin of the proven loop-911 machine,
with its own repo, its own stream key and its own video so the two
streams run fully independently and their watch hours stack into the
same channel counter.

- `scripts/stream.sh` — one segment: loops the source and pushes it to
  YouTube RTMP at 1080x1920 (or 1920x1080), 6000 kbps.
- `.github/workflows/stream.yml` — one run = one segment; the last step
  dispatches the next run.
- `.github/workflows/watchdog.yml` — every 30 min, restarts the chain
  if no run is active or queued.
- Video lives in this repo's "assets" release (4 parts), never in git.
- Secret: YOUTUBE_STREAM_KEY (this stream's own key), added by Habl.

Rules (Habl, 2026-11-30): DVR off on every broadcast; finished segments
go private with their hours recorded in the shared ledger first; at
~4,300 combined banked hours all segments go public again before the
monetization application.
