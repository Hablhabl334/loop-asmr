# PREP — launch checklist for stream #2 (ASMR slime & glass balls)

Status key: [x] done in preparation · [ ] waits for the video file / launch.

## Prepared (2026-11-30, before the file arrives)
- [x] Machine cloned from the proven 911 machine: stream.yml (segment
      chain + handover), watchdog.yml (30-min self-heal), stream.sh,
      .gitignore — byte-identical except stream.sh's two PREP values.
- [x] Hardening pass (2026-11-30 ~18:30, after the 911 stream's fixes):
      stream.sh carries the ffmpeg retry/reattach loop + pre-stream
      integrity gate (both tested locally); stream.yml carries the
      actions/cache video delivery + handover dispatch retry (3 tries).
- [x] Studio pack drafted (STUDIO-SETUP.md): title, description, tags,
      DVR OFF, pin + poll drafts.
- [x] This checklist.

## When Habl uploads the video to Google Drive
1. [ ] Download the file from Drive into ~/workspace/loop-channel/
       as asmr_source.<ext>.
2. [ ] Verify with ffprobe + frames (same gate as the 911 video):
       duration, resolution, orientation, fps, audio present and healthy,
       loop seam frames (first/last/near-end) match so the loop is clean.
3. [ ] Set stream.sh PREP values from the real numbers:
       LOOP_COUNT so segment ~= 5h24m; SCALE 1080:1920 (vertical) or
       1920:1080 (landscape) to match the source.
4. [ ] Re-encode CRF 27 (target total <= ~400 MB), publish as ONE file
       (video.mp4) in the repo's "assets" release. NO split parts.
       Per-run delivery is via actions/cache (workflow updated
       2026-11-30): the first run downloads from the release once and
       the cache then serves every later run in seconds — the ~1 GB
       source is never re-downloaded per run. Set stream.sh's integrity
       values (MIN_BYTES, DUR_MIN, DUR_MAX) from the re-encode's real
       numbers.
5. [ ] Create the public GitHub repo Hablhabl334/loop-asmr (browser —
       the connector cannot create repos), push these files (workflow
       files via web edit, as with loop-911).
6. [ ] Studio: create this stream's own stream key on joker H15, set the
       broadcast defaults from STUDIO-SETUP.md (title/description/tags,
       Entertainment, Normal latency, DVR OFF, Public).
7. [ ] Habl pastes YOUTUBE_STREAM_KEY into the new repo's secrets
       (live-browser takeover with the form pre-filled — the cloud
       browser cannot paste into that field; same as stream #1).
8. [ ] Dispatch run #1; verify in Studio: LIVE, health Excellent,
       encode ~1.0x realtime at ~6200 kbps.
9. [ ] First-segment setup in the live chat: post + pin the comment,
       create the poll, verify DVR is OFF on the broadcast.
10. [ ] Extend the standing jobs to cover stream #2:
       - hours ledger gains an "ASMR" section; the hourly privater job
         is updated to also match the ASMR broadcast title.
       - per-segment setup (DVR check + pin + poll) routine for ASMR
         segments, mirroring the 911 segment-2 job.
11. [ ] Update the Loop Command Center with stream #2 (own hours line,
       combined pace and finish projection).
