extends SceneTree
# ============================================================
# HEADLESS AUTOPLAYER for the Phase R prototype.
#
#   godot --headless --path . -s tools/autoplay.gd -- bars=99 mode=validator
#   godot --headless --path . -s tools/autoplay.gd -- bars=99 mode=human seed=3
#   ... start_bar=17 maxdeaths=3      (jump in at bar 17, stop after 3 deaths)
#   ... ramp=1                        (with the speed ramp, prototype/speed_ramp.gd; default x1.0)
#
# mode=validator  follows the plan the fairness validator found. It
#                 must never die: every death is a place where the
#                 runtime disagrees with rules.gd.
# mode=human      the "five deaths" bot (addendum 2): notices changes
#                 200 ms late, walks to the nearest safe tile (10 % of
#                 the time the second-nearest), never goes for notes.
# mode=naive      replays the first phone report: through the first
#                 gate's opening, then stands still.
#
# Runs in real time (the song clock is the system clock). Prints the
# scene's DEATH log lines and a summary.
# ============================================================

# Loaded at runtime: anything this -s script preloads is compiled before
# the autoloads exist, and these scripts reference BeatClock.
var Rules: GDScript = null
var HazardMath: GDScript = null

# The -s script is compiled before autoloads exist, so the clock is
# fetched from the tree at runtime (and created if script mode skipped it).
var clock: Node = null
var mode := "validator"
var max_bar := 20
var seed := 1
var max_deaths := 999
var start_bar := 0            # start_bar=N: begin at bar N as if from a checkpoint
var level := 1                # level=N: which level to play (levels/curriculum.json)
var endless := false          # endless=1: the endless run instead (laps=N: stop after N laps; grad=1: as a graduated player)
var laps := 1
var grad := false
var start_lap := 0
var fps := 30                 # fps=60: the rate the game really runs at (30 = cheap enough for 4 bots side by side)
var kill_bar := 0             # kill_bar=N: stand still from run bar N until ONE death (the rewind test), then carry on
var kill_count := 1           # kill_count=N: ...until N deaths in a row (the memory test: 20 deaths, 2026-09-24)
var _kill_deaths := -1
var with_lives := false      # lives=1: the run's own lives (3, every player since 2026-12-14) instead of none
# Endless: one validator path per lap. The game trusts shipped verdicts
# and keeps no path, so the bot validates each lap itself, in slices of
# BOT_VALIDATE_USEC per frame while the lap before it is being played.
const BOT_VALIDATE_USEC := 6000
var _lap_paths := {}          # lap -> {"path": [...], "first_beat": run-wide beat index}
var _lap_jobs := {}           # lap -> Fairness.Job
var _Fairness: GDScript = null
var _started_at_bar := false
var rng := RandomNumberGenerator.new()
# Human bot knobs: see the HUMAN BOT section at the bottom.
const HUMAN_DELAY := 0.2       # notices a state change this late -- REAL seconds: x clock.rate in song time (the speed ramp: a person does not react faster when the song does)
const HUMAN_COMFORT := 4.0     # wants to stay this far ahead of the death line
# Margins are the real hit box (Rules.PLAYER_HALF_W, 0.83 since 2026-09-19)
# plus a little; the offsets are the ones tuned on the old 0.4 box.
const HUMAN_MARGIN := 0.83 + 0.15     # plans against walls / orbs with this half-width
const HUMAN_MARGIN_GO := 0.83 + 0.02  # ...but a walk already under way is only abandoned below this
const HUMAN_FOOT := 0.15       # plate checks: the centre point plus this much slack
const HUMAN_WALL_LOOK := 16.0  # heads for a wall this far ahead and waits for the gap
const HUMAN_MARGIN_WALL := 0.83 + 0.05 # half-width used against a wall while crossing it
const HUMAN_ARMED_PENALTY := 3.0 # a tile that is armed when I land counts this much further away
var _human_target: Variant = null
var _near_specs: Array = []
var _hold_dbg_t := -1.0
var test: Node = null
var path: Array = []
var first_beat := 0
var naive_target: Variant = null
var naive_done := false
var last_deaths := 0
var death_bars := []
var t_wall0 := 0
# The speed ramp (ramp=1): one SPEED line per change, and the clock against
# the song 0.5 s and 2 s (real time) after every rewind -- the black box's
# seek checks, which only a dev build arms.
const REWIND_CHECKS_MS := [500, 2000]
var _seen_rate := 0.0
var _was_dead := false
var _rewind_ms := -1
var _rewind_checks := 0
var min_fps := 999
# Monolith coverage (2026-09-23, the "empty black between" report): per
# frame, how many monoliths are in the fade-visible range on each side;
# the longest stretch of run (in z units = metres) with none on a side.
# Jumping pits (2026-09-23): the real jump (player3d.jump), timed from the
# real jump constants and the bot's own speed so the pit sits centred in
# the jump. Only pits: the trigger is Field.floor_at along the bot's own
# velocity, never a hazard. A pit the jump cannot clear with JUMP_MIN_MARGIN
# to spare on both sides is reported as a layout problem, not worked around.
const JUMP_MIN_MARGIN := 0.3
const JUMP_LOOK_STEP := 0.1
var _jumps := 0
var _jump_land_min := INF
var _jump_takeoff_min := INF
var _pit_problems: Array = []
var _pit_problem_keys := {}
var _mono_gap := [0.0, 0.0]        # longest gap so far, left / right
var _mono_gap_at := [0.0, 0.0]     # where it began
var _mono_run := [-1.0, -1.0]      # z where the current gap began, -1 = none
var _mono_samples := 0
var _mono_z0 := INF


