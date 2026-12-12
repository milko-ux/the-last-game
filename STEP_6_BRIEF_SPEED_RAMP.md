# BRIEF — THE SPEED RAMP (the run gets faster the further you go)

Paste this whole file into Claude Code in the repo (branch `phase-r-prototype`). Save it as `STEP_6_BRIEF_SPEED_RAMP.md` in the repo root first, commit it with section 0.

## Why

Two TestFlight friends independently said "it's too slow" — the recurring complaint since September. Found in the code (2026-12-12):

- The endless run plays the song at **tempo 1.0 (117.45 bpm) for ever** (`BeatClock.set_endless` → `set_tempo(1.0)`; `lap_gen.gd`: "the run ignores the band's song_tempo"). The old levels went 1.0 / 1.05 / 1.10; when they became laps, that ramp was lost. **Today's run is slower than old level 2.**
- Difficulty only climbs per lap (band = lap + 1), and a lap is 72 bars ≈ 2.5 minutes. Most runs end inside lap 0 or 1, so most players never feel anything get harder.

Goal: start a bit faster, and speed up in small steps every 64 m, up to a cap. Everything stays on the beat.

## The mechanism (read before building)

**Speed the whole run up uniformly, like a fast-forward, by a rate `r`.** Nothing about the course changes:

- Every hazard, beat, bar and z is a function of song time. Keep it that way: song time simply advances `r` song-seconds per wall-second.
- The music plays at `r` (`AudioStreamPlayer.pitch_scale = r`), so it stays in sync by construction — no new audio files, no file switching, no extra seeks.
- `Engine.time_scale = r` during play, so the player, jumps, gravity, animations and the camera all scale together.
- Because everything scales together, the geometry is unchanged: the same layouts, the same layout HASHes, and **`levels/verdicts.json` stays valid** (the validator thinks in song time). It is only harder for a human, whose reaction time does not scale. That is exactly the point.

