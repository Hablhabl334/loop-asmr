# Decisions — ASMR stream (stream #2)

- 2026-11-30: Habl adds a second, DIFFERENT video as a parallel 24/7
  live on the same channel (joker H15): ASMR slime + glass balls.
  Rationale (his): each live is an independent "lottery ticket" with its
  own audience, and all watch hours pool into the one channel counter.
  Same video twice was rejected (splits the same viewers; YouTube plays
  only one live per viewer at a time anyway — his correction, accepted).
- Separate repo + separate stream key from loop-911, so a failure in
  one chain cannot touch the other.
- Inherits stream #1's standing rules: DVR OFF; finished segments
  private with hours ledgered first; flip all public at ~4,300 combined
  hours and verify the Earn counter before applying for monetization;
  no fake engagement; honest metadata only.
- Launch is staggered after stream #1 (not same-day) so each stream's
  own viewer base can be read cleanly.

# Multi-stream protocol (2026-11-30, Habl's order)

This channel runs MULTIPLE simultaneous streams (goal: 5). Master
protocol + registry: ~/workspace/loop-channel/MULTI-STREAM-PROTOCOL.md.

Binding rules for anyone operating THIS stream (ASMR):
1. KEY-NAME GATE: Studio shows the stream-key NAME in every broadcast's
   control room. Before ANY action on a broadcast (flip, setup, pin,
   poll, DVR, rescue, end), read that name and act ONLY if it is THIS
   stream's key ("ASMR"). A different key name = another stream's
   broadcast — touch nothing.
2. Identity is proven by the key name or this stream's recorded
   broadcast ID — never by title, content, or "the broadcast that is
   there". This stream's first broadcast: jx_DSaMGgIk.
3. This stream's setup, pin and poll live in STUDIO-SETUP.md; never
   apply them to another stream's broadcast.

Why: on 2026-11-30 the ASMR launch and the 911 segment-7 rescue
collided on one waiting broadcast (jx_DSaMGgIk) — the 911 setup was
applied to this stream's broadcast. Never again.