func _process(_delta: float) -> bool:
	if test == null:
		_setup()
		return false
	if test.state == test.State.WAIT:
		test.start_now()
		return false
	_watch_speed()
	if start_bar > 0 and not _started_at_bar and test.state == test.State.RUN:
		# Jump in at bar N the way a checkpoint rewind would.
		_started_at_bar = true
		var lead: float = Rules.window_depth(test.knobs) * 0.45 / clock.track_speed
		var t0: float = maxf(clock.start_offset, clock.bar_start(start_bar) - lead)
		test.player.reset_to(0.0, clock.z_at(clock.bar_start(start_bar)) + 1.0)
		clock.seek(t0)
		return false
	if test.deaths != last_deaths:
		last_deaths = test.deaths
		death_bars.append(clock.current_bar())
		if mode == "validator":
			# The plan around the death: where the bot was meant to be, and when.
			var i: int = clock.beat_at(clock.hazard_time()) - first_beat
			for k in range(maxi(0, i - 2), mini(path.size(), i + 2)):
				if path[k] != null:
					print("  PLAN beat %+d: pos=(%.2f, %.2f) leave=%.2f%s" % [k - i, path[k]["pos"].x, path[k]["pos"].y, float(path[k]["leave"]), "  <- this beat" if k == i else ""])
			print("  BOT at (%.2f, %.2f), beat phase %.2f, fps %d" % [test.player.position.x, test.player.position.z, clock.beat_phase_at(clock.hazard_time()), int(Engine.get_frames_per_second())])
	if test.state == test.State.RUN and clock.song_time() > clock.start_offset + 3.0:
		min_fps = mini(min_fps, int(Engine.get_frames_per_second()))
	if test.state == test.State.RUN:
		_sample_monoliths(clock.z_at(clock.song_time()))
	var done: bool = clock.current_bar() > max_bar or test.state == test.State.WON or test.state == test.State.GAMEOVER \
		or test.deaths >= max_deaths or (Time.get_ticks_msec() - t_wall0) > 900000
	if endless:
		done = clock.current_lap() >= start_lap + laps or test.state == test.State.GAMEOVER or test.deaths >= max_deaths \
			or (Time.get_ticks_msec() - t_wall0) > 3600000
		if done:
			_print_leash()
			_print_monoliths()
			_print_jumps()
			print("AUTOPLAY endless mode=%s seed=%d start_lap=%d laps=%d grad=%s deaths=%d at_bars=%s notes=%d lap_reached=%d run_s=%.0f min_fps=%d" % [
				mode, seed, start_lap, laps, grad, test.deaths, str(death_bars), test.notes, clock.current_lap(),
				clock.song_time() - clock.start_offset, min_fps])
			print("AUTOPLAY ramp=%s distance=%d m speed_at_end=x%.2f wall_s=%.0f" % [
				"on" if clock.ramp else "off", test.distance_m, clock.rate, (Time.get_ticks_msec() - t_wall0) / 1000.0])
			return true
		return false
	if done:
		_print_leash()
		_print_monoliths()
		_print_jumps()
		print("AUTOPLAY mode=%s level=%d seed=%d bars<=%d deaths=%d at_bars=%s notes=%d state=%d goal=%s min_fps=%d" % [
			mode, level, seed, max_bar, test.deaths, str(death_bars), test.notes, test.state,
			"yes" if test.state == test.State.WON else "no", min_fps])
		return true
	return false


