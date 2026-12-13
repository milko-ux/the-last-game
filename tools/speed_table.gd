extends SceneTree
# ============================================================
# SPEED TABLE — prints the speed ramp's curve from levels/speed_ramp.json,
# so a new curve can be seen before a build (step 6, the speed ramp).
#
#   godot --headless --path . -s tools/speed_table.gd
#
# One row per step: where it starts (metres, run bar), the speed, the
# song's bpm there, the time into the run (from bar 1, at the ramp's
# speeds, the song's real bar lengths), and how far the pitch would rise
# with the pitch lock off. Prints a SPEED HASH of the curve too.
# ============================================================

const BAR_M := 8


func _initialize() -> void:
	var SpeedRamp: GDScript = load("res://prototype/speed_ramp.gd")
	var clock = root.get_node_or_null("BeatClock")
	if clock == null:
		clock = load("res://prototype/beat_clock.gd").new()
		clock.name = "BeatClock"
		root.add_child(clock)
	if not clock.loaded:
		clock._load()
	clock.set_endless(true)
	var c: Dictionary = SpeedRamp.config()
	print("SPEED RAMP %s: start %.3f  step %.3f  every %d bars (%d m)  cap %.3f  pitch_lock %s" % [
		SpeedRamp.PATH, c["start"], c["step"], c["every_bars"], int(c["every_bars"]) * BAR_M, c["cap"], c["pitch_lock"]])
	print("%9s %6s %7s %6s %7s %12s" % ["distance", "bar", "speed", "bpm", "time", "pitch(nolock)"])
	var t := 0.0
	var prev := -1.0
	var bar := 1
	var hash_src := ""
	while bar < 72 * 12:
		var r: float = SpeedRamp.run_speed(bar)
		if not is_equal_approx(r, prev):
			var m := (bar - 1) * BAR_M
			print("%7d m %6d %7s %6.1f %4d:%02d %+9.1f st" % [m, bar, SpeedRamp.label(r), clock.bpm * r,
				int(t) / 60, int(t) % 60, 12.0 * log(r) / log(2.0)])
			hash_src += "%d:%.4f," % [bar, r]
			if r >= float(c["cap"]) - 0.00001 and prev >= 0.0:
				print("          (the cap: the same speed from here on)")
				break
			prev = r
		t += (clock.bar_start(bar + 1) - clock.bar_start(bar)) / r
		bar += 1
	print("SPEED HASH %s" % hash_src.md5_text().substr(0, 12))
	quit()
