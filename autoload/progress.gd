extends Node
# ============================================================
# PROGRESS — which difficulties are unlocked, and the rules of each.
#
# An autoload (a script Godot loads once at startup that any other
# script can reach). It's the single place that answers "how many
# lives does this mode give?" and "is Extreme unlocked yet?".
#
# The save file only records progression — no personal data — so
# this needs no GDPR consent. That question starts at Phase 3, when
# accounts and leaderboards arrive.
# ============================================================

const SAVE_PATH := "user://progress.save"

enum Diff { STANDARD, HARD, EXTREME }

# The rules for each tier, exactly as Milko specified them.
const RULES := {
	Diff.STANDARD: {
		"name": "STANDARD",
		"lives": 3,
		"checkpoints": true,
		"blurb": "3 lives. Checkpoints along the way.",
	},
	Diff.HARD: {
		"name": "HARD",
		"lives": 3,
		"checkpoints": false,
		"blurb": "3 lives. No checkpoints.",
	},
	Diff.EXTREME: {
		"name": "EXTREME",
		"lives": 1,
		"checkpoints": false,
		"blurb": "One life. No checkpoints. No mercy.",
	},
}

# Set once the player clears every level on Standard. Unlocks BOTH
# Hard and Extreme — Milko's wording was "unlock the difficulties".
var standard_cleared := false

# Which tier the player is currently playing.
var selected: Diff = Diff.STANDARD

# Phase R: furthest song time reached per level ("best" marker on the
# progress bar). Progression only, no personal data.
var best_song_time := {}
# Phase R (addendum 4): best score per level and which levels have been
# cleared (reaching a level's goal unlocks the next one).
var best_score := {}
var levels_cleared := {}


func _ready() -> void:
	load_progress()
	if first_day.is_empty():
		first_day = Time.get_date_string_from_system(true)
		save_progress()
	apply_sound()


func rules(d: Diff = selected) -> Dictionary:
	return RULES[d]


func lives_for(d: Diff = selected) -> int:
	return int(RULES[d]["lives"])


func checkpoints_allowed(d: Diff = selected) -> bool:
	return bool(RULES[d]["checkpoints"])


func tier_name(d: Diff = selected) -> String:
	return String(RULES[d]["name"])


func is_unlocked(d: Diff) -> bool:
	if d == Diff.STANDARD:
		return true
	return standard_cleared


# Called when a run clears the final level. Only clearing STANDARD
# unlocks anything.
func mark_cleared(d: Diff) -> void:
	if d == Diff.STANDARD and not standard_cleared:
		standard_cleared = true
		save_progress()


# ------------------------------------------------------------
# The endless run (Phase E brief 1). `graduated`: the player has crossed
# into lap 1 once, so lap 0 no longer teaches (no demo bars) and lives
# count from the start. One flag, no per-hazard bookkeeping.
# `best_distance`: metres, per SEASON_SEED (a new season starts at 0).
# Progression only, no personal data: still no consent needed.
# ------------------------------------------------------------
var graduated := false
var best_distance := {}
# The best run's facts, per season, kept for the leaderboard (Phase E
# section 8): laps, run_seconds, deaths, build, layout — the entry props a
# later cheat check needs — and `posted`, true once Talo has this best.
var best_run := {}
# The bots and tools turn this off: they must never write to the save file
# of whoever owns the machine.
var save_enabled := true
# The scarf (prototype/scarf.gd): earned once, by reaching its distance in
# one run; worn from then on.
var scarf_unlocked := false
# FIRST LAUNCH (2026-10-23, "zero menus before the first run"): the game
# opens straight into a run until one has been played; the menu comes
# after. A save from before this flag counts as played if it has a best
# or has graduated.
var played := false
# The player's rank on the season board when they last opened it: the
# menu's season card shows a red dot when the rank has dropped since
# (someone passed them). 0 = never ranked.
var lb_seen_rank := 0
# PLAY STATS (STEP_6_BRIEF_RETURNS.md): the day the game was first
# opened (an older save gets the day it first runs this build) and the
# runs started in total. Sent only with the player's YES (Consent.stats).
var first_day := ""
var runs := 0


func set_played() -> void:
	if not played:
		played = true
		save_progress()


# A run began (track_test.gd, the moment the song starts; bots excluded).
func count_run() -> void:
	runs += 1
	save_progress()


# Whole days since the first launch (0 on the first day).
func days_since_first() -> int:
	if first_day.is_empty():
		return 0
	var first: int = Time.get_unix_time_from_datetime_string(first_day)
	var today: int = Time.get_unix_time_from_datetime_string(Time.get_date_string_from_system(true))
	return maxi(0, int(round(float(today - first) / 86400.0)))


func set_lb_seen_rank(rank: int) -> void:
	if rank != lb_seen_rank:
		lb_seen_rank = rank
		save_progress()


func unlock_scarf() -> void:
	if not scarf_unlocked:
		scarf_unlocked = true
		save_progress()

# ------------------------------------------------------------
# SETTINGS (Phase E section 7 — the menu's SETTINGS panel)
# ------------------------------------------------------------
# EFFECTS and MUSIC are switched separately (2026-10-22, Milko; one
# SOUND switch before). Two buses under Master, made here at start: the
# song plays on Music (track_test.tscn), the sound effects on Effects
# (sfx.gd). Off MUTES a bus; it never stops the stream. BeatClock reads
# the song's playback position every frame to stay in sync, and a stopped
# stream has no position — a muted one keeps running silently.
const MUSIC_BUS := "Music"
const EFFECTS_BUS := "Effects"
var music_on := true
var effects_on := true