func _setup() -> void:
	for a in OS.get_cmdline_user_args():
		var kv: PackedStringArray = a.split("=")
		if kv.size() == 2 and kv[0] == "mode":
			mode = kv[1]
		if kv.size() == 2 and kv[0] == "bars":
			max_bar = int(kv[1])
		if kv.size() == 2 and kv[0] == "seed":
			seed = int(kv[1])
		if kv.size() == 2 and kv[0] == "maxdeaths":
			max_deaths = int(kv[1])
		if kv.size() == 2 and kv[0] == "start_bar":
			start_bar = int(kv[1])
		if kv.size() == 2 and kv[0] == "level":
			level = int(kv[1])
		if kv.size() == 2 and kv[0] == "endless":
			endless = kv[1] == "1"
		if kv.size() == 2 and kv[0] == "laps":
			laps = int(kv[1])
		if kv.size() == 2 and kv[0] == "grad":
			grad = kv[1] == "1"
		if kv.size() == 2 and kv[0] == "start_lap":
			start_lap = int(kv[1])
		if kv.size() == 2 and kv[0] == "lives":
			with_lives = kv[1] == "1"
		if kv.size() == 2 and kv[0] == "fps":
			fps = int(kv[1])
		if kv.size() == 2 and kv[0] == "kill_bar":
			kill_bar = int(kv[1])
		if kv.size() == 2 and kv[0] == "kill_count":
			kill_count = int(kv[1])
	rng.seed = 424242 + seed * 7919
	Engine.max_fps = fps
	Rules = load("res://prototype/rules.gd")
	Rules.ENDLESS = endless
	load("res://prototype/speed_ramp.gd").enabled = "ramp=1" in OS.get_cmdline_user_args()   # the speed ramp: off (x1.0) unless ramp=1
	Rules.START_LAP = start_lap
	Rules.LEVEL = level
	_Fairness = load("res://prototype/fairness.gd")
	Rules.LIVES_OVERRIDE = -1 if with_lives else 0   # bots measure the course, not the lives (lives=1: play with them)
	HazardMath = load("res://prototype/hazard_math.gd")
	clock = root.get_node_or_null("BeatClock")
	if clock == null:
		clock = load("res://prototype/beat_clock.gd").new()
		clock.name = "BeatClock"
		root.add_child(clock)
	# Before the scene exists: it reads the flag in its _ready. And a bot
	# never writes to the save file.
	var progress = root.get_node_or_null("Progress")
	if progress != null:
		progress.save_enabled = false
		progress.graduated = grad
	var scene: PackedScene = load("res://prototype/track_test.tscn")
	test = scene.instantiate()
	root.add_child(test)
	test.bot = self
	var fair: Dictionary = test.field.fairness
	if endless:
		# (The scene made its first lap in _ready: headless skips the loading phase.)
		_begin_lap_path(start_lap)
		_Fairness.step(_lap_jobs[start_lap], -1)
		_finish_lap_paths()
		fair = {"ok": true, "path": _lap_paths[start_lap]["path"]}
		path = fair["path"]
		first_beat = int(_lap_paths[start_lap]["first_beat"])
	elif fair.get("cached", false) or fair["path"].is_empty():
		# The game reused a cached verdict; compute the path here.
		fair = _Fairness.validate(test.field.plan, clock, test.knobs)
	if not endless:
		path = fair["path"]
		first_beat = int(fair["first_beat"])
	t_wall0 = Time.get_ticks_msec()
	print("AUTOPLAY start mode=%s validator_ok=%s path_len=%d" % [mode, fair["ok"], path.size()])
	# The leash counters describe PLAY. Before the run starts the creature
	# has not been placed yet -- its feet are still at the world origin
	# while the player is at z=10, which is a 9.9-unit reading that says
	# nothing about walking.
	if test != null and test.player != null:
		test.player.creature.reset_reach_seen()


# Called by the scene every frame instead of reading the joystick.
# Returns (screen-right, forward); world +x is screen-left.
func move_dir(scene: Node) -> Vector2:
	if endless:
		_tick_lap_paths()
	if kill_bar > 0 and clock.current_bar() >= kill_bar:
		if _kill_deaths < 0:
			_kill_deaths = test.deaths
		if test.deaths < _kill_deaths + kill_count:
			return Vector2.ZERO
	var target: Variant
	match mode:
		"naive":
			target = _naive_target(scene)
		"human":
			target = _human_target_for(scene)
		_:
			target = _validator_target(scene)
	if target == null:
		return Vector2.ZERO
	var p: Vector3 = scene.player.position
	var d := Vector2(float(target.x) - p.x, float(target.y) - p.z)
	var dist := d.length()
	# Full speed until practically there: a slow final approach leaves a
	# sideways move unfinished when the next forward move starts, and the
	# bot then cuts the corner into a wall.
	if dist < 0.06:
		return Vector2.ZERO
	var v := d / dist
	var out := Vector2(-v.x, v.y)
	_jump_if_pit(scene, out)
	return out


# A one-tile pit on the bot's line of travel: jump it with the player's
# real jump, launched so the pit sits in the middle of the jump. The
# runtime falls the player when the floor under its CENTRE goes, so the
# look-ahead samples exactly that, along the velocity the player will
# have: (dir.x * SCREEN_X, dir.y) * speed, as player3d.tick moves it.
func _jump_if_pit(scene: Node, dir: Vector2) -> void:
	var player = scene.player
	if test.state != test.State.RUN or not player.on_ground or dir.length() < 0.01:
		return
	var field = scene.field
	var speed: float = Rules.player_speed(field.knobs_at(player.position.z)) * minf(dir.length(), 1.0)
	if speed <= 0.01:
		return
	var heading := Vector2(dir.x * player.SCREEN_X, dir.y).normalized()
	var airtime: float = 2.0 * player.JUMP_VELOCITY_PX / player.GRAVITY_PX
	var reach := airtime * speed
	var p := Vector2(player.position.x, player.position.z)
	var entry := -1.0
	var exit := -1.0
	var s := 0.0
	var hw: float = Rules.half_width()
	# Look one jump ahead for an edge; once one is found, look a further
	# jump for the far edge (a pit longer than a jump has no clearable far
	# edge anyway). The first version stopped at one jump from the player
	# and called a pit seen 5 units out "endless" (2026-09-23).
	while s <= (reach + 1.0 if entry < 0.0 else entry + reach + 0.5):
		var q := p + heading * s
		# Past the field's side or past what is built there is no floor
		# either, and that is the edge of the world, not a pit.
		if absf(q.x) > hw or q.y >= field.outro_z1 or q.y < field.runup_z0:
			break
		var has_floor: bool = field.floor_at(q.x, q.y)
		if entry < 0.0 and not has_floor:
			entry = s
		elif entry >= 0.0 and has_floor:
			exit = s
			break
		s += JUMP_LOOK_STEP
	if entry < 0.0:
		return
	var gap := (exit - entry) if exit >= 0.0 else INF
	var margin := (reach - gap) * 0.5
	if margin < JUMP_MIN_MARGIN:
		var key := "%.0f,%.0f" % [p.x + heading.x * entry, p.y + heading.y * entry]
		if not _pit_problem_keys.has(key):
			_pit_problem_keys[key] = true
			var e := p + heading * entry
			_pit_problems.append("pit at (%s) gap %.1f > jump reach %.1f - 2 x %.1f (speed %.2f) [from (%.1f,%.1f) heading (%.2f,%.2f); entry bar %d, floor there %s; runup_z0 %.0f outro_z1 %.0f; last sample s=%.1f]" % [
				key, gap, reach, JUMP_MIN_MARGIN, speed, p.x, p.y, heading.x, heading.y, field.bar_at_z(e.y), str(field.floor_at(e.x, e.y)), field.runup_z0, field.outro_z1, s])
		return
	# Launch when the near edge is one margin away (checked every frame, so
	# within one frame's travel of it): the far edge is then `margin` short
	# of the landing point too.
	if entry <= margin:
		if player.jump():
			_jumps += 1
			_jump_takeoff_min = minf(_jump_takeoff_min, entry)
			_jump_land_min = minf(_jump_land_min, reach - exit)


