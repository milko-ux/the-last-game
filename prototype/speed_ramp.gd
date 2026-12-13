extends RefCounted
# ============================================================
# THE SPEED RAMP (step 6, STEP_6_BRIEF_SPEED_RAMP.md, 2026-12-13) — the
# run gets faster the further you go.
#
# The whole run is played faster by a rate r, like a fast-forward: the
# song clock advances r song-seconds per real second (BeatClock.rate),
# the music plays at r (pitch_scale), and Engine.time_scale = r moves the
# player, jumps, the creature and the camera with it. Nothing about the
# course changes -- every hazard is a function of song time -- so the
# layouts, their HASHes and levels/verdicts.json are untouched. Only a
# human's reaction time does not scale: that is the point.
#
# r is a pure function of the RUN bar (bars keep counting across laps),
# so it is the same for every player at the same place: the leaderboard
# stays fair, and a rewind to a checkpoint lands at that checkpoint's
# speed. The knobs live in levels/speed_ramp.json, NOT in the curriculum:
# the curriculum is hashed into the verdicts' fingerprint (LapGen.
# source_hash) and this script is not one of LapGen.LAYOUT_SCRIPTS, so
# Milko can tune the ramp without re-running tools/lap_stats.gd.
#
# tools/speed_table.gd prints the curve from the json.
# ============================================================

const PATH := "res://levels/speed_ramp.json"

# The game runs with the ramp. The dev level select and the headless
# tools switch it off (r = 1.0) unless asked (`ramp=1` on a tool).
static var enabled := true

static var _cfg := {}


# The five knobs, read once. A missing or broken file means no ramp at
# all (r = 1.0 everywhere) and an error, never a crash.
static func config() -> Dictionary:
	if not _cfg.is_empty():
		return _cfg
	_cfg = {"start": 1.0, "step": 0.0, "every_bars": 8, "cap": 1.0, "pitch_lock": true}
	var f := FileAccess.open(PATH, FileAccess.READ)
	var data = JSON.parse_string(f.get_as_text()) if f != null else null
	if typeof(data) != TYPE_DICTIONARY:
		push_error("SpeedRamp: cannot read %s -- the run plays at 1.0" % PATH)
		return _cfg
	for k in ["start", "step", "cap"]:
		_cfg[k] = float(data.get(k, _cfg[k]))
	_cfg["every_bars"] = maxi(1, int(data.get("every_bars", 8)))
	_cfg["pitch_lock"] = bool(data.get("pitch_lock", true))
	return _cfg


# The speed at a run bar. Bar 0 (the run-up before bar 1) plays at the
# start speed, like bar 1.
static func run_speed(run_bar: int) -> float:
	var c := config()
	var steps := (maxi(run_bar, 1) - 1) / int(c["every_bars"])
	var r := minf(float(c["cap"]), float(c["start"]) + float(c["step"]) * steps)
	return snappedf(maxf(r, 0.1), 0.0001)


static func pitch_lock() -> bool:
	return bool(config()["pitch_lock"])


# THE PITCH LOCK (section 3): an AudioEffectPitchShift on the music bus at
# 1 / rate keeps the song in its key (A-flat minor). Its FFT window is a
# trade: smaller = less delay, rougher sound. Measured with
# tools/pitch_check.gd (2026-12-13): 512 put the song a semitone off (too
# small for the bass), 1024 and 2048 kept the key exactly; the delay is
# one whole window (512 -> 550 samples, 1024 -> 1056, 2048 -> 2090), not
# the textbook three quarters. 1024 = 21 ms at the iPhone's 48 kHz. The
# clock adds this delay (BeatClock._lock_latency) so the picture stays on
# the beat. Change both lines together.
const LOCK_FFT := AudioEffectPitchShift.FFT_SIZE_1024
const LOCK_FFT_SAMPLES := 1024


# "x1.14" -- the black box and the dev readout.
static func label(r: float) -> String:
	return "x%.2f" % r