Rejected, and why (don't build these):
- **Pre-rendered time-stretched songs per speed** (the old `_105` / `_110` way): one file per step, a mid-song file switch on every step (glitch risk), seeking at every death (the history of seek bugs in `beat_clock.gd`), several times the app size.
- **Faster world scroll with the song unchanged**: hazards drift off the beat. That breaks the game's core idea.

Pitch: plain `pitch_scale` also raises the pitch (+1.3 semitones at ×1.08, +4.5 at ×1.30). Section 3 adds a **pitch lock** so the song stays in A♭ minor. Milko chooses on the phone with one switch.

## The curve (Milko's knobs)

One new block in `levels/curriculum.json` (top level, next to the levels — one place, no duplicates):

```json
"speed_ramp": {
  "start": 1.08,
  "step": 0.01,
  "every_bars": 8,
  "cap": 1.30,
  "pitch_lock": true
}
```

`r(run_bar) = min(cap, start + step * floor((run_bar - 1) / every_bars))`. One bar = 8 m, so 8 bars = **64 m**.

| distance | speed | bpm | time into the run | pitch with no lock |
|---|---|---|---|---|
| 0 m | ×1.08 | 127 | 0:00 | +1.3 st |
| 192 m | ×1.11 | 130 | 0:40 | +1.8 |
| 384 m | ×1.14 | 134 | 1:30 | +2.3 |
| 576 m | ×1.17 | 137 | 2:10 | +2.7 |
| 768 m | ×1.20 | 141 | 2:55 | +3.2 |
| 1 152 m | ×1.26 | 148 | 4:15 | +4.0 |
| 1 408 m | ×1.30 (cap) | 153 | 5:05 | +4.5 |

Each step is 1 %: you won't hear a jump, you feel the pressure grow. On top of this, the lap bands still add density and hazard types.

## Section 0 — Audit first, no code (commit: the brief file only)

Before writing code, list for Milko in plain words:
1. Every place that measures **wall time** for gameplay or UI (`Time.get_ticks_*`, `Timer`, `Tween`, `AnimationPlayer`, `delta`-driven HUD motion). For each: should it speed up with the run (gameplay: yes) or not (UI, haptics, frame meter, black box, pause, end screen: no)?
2. Confirm `Engine.time_scale` + the clock warp + `pitch_scale` is right for this codebase. **If you find a reason it is wrong, stop and propose another way before building.**
3. Confirm the validator, the bots and `verdicts.json` need no change (they work in song time).

## Section 1 — The ramp as a pure function (one commit)

- `Rules.speed_ramp()` reads the block. `Rules.run_speed(run_bar)` returns `r` for a run bar (keep run bars counting across laps, `BeatClock` already does).
- The level path (dev level select) and the tools default to r = 1.0 unless asked (`ramp=1`).
- `tools/` prints the table above from the json (so Milko can see a new curve before building).

## Section 2 — The clock warp, the music, the game speed (one commit)

In `prototype/beat_clock.gd`:
- A `rate` (= r). The system-clock target becomes piecewise: `_base_t + rate * (now - _time_begin)`. When the rate changes, **rebase** (`_base_t` = current song time, `_time_begin` = now) so time never jumps.
- The rate changes **only on a downbeat** whose bar starts a new step (`downbeat` signal); `r` comes from `Rules.run_speed(bar)`.
- `start()`, `seek()` and `preroll()` set the rate of the bar they land on **before** anything else. Preroll: the song runs `freeze_s` wall-seconds silently = `freeze_s * rate` song-seconds, so `from = t - freeze_s * rate`.
- `heard_time()`, `audio_drift_ms()` and `_follow_audio`: the mix and latency terms are wall seconds; multiply them by `rate` where they are added to song time.
- Music: `pitch_scale = rate`. Sound effects: `Sfx` multiplies its pitch by `rate` **only when pitch lock is off** (so they stay in the song's key).
- `Engine.time_scale = rate` while playing; **1.0** in pause, the death freeze, the end screen, the menu. Anything section 0 listed as "must not speed up" is made immune (`ignore_time_scale`, or divide by `Engine.time_scale`).
- Death → rewind to a checkpoint → the speed is that checkpoint's speed (it's a function of the bar, deterministic: the same for every player, so the leaderboard stays fair).
- The black box writes the speed on every death and rewind line (`x1.14`). The dev readout (cable build only) shows `x1.14`.

## Section 3 — The pitch lock (one commit)

- `pitch_lock: true` → an `AudioEffectPitchShift` on the **music bus** with `pitch_scale = 1 / rate` (updated with the rate). The song keeps its key (A♭ minor) at any speed.
- The effect adds latency (FFT buffer). Measure it, add it to the clock's output delay, so the picture stays on the beat. Pick the smallest `fft_size` that sounds clean.
- `pitch_lock: false` → no effect on the bus, the song simply rises in pitch.
- Report the phone cost of the effect if you can measure it (the frame readout must stay a flat 16.7 ms).

## Section 4 — Proof (one commit with the results in the README)

- Layout HASHes for laps 0–9, both variants: **unchanged** (the ramp must not touch the course).
- Validator bot at `fps=60` with the ramp on, from lap 0 into lap 2: passes; the seam log at each lap seam is clean.
- Human-like bot, ramp off vs on: median distance and deaths per run. This is the first number for "is it harder now?".
- A rewind test: die at ×1.14, the rewind lands at the checkpoint's speed, the clock vs song line in the black box is within ±30 ms 0.5 s and 2 s after.
- Headless only. No visible game window. The phone is the judge.

## Section 5 — Builds and "Where we are" (one commit)

- A cable build for Milko's **Android phone** (Nothing Phone 3) — or the iOS cable build if the Android export is not ready yet (another thread handles Android).
- Update `prototype/README.md` "Where we are" and `docs/ROADMAP.md`.

## How Milko tunes it (on the phone)

All in `levels/curriculum.json` → `speed_ramp`. Change one number, ask Code for a new build:
- **Still too slow at the start** → `start` up (1.10 = old level 3).
- **Gets hard too fast / too slowly** → `step` (0.005 = gentler, 0.015 = steeper), or `every_bars` (16 = a step every 128 m).
- **The end feels crazy / not crazy enough** → `cap` (1.25 – 1.40).
- **The song sounds wrong** → `pitch_lock` true / false: A/B it.

Open questions for Milko on the phone:
1. A **new player's first lap** (the tutorial with demos) also starts at ×1.08. If friends who have never played die too early, give new players their own start (e.g. 1.0 for lap 0 "new" only).
2. Old best distances were set on the slower run. The board has almost nobody on it, so it doesn't matter now; for the soft launch, think of this as season 1 rules.