func _print_jumps() -> void:
	if _jumps > 0:
		print("JUMPS %d pits jumped; narrowest landing margin %.2f units, narrowest take-off %.2f units" % [_jumps, _jump_land_min, _jump_takeoff_min])
	else:
		print("JUMPS 0")
	for pp in _pit_problems:
		print("LAYOUT PROBLEM " + pp)


# For the windowed tools (shot.gd, frame_probe.gd), which drive a scene
# with this object as its bot: endless runs get their paths lap by lap.
func attach_endless(scene: Node, the_clock: Node) -> void:
	endless = true
	test = scene
	clock = the_clock
	_Fairness = load("res://prototype/fairness.gd")


func _begin_lap_path(lap: int) -> void:
	var l = test.field.laps[lap]
	_lap_jobs[lap] = _Fairness.begin(test.field.lap_plan_view(lap), l.clock, l.knobs)


func _finish_lap_paths() -> void:
	for lap in _lap_jobs.keys():
		var job = _lap_jobs[lap]
		if job.finished:
			var fair: Dictionary = _Fairness.finish(job)
			_lap_paths[lap] = {"path": fair["path"], "first_beat": int(test.field.laps[lap].first_beat) if test.field.laps.has(lap) else 0, "ok": fair["ok"]}
			if not fair["ok"]:
				print("AUTOPLAY lap %d: the bot's own validation FAILED: %s" % [lap, str(fair["problems"])])
			_lap_jobs.erase(lap)


# Endless: has every lap the field holds a path? (probe.gd waits for it.)
func paths_ready() -> bool:
	if not _lap_jobs.is_empty():
		return false
	for lap in test.field.laps:
		if not _lap_paths.has(lap):
			return false
	return true


# Endless: every lap the field holds gets a path, a slice per frame.
func _tick_lap_paths() -> void:
	for lap in test.field.laps:
		if _lap_paths.has(lap) or _lap_jobs.has(lap):
			continue
		var l = test.field.laps[lap]
		# A lap the game validated live carries its path: no need to walk it again.
		if not l.fairness.get("path", []).is_empty():
			_lap_paths[lap] = {"path": l.fairness["path"], "first_beat": int(l.first_beat), "ok": true}
		elif test.field.lap_built(lap):
			_begin_lap_path(lap)
	for lap in _lap_jobs:
		_Fairness.step(_lap_jobs[lap], BOT_VALIDATE_USEC)
		break
	_finish_lap_paths()
	# Follow the path of the lap the hazard clock is in.
	var lap_now: int = clock.lap_at(clock.hazard_time())
	if _lap_paths.has(lap_now):
		path = _lap_paths[lap_now]["path"]
		first_beat = int(_lap_paths[lap_now]["first_beat"])


func _validator_target(scene: Node) -> Variant:
	var t: float = clock.hazard_time()
	var z_back: float = clock.z_at(clock.song_time())
	var i: int = clock.beat_at(t)
	if i < first_beat:
		# Run-up: ride the front of the window in the first tile's column,
		# so the first tile is reached well before the first downbeat.
		var front: float = z_back + Rules.window_depth(test.knobs) - 1.5
		if path.size() > 0 and path[0] != null:
			var p0: Vector2 = path[0]["pos"]
			return Vector2(p0.x, minf(p0.y, front))
		return Vector2(0.0, front)
	var idx := i - first_beat
	if idx >= path.size() or path[idx] == null:
		return Vector2(0.0, z_back + Rules.window_depth(test.knobs) * 0.6)
	var here: Dictionary = path[idx]
	if idx + 1 >= path.size() or path[idx + 1] == null:
		# Plan over (the outro): keep ahead of the back edge to the goal.
		return Vector2(here["pos"].x, z_back + Rules.window_depth(test.knobs) * 0.6)
	# Set off for the next tile at this beat's planned "leave" moment.
	if clock.beat_phase_at(t) >= float(here["leave"]):
		return path[idx + 1]["pos"]
	return here["pos"]