func set_music(on: bool) -> void:
	music_on = on
	apply_sound()
	save_progress()


func set_effects(on: bool) -> void:
	effects_on = on
	apply_sound()
	save_progress()


func apply_sound() -> void:
	AudioServer.set_bus_mute(_bus(MUSIC_BUS), not music_on)
	AudioServer.set_bus_mute(_bus(EFFECTS_BUS), not effects_on)


# The bus's index, made (sending to Master) the first time it is asked for.
static func _bus(bus_name: String) -> int:
	var i := AudioServer.get_bus_index(bus_name)
	if i == -1:
		i = AudioServer.bus_count
		AudioServer.add_bus(i)
		AudioServer.set_bus_name(i, bus_name)
		AudioServer.set_bus_send(i, "Master")
	return i


func set_graduated() -> void:
	if not graduated:
		graduated = true
		save_progress()


func best_distance_for(season: int) -> int:
	return int(best_distance.get(str(season), 0))


# Returns true when it is a new best (and saves it). `props` are the
# run's facts (see best_run); a new best is not yet posted.
func record_distance(season: int, metres: int, props: Dictionary = {}) -> bool:
	if metres <= best_distance_for(season):
		return false
	best_distance[str(season)] = metres
	if not props.is_empty():
		var run := props.duplicate()
		run["posted"] = false
		best_run[str(season)] = run
	save_progress()
	return true


func best_run_for(season: int) -> Dictionary:
	return best_run.get(str(season), {})


func best_posted(season: int) -> bool:
	return bool(best_run_for(season).get("posted", false))


func mark_best_posted(season: int) -> void:
	if best_run.has(str(season)):
		best_run[str(season)]["posted"] = true
		save_progress()


# On sign-out / account deletion: whoever signs in next has to post again.
func unpost_best() -> void:
	var changed := false
	for k in best_run:
		if bool(best_run[k].get("posted", false)):
			best_run[k]["posted"] = false
			changed = true
	if changed:
		save_progress()


func best_for(level: int) -> float:
	return float(best_song_time.get(str(level), 0.0))


# Records a new furthest point for a level and saves if it improved.
func record_best(level: int, song_time: float) -> void:
	if song_time > best_for(level):
		best_song_time[str(level)] = song_time
		save_progress()


func best_score_for(level: int) -> int:
	return int(best_score.get(str(level), 0))


func record_score(level: int, score: int) -> void:
	if score > best_score_for(level):
		best_score[str(level)] = score
		save_progress()


func is_level_cleared(level: int) -> bool:
	return bool(levels_cleared.get(str(level), false))


func mark_level_cleared(level: int) -> void:
	if not is_level_cleared(level):
		levels_cleared[str(level)] = true
		save_progress()


# DEV SWITCH: the developer tools -- the menu's DEV button and its level
# select, and (with FrameMeter.enabled()) the frame readout, the black
# box's red line, the look switch and the web's URL switches. Follows the
# build, so nothing has to be remembered before shipping (2026-10-24):
# ON in a debug export (the cable app, the Mac's tools) and in the web
# preview (its preset's "phase_r" feature); OFF in a release export (the
# TestFlight / App Store app, exported with --export-release).
var UNLOCK_ALL := OS.is_debug_build() or OS.has_feature("phase_r")


# Level 1 is always open; level n opens when level n-1 has been cleared.
func is_level_unlocked(level: int) -> bool:
	return UNLOCK_ALL or level <= 1 or is_level_cleared(level - 1)


func save_progress() -> void:
	if not save_enabled:
		return
	var f := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if f == null:
		push_warning("Could not write %s" % SAVE_PATH)
		return
	f.store_string(JSON.stringify({"standard_cleared": standard_cleared, "best_song_time": best_song_time,
		"best_score": best_score, "levels_cleared": levels_cleared,
		"graduated": graduated, "best_distance": best_distance, "best_run": best_run, "music_on": music_on, "effects_on": effects_on, "scarf_unlocked": scarf_unlocked,
		"played": played, "lb_seen_rank": lb_seen_rank, "first_day": first_day, "runs": runs}))
	f.close()


func load_progress() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		return
	var f := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if f == null:
		return
	var parsed = JSON.parse_string(f.get_as_text())
	f.close()
	if parsed is Dictionary:
		standard_cleared = bool(parsed.get("standard_cleared", false))
		var b = parsed.get("best_song_time", {})
		if b is Dictionary:
			best_song_time = b
		var sc = parsed.get("best_score", {})
		if sc is Dictionary:
			best_score = sc
		var lc = parsed.get("levels_cleared", {})
		if lc is Dictionary:
			levels_cleared = lc
		graduated = bool(parsed.get("graduated", false))
		var bd = parsed.get("best_distance", {})
		if bd is Dictionary:
			best_distance = bd
		var br = parsed.get("best_run", {})
		if br is Dictionary:
			best_run = br
		# A save from before the split has one "sound_on": it sets both.
		var sound_on := bool(parsed.get("sound_on", true))
		music_on = bool(parsed.get("music_on", sound_on))
		effects_on = bool(parsed.get("effects_on", sound_on))
		scarf_unlocked = bool(parsed.get("scarf_unlocked", false))
		played = bool(parsed.get("played", graduated or not best_distance.is_empty()))
		lb_seen_rank = int(parsed.get("lb_seen_rank", 0))
		first_day = String(parsed.get("first_day", ""))
		runs = int(parsed.get("runs", 0))