func _naive_target(scene: Node) -> Variant:
	if naive_done:
		return null
	if naive_target == null:
		for spec in scene.field.plan["hazards"]:
			if String(spec["kind"]) == "gate":
				naive_target = spec
				break
		if naive_target == null:
			naive_done = true
			return null
	var spec: Dictionary = naive_target
	var t: float = clock.hazard_time()
	var z_back: float = clock.z_at(clock.song_time())
	var goal := Vector2(HazardMath.gate_opening_x(spec, t, test.field.knobs_of(spec)), float(spec["z"]) + 1.5)
	if goal.y > z_back + Rules.window_depth(test.knobs) - 1.0:
		return Vector2(goal.x, z_back + Rules.window_depth(test.knobs) - 1.5)
	var p: Vector3 = scene.player.position
	if p.z > float(spec["z"]) + 1.0:
		naive_done = true
		print("AUTOPLAY naive: through the gate at t=%.2f, standing still at (%.2f, %.2f)" % [clock.song_time(), p.x, p.z])
		return null
	return goal


# ------------------------------------------------------------
# HUMAN BOT — a plausible new player, deliberately NOT an oracle
# (addendum 2, section 5).
#  - NOTICES a state change HUMAN_DELAY seconds late: its own plate
#    going dark, a gate's opening jumping. Continuous motion (a
#    sweeper's gap, an orbiter's orb) it tracks and extrapolates, the
#    way anyone watching a moving thing does;
#  - stands still while its own tile looks plain and the death line
#    is not pushing;
#  - when it has to move it steps to the NEAREST tile that is safe
#    when it lands (10 % of the time the second-nearest), by a straight
#    walk that is clear at every moment of the walk. Forward wins ties,
#    backward loses them. Never through a gate it saw jump, never
#    across a gate whose opening will jump before it is through;
#  - in front of a wall (sweeper / gate) it walks up to the row before
#    the wall, waits, edges toward the gap, and goes the moment a walk
#    through the gap fits — straight, or diagonally riding the gap;
#  - a walk under way is re-checked every frame and abandoned when it
#    stops fitting (a person swerves);
#  - never goes for notes. (Both bots jump ONE-TILE PITS, and nothing
#    else -- see _jump_if_pit -- since 2026-09-23, when the pit loophole
#    that used to carry a walk across closed.)
# ------------------------------------------------------------
func _human_target_for(scene: Node) -> Variant:
	var t: float = clock.hazard_time()
	var tp: float = t - HUMAN_DELAY * clock.rate
	var z_back: float = clock.z_at(clock.song_time())
	var line: float = Rules.min_z(z_back) + 1.5
	var comfort: float = line + HUMAN_COMFORT
	var z_front: float = z_back + Rules.window_depth(test.knobs) - 1.0
	var field = scene.field
	var p: Vector3 = scene.player.position
	var here := Vector2(p.x, p.z)
	var speed: float = Rules.player_speed(test.knobs)
	_near_specs = []
	for spec in field.plan["hazards"]:
		if absf(float(spec["z"]) - here.y) < 14.0:
			_near_specs.append(spec)

	# Run-up slab (no tiles yet): ride the window ahead of the line.
	if here.y < field.plan_first_z() - 0.5:
		_human_target = null
		return Vector2(0.0, comfort + 2.0)
	# Past the last bar: nothing left to dodge, run for the goal.
	var last_z1: float = clock.z_at(clock.bar_end(clock.bar_count()))
	if here.y >= last_z1:
		_human_target = null
		return Vector2(here.x, z_front)

	# 1. A walk under way: keep it while it still works. "Arrived" is a
	#    third of a unit: one frame at full speed moves 0.29, so a tighter
	#    test made the bot jitter around a tile for seconds without ever
	#    re-planning while the death line closed in (addendum-4 batch).
	#    A target that is not ahead is dropped the moment the line pushes.
	if _human_target != null:
		var tgt: Vector2 = _human_target
		var d := here.distance_to(tgt)
		var line_pushing: bool = here.y < line + HUMAN_COMFORT - 1.0
		if d < 0.35 or tgt.y < line or tgt.y > z_front or (line_pushing and tgt.y <= here.y + 0.5):
			_human_target = null
		elif not _human_walk_ok(field, here, tgt, t, HUMAN_MARGIN_GO) \
				or not _human_landing_ok(field, tgt, t + d / speed, HUMAN_MARGIN_GO):
			if OS.has_environment("HUMAN_DEBUG"):
				print("ABANDON t=%.3f here=(%.2f,%.2f) target=(%.1f,%.1f)" % [t, here.x, here.y, tgt.x, tgt.y])
			_human_target = null
		else:
			return tgt

	# 2. Do I have to move? Plates as they looked HUMAN_DELAY ago;
	#    orbs as they will be over the next moment.
	var own3: Vector3 = field.tile_centre_at(here.x, here.y)
	var own := Vector2(own3.x, own3.z)
	var own_plain: bool = field.floor_at(own.x, own.y) \
		and field.tile_state_at(own.x, own.y, tp) == field.TileState.SAFE \
		and not _human_boxed_within(own, t, 0.6, HUMAN_MARGIN) \
		and not _human_volley_warned(own, tp)
	var pushed: bool = own.y < comfort - 1.0
	var wall_z: float = _human_wall_ahead(here.y, t)
	var staged: bool = wall_z > 0.0 and own.y > wall_z - 2.0
	if own_plain and not pushed and wall_z < 0.0:
		return null

	# 3. Candidates: tiles within reach that are safe when I land, by a
	#    walk that is clear all the way.
	var cands := _human_candidates(field, here, own, t, line, z_front, speed, last_z1, false)
	var why := "move"
	if wall_z > 0.0:
		var beyond := cands.filter(func(c): return c["c"].y > wall_z + 0.5)
		if not beyond.is_empty():
			cands = beyond
			why = "through"
		elif not staged and own_plain:
			# Head for the row before the wall in as few stops as possible.
			cands = cands.filter(func(c): return c["c"].y > own.y + 0.5 and c["c"].y < wall_z - 0.3)
			for c in cands:
				c["d"] = -c["c"].y + (HUMAN_ARMED_PENALTY if c["armed"] else 0.0)
			why = "stage"
		elif own_plain:
			cands = _human_approach(cands, here, own, wall_z, t, tp)
			why = "approach"
	elif pushed and own_plain:
		cands = cands.filter(func(c): return c["c"].y > own.y + 0.5)
		why = "pushed"
	elif pushed:
		var fwd := cands.filter(func(c): return c["c"].y > own.y + 0.5)
		if not fwd.is_empty():
			cands = fwd
	if cands.is_empty():
		# Nothing fits. Hold while my tile stays quiet; otherwise bolt to
		# the nearest tile that is at least not lit when I land.
		if own_plain and not _human_lit_within(field, own, t, 0.35):
			if OS.get_environment("HUMAN_DEBUG") == "2" and t - _hold_dbg_t > 0.25:
				_hold_dbg_t = t
				print("HOLD %s t=%.3f here=(%.2f,%.2f) own=(%.1f,%.1f) wall=%.1f staged=%s pushed=%s :: %s" % [
					why, t, here.x, here.y, own.x, own.y, wall_z, staged, pushed,
					_human_reasons(field, here, own, t, line, z_front, speed)])
			return null
		cands = _human_candidates(field, here, own, t, line, z_front, speed, last_z1, true)
		why = "bolt"
		if cands.is_empty():
			return null
	cands.sort_custom(func(a, b): return a["d"] < b["d"])
	var pick: int = 1 if (cands.size() > 1 and rng.randf() < 0.10) else 0
	_human_target = cands[pick]["c"]
	if OS.has_environment("HUMAN_DEBUG"):
		print("PLAN %s t=%.3f bar=%d phase=%.2f here=(%.2f,%.2f) own_state=%d pushed=%s wall=%.1f -> (%.1f,%.1f) cands=%d" % [
			why, t, clock.bar_at(t), clock.beat_phase_at(t), here.x, here.y,
			field.tile_state_at(own.x, own.y, tp), pushed, wall_z, _human_target.x, _human_target.y, cands.size()])
	return _human_target


# Tiles within two steps of here, off my own tile, inside the window,
# safe on landing; with `loose` the walk itself is not checked.
func _human_candidates(field, here: Vector2, own: Vector2, t: float, line: float, z_front: float,
		speed: float, last_z1: float, loose: bool) -> Array:
	var out := []
	var pts := []
	var bar_lo: int = field.bar_at_z(maxf(here.y - 5.0, field.plan_first_z()))
	for bar in range(maxi(1, bar_lo), clock.bar_count() + 1):
		var bz0: float = clock.z_at(clock.bar_start(bar))
		if bz0 > here.y + 5.0:
			break
		var depth: float = clock.z_at(clock.bar_end(bar)) - bz0
		for col in Rules.COLS:
			for row in Rules.ROWS:
				pts.append(Vector2(Rules.col_x(col), bz0 + (row + 0.5) * depth / Rules.ROWS))
	if here.y + 4.5 > last_z1:
		# The outro slabs have no tiles: two plain steps ahead.
		for dz in [2.0, 4.0]:
			pts.append(Vector2(here.x, here.y + dz))
	for c in pts:
		if c.distance_to(own) < 0.3 or c.y > z_front:
			continue
		if c.y < line + 1.0 and c.y < own.y - 0.5:
			continue
		if absf(c.x - here.x) > 4.5 or absf(c.y - here.y) > 4.5:
			continue
		if not field.floor_at(c.x, c.y):
			continue
		var d := here.distance_to(c)
		if d < 0.3:
			continue
		if not _human_landing_ok(field, c, t + d / speed, HUMAN_MARGIN):
			continue
		if not _human_walk_ok(field, here, c, t, HUMAN_MARGIN, loose, own):
			continue
		# Forward wins ties, backward loses them; a tile that will be armed
		# when I land (dark magenta: fires next beat) is a last resort.
		var armed: bool = field.tile_state_at(c.x, c.y, t + d / speed) == field.TileState.ARMED \
			or _human_volley_warned(c, t + d / speed)
		out.append({"c": c, "armed": armed,
			"d": d + 0.05 * clampf(here.y - c.y, -1.0, 1.0) + (HUMAN_ARMED_PENALTY if armed else 0.0)})
	return out


# Waiting at a wall with no walk through it yet: edge sideways toward
# where the gap is (sweeper: where it is now; gate: where I last saw it).
func _human_approach(cands: Array, here: Vector2, own: Vector2, wall_z: float, t: float, tp: float) -> Array:
	var spec: Variant = _human_wall_spec(wall_z)
	if spec == null:
		return []
	var gx: float
	var need: float
	if String(spec["kind"]) == "gate":
		gx = HazardMath.gate_opening_x(spec, tp, test.field.knobs_of(spec))
		need = 1.0
	else:
		gx = HazardMath.sweeper_gap_x(spec, t, test.field.knobs_of(spec))
		need = 4.5
	if absf(gx - here.x) <= need:
		return []
	var out := []
	for c in cands:
		var cc: Vector2 = c["c"]
		if absf(cc.y - own.y) > 0.5:
			continue
		if absf(cc.x - gx) < absf(here.x - gx) - 0.5:
			out.append(c)
	return out


# z of the nearest live wall (sweeper / gate) ahead of z, or -1.
func _human_wall_ahead(z: float, t: float) -> float:
	var best := -1.0
	for spec in _near_specs:
		var kind := String(spec["kind"])
		if kind != "sweeper" and kind != "gate":
			continue
		if bool(spec.get("demo", false)) or not clock.hazards_armed_at(t + 1.0):
			continue
		var wz := float(spec["z"])
		if wz > z + 0.3 and wz <= z + HUMAN_WALL_LOOK and (best < 0.0 or wz < best):
			best = wz
	return best


func _human_wall_spec(wall_z: float) -> Variant:
	for spec in _near_specs:
		if absf(float(spec["z"]) - wall_z) < 0.01 and String(spec["kind"]) in ["sweeper", "gate"]:
			return spec
	return null


# The tile's flash is over when I land and does not restart right away,
# and nothing sweeps through it for a moment after.
func _human_landing_ok(field, c: Vector2, t_arr: float, margin: float) -> bool:
	for dt in [-0.05, 0.0, 0.15]:
		if _human_lit(field, c, t_arr + dt):
			return false
	if _human_boxed_within(c, t_arr - 0.05, 0.35, margin):
		return false
	return true


func _human_lit(field, c: Vector2, tt: float) -> bool:
	for off in [Vector2.ZERO, Vector2(HUMAN_FOOT, 0), Vector2(-HUMAN_FOOT, 0), Vector2(0, HUMAN_FOOT), Vector2(0, -HUMAN_FOOT)]:
		var q: Vector2 = c + off
		if field.tile_state_at(q.x, q.y, tt) == field.TileState.LETHAL:
			return true
	return false


func _human_lit_within(field, c: Vector2, t0: float, dur: float) -> bool:
	var tt := t0
	while tt <= t0 + dur:
		if _human_lit(field, c, tt):
			return true
		tt += 0.05
	return false


# Any wall / orb / slammer box over c at time tt (gates are planes, not
# boxes: see _human_walk_ok).
func _human_boxed_at(c: Vector2, tt: float, margin: float) -> bool:
	for spec in _near_specs:
		if String(spec["kind"]) == "gate" or absf(float(spec["z"]) - c.y) > 5.0:
			continue
		for b in HazardMath.boxes_at(spec, tt, test.field.knobs_of(spec)):
			var bb: AABB = b
			if bb.position.y > 1.6:
				continue
			if c.x + margin > bb.position.x and c.x - margin < bb.end.x \
					and c.y + margin > bb.position.z and c.y - margin < bb.end.z:
				return true
	return false


# A volley's warning line runs along this row: a person does not stand
# there (noticed HUMAN_DELAY late, like any state change).
func _human_volley_warned(c: Vector2, tt: float) -> bool:
	for spec in _near_specs:
		if String(spec["kind"]) != "volley" or bool(spec.get("demo", false)):
			continue
		if absf(float(spec["z"]) - c.y) < 1.0 and HazardMath.volley_warning(spec, tt, test.field.knobs_of(spec)):
			return true
	return false


func _human_boxed_within(c: Vector2, t0: float, dur: float, margin: float) -> bool:
	var tt := t0
	while tt <= t0 + dur:
		if _human_boxed_at(c, tt, margin):
			return true
		tt += 0.05
	return false


# Straight walk a->b at full speed starting at t_start: no plate lit
# under me at the moment I am on it, no wall / orb where I am at that
# moment, and any gate plane crossed inside the opening as I last saw
# it, before it can jump again.
# `bolt`: my own tile is about to fire and nothing fits, so ignore my own
# tile and the walls (a person runs); still never onto another lit plate.
func _human_walk_ok(field, a: Vector2, b: Vector2, t_start: float, margin: float, bolt: bool = false, own: Vector2 = Vector2.INF) -> bool:
	var dist := a.distance_to(b)
	var speed: float = Rules.player_speed(test.knobs)
	var steps := maxi(1, int(ceil(dist / 0.25)))
	for s in range(1, steps + 1):
		var u := float(s) / steps
		var q := a.lerp(b, u)
		var tt: float = t_start + dist * u / speed
		var on_own: bool = bolt and q.distance_to(own) < 1.0
		if not field.floor_at(q.x, q.y):
			return false   # nobody walks into a hole
		for dt in [-0.05, 0.05]:
			if not on_own and _human_lit(field, q, tt + dt):
				return false
			if not bolt and _human_boxed_at(q, tt + dt, minf(margin, HUMAN_MARGIN_WALL)):
				return false
	for spec in _near_specs:
		if String(spec["kind"]) != "gate" or bool(spec.get("demo", false)):
			continue
		var gz := float(spec["z"])
		if (a.y < gz) == (b.y < gz):
			continue
		var u := (gz - a.y) / (b.y - a.y)
		var t_cross: float = t_start + dist * u / speed
		if not clock.hazards_armed_at(t_cross):
			continue
		var seen_t: float = t_start - HUMAN_DELAY * clock.rate
		if clock.bar_at(t_cross) != clock.bar_at(seen_t):
			return false
		var x := lerpf(a.x, b.x, u)
		if absf(x - HazardMath.gate_opening_x(spec, seen_t, test.field.knobs_of(spec))) + margin > Rules.gate_gap(test.field.knobs_of(spec)) * 0.5:
			return false
	return true


# Debug (HUMAN_DEBUG=2): why each forward tile within reach is not a
# candidate right now.
func _human_reasons(field, here: Vector2, own: Vector2, t: float, line: float, z_front: float, speed: float) -> String:
	var out := []
	var bar_lo: int = field.bar_at_z(maxf(here.y - 5.0, field.plan_first_z()))
	for bar in range(maxi(1, bar_lo), clock.bar_count() + 1):
		var bz0: float = clock.z_at(clock.bar_start(bar))
		if bz0 > here.y + 5.0:
			break
		var depth: float = clock.z_at(clock.bar_end(bar)) - bz0
		for col in Rules.COLS:
			for row in Rules.ROWS:
				var c := Vector2(Rules.col_x(col), bz0 + (row + 0.5) * depth / Rules.ROWS)
				if c.y <= own.y + 0.5 or absf(c.x - here.x) > 2.5 or absf(c.y - here.y) > 4.5:
					continue
				var d := here.distance_to(c)
				var r := "OK"
				if c.y < line + 1.0:
					r = "behind_line"
				elif c.y > z_front:
					r = "past_front"
				elif not field.floor_at(c.x, c.y):
					r = "pit"
				elif not _human_landing_ok(field, c, t + d / speed, HUMAN_MARGIN):
					var lit := false
					for dt in [-0.05, 0.0, 0.15]:
						if _human_lit(field, c, t + d / speed + dt):
							lit = true
					r = "land_lit" if lit else "land_boxed"
				elif not _human_walk_ok(field, here, c, t, HUMAN_MARGIN):
					r = "walk"
				out.append("(%.0f,%.1f)=%s" % [c.x, c.y, r])
	return " ".join(out)


func _sample_monoliths(z_back: float) -> void:
	if _mono_z0 == INF:
		_mono_z0 = z_back
	var n: Vector2i = test.field.monoliths_in_view(z_back)
	_mono_samples += 1
	for side in 2:
		var none: bool = (n.x if side == 0 else n.y) == 0
		if none and _mono_run[side] < 0.0:
			_mono_run[side] = z_back
		elif not none and _mono_run[side] >= 0.0:
			_mono_close(side, z_back)
	if _mono_samples % 300 == 0:
		print("MONO z=%.0f left=%d right=%d" % [z_back, n.x, n.y])


func _mono_close(side: int, z_back: float) -> void:
	var length: float = z_back - _mono_run[side]
	if length > _mono_gap[side]:
		_mono_gap[side] = length
		_mono_gap_at[side] = _mono_run[side]
	_mono_run[side] = -1.0


func _print_monoliths() -> void:
	var z_back: float = clock.z_at(clock.song_time())
	for side in 2:
		if _mono_run[side] >= 0.0:
			_mono_close(side, z_back)
	print("MONOLITHS over %.0f m: longest stretch with none in view -- left %.1f m (from %.0f), right %.1f m (from %.0f); %d samples" % [
		z_back - _mono_z0, _mono_gap[0], _mono_gap_at[0] - _mono_z0, _mono_gap[1], _mono_gap_at[1] - _mono_z0, _mono_samples])


# Brief 5A's leash, over a whole clean run: a bot never dies, so nothing
# here is a reload or a respawn transition.
func _print_leash() -> void:
	var c = test.player.creature if test != null and test.player != null else null
	if c == null:
		return
	print("LEASH over the run: max foot-to-hip as drawn %.4f (planted %.4f) of reach %.4f; unclamped worst %.4f" % [
		c.max_reach_seen(), c.max_reach_planted(), c.reach(), c.max_raw()])


func _watch_speed() -> void:
	if test.state == test.State.RUN and not is_equal_approx(clock.rate, _seen_rate):
		_seen_rate = clock.rate
		print("SPEED x%.2f at bar %d (song %.2f, %d m, time_scale %.2f, music pitch_scale %.4f, pitch lock %s)" % [clock.rate, clock.current_bar(),
			clock.song_time(), test.distance_m, Engine.time_scale, test.music.pitch_scale,
			"on at %.4f, delay %.1f ms" % [clock._pitch_fx.pitch_scale, clock._lock_latency() * 1000.0] if clock._pitch_on else "off"])
	var dead: bool = test.state == test.State.DEAD
	if _was_dead and not dead:
		_rewind_ms = Time.get_ticks_msec()
		_rewind_checks = 0
	_was_dead = dead
	if _rewind_ms >= 0 and _rewind_checks < REWIND_CHECKS_MS.size() and Time.get_ticks_msec() - _rewind_ms >= int(REWIND_CHECKS_MS[_rewind_checks]):
		print("REWIND CHECK +%.1fs %s  time_scale %.2f" % [float(REWIND_CHECKS_MS[_rewind_checks]) / 1000.0, clock.clock_vs_song(), Engine.time_scale])
		_rewind_checks += 1
