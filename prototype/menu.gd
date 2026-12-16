extends Node3D
# ============================================================
# MAIN MENU (Phase E brief 1, section 7) — the first thing the game
# shows. It is NOT a flat screen with a picture of the game on it: it
# is the game's own world, running. A short strip of the stone field
# floats in the grey fog, two carved buildings stand behind it, and the
# creature stands on the strip facing the camera, breathing, pulsing on
# the song's beat and glancing around. The one open eye is the logo.
#
# Everything on screen is built from what already exists:
#   the strip       field.gd's tiles, the same size and the same
#                   Mats.tile() material (flat_mats.gd)
#   the fog         camera_rig.gd's backdrop gradient and its far
#                   silhouettes — the rig is instanced whole
#   the creature    creature.tscn, unchanged
#   the buttons     hud.gd's capsule button (Hud.capsule_button), the
#                   layered button of docs/concept/UI/ref-button-layers.png
#   THE LAYOUT      docs/concept/UI/ref-menu.png (2026-10-22, roadmap
#                   step 4): the title centred on top, the creature in
#                   the middle, PLAY big at the bottom between two round
#                   buttons (trophy = leaderboard, gear = settings), the
#                   name top right, BEST bottom left. The mockup's neon
#                   on black is the dropped synthwave look: its layout and
#                   its buttons are kept, its colours are the canyon's.
#   the colours     WorldPalette for the world, Palette for text
# No new colour, no new font, no image texture.
#
# WHAT THE BUTTONS DO
#   PLAY         starts the endless run at lap 0 (Rules.ENDLESS)
#   LEADERBOARD  the EXISTING leaderboard screen (ui/leaderboard_screen.gd)
#                in its distance mode: GLOBAL / MY COUNTRY, metres. Dim
#                with a note when this build has no Talo key.
#   SETTINGS     sound on/off, the nickname, and the EXISTING account
#                panel (ui/account_panel.gd: consent -> register / log
#                in -> manage / delete). No second account flow was
#                written and none may be.
#   DEV          the level select, only while Progress.UNLOCK_ALL
#
# TWO RULES THIS FILE OBEYS, both learned the hard way (see
# prototype/README.md):
#  - LOADING is painted BEFORE the blocking work. Tapping PLAY changes
#    scene to the run, which validates and builds a lap in one blocking
#    step. The label goes up, the code waits for a really painted frame
#    (with FrameMeter.LABEL_TIMEOUT_MS as the ceiling), and only then
#    changes scene. Copied from level_select.gd on purpose.
#  - The world is built ONE KIND PER FRAME (tiles, then buildings, then
#    the creature). The web renderer compiles a shader the first time
#    something using it is drawn, and that compile blocks the frame:
#    one new shader per frame instead of four in one.
#
# NO MUSIC HERE. The browser will not play audio before a tap anyway,
# and PLAY starts the song — the song's intro IS the run-up. So the
# beat squash is driven by beating BeatClock's own downbeat signal at
# the song's tempo, silently: the creature's pulse listens to that
# signal and nothing else in this scene does.
# ============================================================

const Rules := preload("res://prototype/rules.gd")
const SpeedRamp := preload("res://prototype/speed_ramp.gd")
const Mats := preload("res://prototype/flat_mats.gd")
const LapGen := preload("res://prototype/lap_gen.gd")
const CameraRig := preload("res://prototype/camera_rig.gd")
const Hud := preload("res://prototype/hud.gd")
const Field := preload("res://prototype/field.gd")
const Looks := preload("res://prototype/looks.gd")
const Scarf := preload("res://prototype/scarf.gd")
const Press := preload("res://prototype/press.gd")
const TimeOfDay := preload("res://prototype/time_of_day.gd")

const RUN_SCENE := "res://prototype/track_test.tscn"
const SELECT_SCENE := "res://prototype/level_select.tscn"
# Google Play wants the privacy policy reachable from inside the app (2026-12-16).
const PRIVACY_URL := "https://milko-ux.github.io/the-last-game-privacy/"

# ------------------------------------------------------------
# THE SHOT
# ------------------------------------------------------------
# The camera is the game's own rig (camera_rig.gd, FOV 44). Its window
# depth -- what the distance fade in flat_mats.gd measures from -- is
# solved from MENU_DISTANCE as before; the SHOT is the mockup's
# (docs/concept/UI/ref-menu.png, 2026-10-22): straight down the strip,
# low, and close enough that the creature is the hero of the screen
# (MENU_YAW_DEG / MENU_PITCH_DEG / MENU_CAM_DISTANCE, the rig's
# yaw_deg / pitch_deg / distance). The run's 24 / 42 / 32.5 is untouched.
# MENU_DISTANCE was 17 under the old 55-degree lens; x 1.29 for the
# 44-degree one.
const MENU_DISTANCE := 22.0
const MENU_YAW_DEG := 0.0
const MENU_PITCH_DEG := 22.0
const MENU_CAM_DISTANCE := 12.0
# The rig always looks straight down the field's centre line (its x is
# forced to 0), so the creature is moved off centre instead of the
# camera: the whole stage sits this far along +x (screen-right is world
# -x at this yaw). 3.6 put it right of the left-hand buttons; the
# mockup's layout (2026-10-22) puts it in the middle, under the title.
const STAGE_X := 0.0
# The strip, in units either side of the creature. The fog does the
# rest: flat_mats.gd fades anything more than 14 units ahead of the
# window's back edge and more than 2 behind it, so the strip has no
# visible end in either direction.
const STRIP_BACK := 12.0
const STRIP_AHEAD := 24.0
const ROW_DEPTH := Rules.BAR_LENGTH / Rules.ROWS   # 2 units, one tile row per beat
# The field is nine columns wide; the menu shows the middle five. Nine
# fills the frame edge to edge and reads as a road — five reads as the
# strip the brief asks for, floating with fog on both sides, and its two
# bright rims frame the creature instead of crossing the whole screen.
const STRIP_COLS := 5
const COL_FROM := (Rules.COLS - STRIP_COLS) / 2
const COL_TO := COL_FROM + STRIP_COLS - 1
const STRIP_HALF := STRIP_COLS * Rules.TILE * 0.5

# NO BUILDINGS (2026-10-22). Two grey carved buildings from the stone-
# and-fog look stood either side of the strip; the canyon replaced that
# look, and the mockup (docs/concept/UI/ref-menu.png) has open air there.
# Gone from the menu with their 12k triangles.

# The creature stands a little nearer the camera than the point the
# camera looks at, which drops it below the centre line and makes it
# bigger: a figure dead centre reads as a placeholder.
const CREATURE_Z := -3.0

# ------------------------------------------------------------
# THE GREETING (the idle)
# ------------------------------------------------------------
# It faces the lens, looks around, and hops now and then. All of it is
# creature.gd's own pose code driven from here — the body turn is the
# stand's yaw, the head and eye are set_look_target(), the hop is
# on_jump() over player3d.gd's own jump numbers. Nothing animates the
# creature but the creature.
#
# The script, in order, as [what, seconds]. Written out rather than
# rolled at random so it is the same every time Milko opens the menu and
# the same in a screenshot.
# 18 seconds round, three hops: one about every six. Two hops in twenty
# seconds read as asleep; a hop every two reads as a fidget.
const IDLE := [
	["greet", 2.4],
	["left", 2.0],
	["hop", 1.6],
	["greet", 1.6],
	["right", 2.0],
	["hop", 1.6],
	["greet", 1.4],
	["left", 1.8],
	["hop", 1.6],
	["greet", 2.0],
]
const BODY_TURN_DEG := 24.0     # how far the BODY turns on a look-around
const LOOK_SIDE_DEG := 58.0     # ... and how far off the lens the eye goes
const LOOK_DIST := 8.0          # how far away the thing it looks at is
const LOOK_EYE_Y := 1.1         # at about its own eye height
const TURN_LERP := 3.2          # the body turn eases at this rate per second

# The hop is the GAME's jump, scaled down: a greeting, not an escape.
# Airtime falls with it, so the one full turn still lands on the ground.
const Player3D := preload("res://prototype/player3d.gd")
const HOP_SCALE := 0.8
const HOP_V := Player3D.JUMP_VELOCITY_PX * Player3D.WORLD_PER_PX * HOP_SCALE
const HOP_G := Player3D.GRAVITY_PX * Player3D.WORLD_PER_PX

var _stage: Node3D
var _stand: Stand
var _creature: Node3D
var _overlay: Overlay
var _name_edit: LineEdit
var _build_step := 0
var _beat_t := 0.0
var _idle_step := 0
var _idle_t := 0.0
var _base_yaw := 0.0            # the yaw that faces the lens
var _turn := 0.0                # the body's current turn off it, degrees
var _turn_want := 0.0
var _alpha := 0.0             # the overlay fades up while the world is built

@onready var rig: Node3D = $CameraRig
@onready var account_panel: Node2D = $UI/AccountPanel
@onready var lb_screen: Node2D = $UI/LeaderboardScreen

# Which overlay is up. The 3D stays live behind all of them.
enum Sheet { NONE, SETTINGS, STATS }
var _panel: int = Sheet.NONE
var _editing_name := false

# Tap targets, recorded while drawing (the same pattern as ui.gd).
var _rects := {}
var _press := Press.new()
var _age := 0.0                 # seconds since the menu opened (the pop-in)
var _panel_age := 0.0           # seconds since the settings sheet opened
var _sw := {}                   # a switch's knob place, 0..1, eased toward its state
var _bursts := []               # [{"at": Vector2, "t0": float}] the register button's sparks
# THE SEASON CARD (2026-10-23): the board's page 0, read once when the
# menu opens -- the player's rank and the gap to the one above, or #1 to
# beat. "loading" / "ok" / "failed" / "off" (no Talo key). Fails quietly:
# the card just says LEADERBOARD.
var _season := {}
var _season_state := "loading"

# LOADING: the tap is taken, the label goes up, and the scene changes
# only once the label has really been painted.
var _loading := false
var _painted := 0
var _painted_at_tap := 0
var _loading_from := 0


# What creature.gd reads off its parent: move_dir, y, on_ground. The
# menu's creature never moves, so all three are their resting values.
class Stand extends Node3D:
	var move_dir := Vector2.ZERO
	var y := 0.0
	var on_ground := true
	var vy := 0.0
	var creature: Node3D = null


# The 2D layer. Node2D is the only thing that can draw, and the menu is
# one thing, so it draws through this and keeps its code in one file.
class Overlay extends Node2D:
	var menu: Node = null
	func _draw() -> void:
		if menu != null:
			menu.draw_overlay(self)


func _ready() -> void:
	FrameMeter.load_scene_started()
	# A page opened with a dev URL switch (?level=N, ?autoplay=1, ?live=1,
	# ?grad=1, ?scale=X — frame_meter.gd) wants the RUN, not the menu:
	# ?level=1 is still the fixed spot for a frame-time reading, and the
	# bot has to reach the run without a tap. The run scene reads them
	# itself, exactly as it did when it was the first scene.
	if FrameMeter.any_url_switch():
		print("MENU skipped: a dev URL switch asked for the run")
		get_tree().change_scene_to_file.call_deferred(RUN_SCENE)
		return
	# FIRST LAUNCH (2026-10-23, "zero menus before the first run"; Apple's
	# onboarding guidance: teach by playing). Until a run has been played
	# the game opens straight into one -- its TAP TO START and lap 0 are
	# the tutorial -- and this menu is what the first game over leads to.
	if not Progress.played:
		print("MENU skipped: first launch, straight into a run")
		get_tree().change_scene_to_file.call_deferred(RUN_SCENE)
		return
	RenderingServer.frame_post_draw.connect(_on_frame_drawn)
	_apply_render_scale()
	# The menu's copy of the run's light: the same direction, published
	# the same way (brief 6 section 1), so the strip's tiles and the
	# buildings are shaded here exactly as in the run.
	rig.publish_light($CreatureLight)
	TimeOfDay.light = $CreatureLight
	Looks.apply_world()   # the current look variant's fog and pillars (looks.gd)

	_stage = Node3D.new()
	_stage.position = Vector3(STAGE_X, 0.0, 0.0)
	add_child(_stage)

	# The window the camera frames. Its depth is what sets the camera's
	# distance, so it is solved from MENU_DISTANCE rather than picked.
	var depth: float = Rules.BAR_LENGTH * ((MENU_DISTANCE - CameraRig.CAMERA_DISTANCE_AT_2_2)
		/ CameraRig.CAMERA_DISTANCE_PER_BAR + 2.2)
	rig.set_window_depth(depth)
	rig.set_window(-depth * 0.5)        # so the rig looks at z = 0, where the creature stands
	rig.yaw_deg = MENU_YAW_DEG
	rig.pitch_deg = MENU_PITCH_DEG
	rig.distance = MENU_CAM_DISTANCE

	_overlay = Overlay.new()
	_overlay.menu = self
	$UI.add_child(_overlay)
	_name_edit = _make_name_edit()
	$UI.add_child(_name_edit)
	account_panel.closed.connect(func() -> void: _overlay.queue_redraw())
	lb_screen.closed.connect(func() -> void: _overlay.queue_redraw())
	# JOIN on the board: the same account panel SETTINGS opens.
	lb_screen.join_requested.connect(func() -> void:
		lb_screen.close()
		account_panel.open())
	# A best run that has not reached the board yet goes up as soon as the
	# player is signed in — now, or the moment they register in SETTINGS.
	Talo.auth_changed.connect(_post_best)
	_post_best()
	_fetch_season()
	# PLAY STATS (STEP_6_BRIEF_RETURNS.md): asked once, the first time the
	# menu opens unanswered. Only with a Talo key: without one there is
	# nowhere to send them, so nothing to ask.
	if Talo.configured() and Consent.stats_unasked():
		_panel = Sheet.STATS
		_panel_age = 0.0

	if FrameMeter.enabled():
		$UI.add_child(FrameMeter.new())
	print("MENU season %d, best %d m, %s" % [LapGen.SEASON_SEED,
		Progress.best_distance_for(LapGen.SEASON_SEED),
		"signed in as " + Talo.identifier if Talo.logged_in() else "guest"])


# The run scales the 3D down on a phone (track_test.gd RENDER SCALE).
# The menu draws the same shaders over the same screen, so it does the
# same thing — and the 2D overlay stays at full resolution either way.
func _apply_render_scale() -> void:
	var sc := 0.75 if (OS.has_feature("web") or OS.has_feature("mobile")) else 1.0
	get_viewport().scaling_3d_scale = sc


func _on_frame_drawn() -> void:
	_painted += 1


# ------------------------------------------------------------
# BUILDING THE WORLD — one kind per frame
# ------------------------------------------------------------
func _build_next() -> void:
	match _build_step:
		0:
			_build_strip()
		1:
			_build_creature()
		2:
			_warm_dust()
		3:
			_build_shadows()
		4:
			FrameMeter.load_mark("menu", "", true)
			FrameMeter.load_done()
	_build_step += 1


# The field's own tiles: same size, same material, same outer-rim flag,
# so the strip is the field — not something that looks like it.
func _build_strip() -> void:
	var rows := int(round((STRIP_BACK + STRIP_AHEAD) / ROW_DEPTH))
	var half := Vector3(Rules.TILE, Field.THICK, ROW_DEPTH) * 0.5
	for col in range(COL_FROM, COL_TO + 1):
		# Which x side of this column is the strip's bright outer rim.
		var outer := Vector2(1.0 if col == COL_FROM else 0.0, 1.0 if col == COL_TO else 0.0)
		for row in rows:
			var mi := MeshInstance3D.new()
			var bm := BoxMesh.new()
			bm.size = Vector3(Rules.TILE, Field.THICK, ROW_DEPTH)
			mi.mesh = bm
			mi.material_override = Mats.tile(0, half, outer)
			mi.position = Vector3(Rules.col_x(col), -Field.THICK * 0.5,
				-STRIP_BACK + (row + 0.5) * ROW_DEPTH)
			_stage.add_child(mi)


func _build_creature() -> void:
	_stand = Stand.new()
	# Square to the lens. The model's eye looks down +z — the way the
	# player runs, which is AWAY from the camera — so the stand is turned
	# half a turn plus the camera's own bearing (its yaw off the field
	# axis), and the eye comes back down the lens.
	_base_yaw = PI + deg_to_rad(MENU_YAW_DEG)
	_stand.rotation.y = _base_yaw
	_stand.position.z = CREATURE_Z
	_stage.add_child(_stand)
	_creature = load("res://prototype/creature.tscn").instantiate()
	_stand.add_child(_creature)
	# The scarf, always: before it is earned it is the teaser (the label
	# over the creature, _draw_scarf_teaser), after it it is simply worn.
	_creature.wear_scarf(true)
	_stand.creature = _creature
	_begin_idle("greet")


# The creature's drop shadow (brief 6 section 2): the run's own shadow
# system with one caster. Its own build frame: a MultiMesh is its own
# pipeline variant, so its first draw is a shader compile like the rest.
func _build_shadows() -> void:
	var sh: MultiMeshInstance3D = load("res://prototype/shadows.gd").new()
	sh.name = "Shadows"
	sh.creature = _creature
	add_child(sh)


# The landing's dust puff has a material of its own, and the web renderer
# compiles a material the first time something using it is DRAWN — in the
# run that is what prewarm.gd is for, and the same rule holds here or the
# first hop's landing is a hitch. One invisible copy, drawn once, from
# prewarm's own code rather than a second copy of it.
func _warm_dust() -> void:
	var warm: Node3D = load("res://prototype/prewarm.gd").new()
	_stage.add_child(warm)
	warm.global_position = _stand.global_position
	warm.warm_bursts([_creature.dust()])
	warm.step()


func _camera_point() -> Vector3:
	var cam := get_viewport().get_camera_3d()
	return cam.global_position if cam != null else Vector3(0.0, 8.0, -14.0)


# WHY THE LOOK TARGET IS MOVED BEFORE IT IS HANDED OVER.
# creature.gd measures the angle to its target in WORLD space and then
# applies it as a yaw in its OWN frame. In the run those are the same
# frame — player3d never rotates — so it is exactly right there. The
# menu's creature IS rotated (it is turned to face the camera), so a
# world point would come out as a yaw off by that whole rotation: the
# first build of this screen had it looking a quarter-turn wide, which
# is the "it stands in profile" Milko saw. The target is therefore
# rotated into the stand's frame first, and the creature then does the
# same sum it does in the run.
func _look_point(world: Vector3) -> Vector3:
	if _stand == null:
		return world
	var here: Vector3 = _stand.global_position
	return here + _stand.global_transform.basis.inverse() * (world - here)


# A point LOOK_DIST away, `off` degrees to one side of the lens, at eye
# height: something off in the fog for it to look at.
func _side_point(off_deg: float) -> Vector3:
	var here: Vector3 = _stand.global_position
	var to_cam := _camera_point() - here
	to_cam.y = 0.0
	if to_cam.length() < 0.001:
		to_cam = Vector3.BACK
	var dir := to_cam.normalized().rotated(Vector3.UP, deg_to_rad(off_deg))
	return here + dir * LOOK_DIST + Vector3(0.0, LOOK_EYE_Y, 0.0)


# ------------------------------------------------------------
# THE GREETING, one step at a time
# ------------------------------------------------------------
func _begin_idle(what: String) -> void:
	if _creature == null:
		return
	match what:
		"left":
			_turn_want = BODY_TURN_DEG
			_creature.set_look_target(_look_point(_side_point(LOOK_SIDE_DEG)))
		"right":
			_turn_want = -BODY_TURN_DEG
			_creature.set_look_target(_look_point(_side_point(-LOOK_SIDE_DEG)))
		"hop":
			_turn_want = 0.0
			_creature.set_look_target(_look_point(_camera_point()))
			_hop()
		_:
			_turn_want = 0.0
			_creature.set_look_target(_look_point(_camera_point()))


func _tick_idle(delta: float) -> void:
	if _creature == null:
		return
	_idle_t += delta
	if _idle_t >= float(IDLE[_idle_step][1]):
		_idle_t = 0.0
		_idle_step = (_idle_step + 1) % IDLE.size()
		_begin_idle(String(IDLE[_idle_step][0]))
	# The body eases after the head instead of snapping with it.
	_turn = lerpf(_turn, _turn_want, 1.0 - exp(-TURN_LERP * delta))
	_stand.rotation.y = _base_yaw + deg_to_rad(_turn)
	# The hop, run exactly as player3d runs it: the same launch speed and
	# gravity scaled by HOP_SCALE, the creature told once at take-off.
	# It lands itself — the landing squash, the footfall and the dust
	# puff are creature.gd noticing on_ground come back.
	if not _stand.on_ground:
		_stand.vy -= HOP_G * delta
		_stand.y += _stand.vy * delta
		if _stand.y <= 0.0:
			_stand.y = 0.0
			_stand.vy = 0.0
			_stand.on_ground = true
		_stand.position.y = _stand.y


func _hop() -> void:
	if not _stand.on_ground:
		return
	_stand.on_ground = false
	_stand.vy = HOP_V
	_creature.on_jump(2.0 * HOP_V / HOP_G)


# ------------------------------------------------------------
# PER FRAME
# ------------------------------------------------------------
func _process(delta: float) -> void:
	if _painted >= 1:
		FrameMeter.first_frame_painted()
	if _build_step <= 4:
		_build_next()
	_alpha = minf(1.0, _alpha + delta * 2.2)

	# The silent beat (see the header): the creature's squash is wired
	# to BeatClock.downbeat, so the menu beats it at the song's tempo.
	var bar_s: float = maxf(BeatClock.beat_interval, 0.2) * 4.0
	_beat_t += delta
	if _beat_t >= bar_s:
		_beat_t -= bar_s
		BeatClock.downbeat.emit(0)

	_tick_idle(delta)
	_age += delta
	_panel_age += delta
	for key in _sw:
		_sw[key] = move_toward(float(_sw[key]), 1.0 if _switch_on(key) else 0.0, delta * 6.0)
	_bursts = _bursts.filter(func(b): return _age - float(b.t0) < Hud.BURST_T)

	if _loading:
		_tick_loading()
	_overlay.queue_redraw()


# ------------------------------------------------------------
# LOADING (the rule: paint the label, THEN do the blocking work)
# ------------------------------------------------------------
func _begin_loading() -> void:
	_loading = true
	_painted_at_tap = _painted
	_loading_from = Time.get_ticks_msec()
	FrameMeter.load_begin()
	_overlay.queue_redraw()


func _tick_loading() -> void:
	var waited := Time.get_ticks_msec() - _loading_from
	if _painted - _painted_at_tap < 2 and waited < FrameMeter.LABEL_TIMEOUT_MS:
		return
	if _painted - _painted_at_tap < 2:
		push_warning("MENU LOADING: no painted frame after %d ms; carrying on" % waited)
		FrameMeter.first_frame_painted()
	FrameMeter.load_label_painted(_painted - _painted_at_tap < 2)
	set_process(false)
	get_tree().change_scene_to_file.call_deferred(RUN_SCENE)


func _play() -> void:
	if _loading:
		return
	Rules.ENDLESS = true
	Rules.START_LAP = 0
	SpeedRamp.enabled = true    # the real run: the speed ramp (prototype/speed_ramp.gd)
	_begin_loading()


# ------------------------------------------------------------
# INPUT
# ------------------------------------------------------------
func _overlay_open() -> bool:
	return account_panel.visible or lb_screen.visible


# Section 8: the stored best goes to the board once (Talo.post_best_distance
# does nothing when it is already there). Fire-and-forget; the menu has no
# rank line to show, the end screen does.
func _fetch_season() -> void:
	if not Talo.configured():
		_season_state = "off"
		return
	var res: Dictionary = await Talo.get_entries(Talo.DISTANCE_BOARD, 0)
	if not res.ok:
		_season_state = "failed"
		return
	var entries: Array = res.data.get("entries", [])
	_season = {}
	_season["scores"] = entries.map(func(e): return float(e.get("score", 0.0)))
	if not entries.is_empty():
		_season["top_name"] = str(entries[0].get("playerAlias", {}).get("identifier", "?"))
		_season["top_m"] = int(float(entries[0].get("score", 0.0)))
	for i in entries.size():
		if int(entries[i].get("playerAlias", {}).get("id", -2)) == Talo.alias_id:
			_season["rank"] = i + 1
			_season["my_m"] = int(float(entries[i].get("score", 0.0)))
			if i > 0:
				_season["above_m"] = int(float(entries[i - 1].get("score", 0.0)))
			break
	var rank := int(_season.get("rank", 0))
	_season["dot"] = rank > 0 and Progress.lb_seen_rank > 0 and rank > Progress.lb_seen_rank
	_season_state = "ok"


func _post_best() -> void:
	var line: String = await Talo.post_best_distance(LapGen.SEASON_SEED)
	if line != "":
		print("MENU posted best: %s" % line)


func _input(event: InputEvent) -> void:
	if _overlay_open() or _loading:
		return
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_ESCAPE:
		# The stats question waits for an answer: no way round it but YES or NO.
		if _panel != Sheet.NONE and _panel != Sheet.STATS:
			_close_panel()
		return
	# A button acts when the finger lifts on it (press.gd); a tap that
	# lands on no button closes the settings sheet, as before.
	var down := Press.is_down(event)
	if down and _editing_name:
		_finish_name_edit()
	var tapped := _press.feed(event, _rects)
	if tapped != "":
		_tap(tapped)
	elif down and _press.key == "" and _panel == Sheet.SETTINGS and not _settings_rect.has_point(_event_pos(event)):
		_close_panel()   # a tap beside the panel closes it; one on its empty glass does not


func _event_pos(event: InputEvent) -> Vector2:
	if event is InputEventScreenTouch or event is InputEventMouseButton:
		return event.position
	return Vector2(-1, -1)


func _tap(what: String) -> void:
	match what:
		"play":
			_play()
		"leaderboard":
			if Talo.configured():
				# Seen: the red dot goes until the rank drops again.
				Progress.set_lb_seen_rank(int(_season.get("rank", 0)))
				_season["dot"] = false
				lb_screen.open_distance()
		"settings", "name_chip":
			_panel = Sheet.SETTINGS
			_panel_age = 0.0
		"close":
			_close_panel()
		"effects_on":
			Progress.set_effects(true)
		"effects_off":
			Progress.set_effects(false)
		"music_on":
			Progress.set_music(true)
		"music_off":
			Progress.set_music(false)
		"random":
			Profile.reroll()
		"edit", "name_field":
			if not Profile.claimed:
				_begin_name_edit()
		"account":
			if Talo.logged_in():
				account_panel.open()
			else:
				# The register button: sparks on the lift, then the panel.
				_bursts.append({"at": _register_go, "t0": _age})
				get_tree().create_timer(0.32).timeout.connect(account_panel.open)
		"effects_toggle":
			Progress.set_effects(not Progress.effects_on)
		"music_toggle":
			Progress.set_music(not Progress.music_on)
		"stats_toggle":
			Consent.set_stats(not Consent.stats_yes())
			Talo.send_play_note(true)
		"stats_yes", "stats_no":
			Consent.set_stats(what == "stats_yes")
			print("MENU play stats: %s" % ("yes" if Consent.stats_yes() else "no"))
			Talo.send_play_note(true)
			_panel = Sheet.NONE
		"stats_on", "stats_off":
			if (what == "stats_on") != Consent.stats_yes():
				Consent.set_stats(what == "stats_on")
				Talo.send_play_note(true)
		"privacy":
			OS.shell_open(PRIVACY_URL)
		"dev":
			get_tree().change_scene_to_file.call_deferred(SELECT_SCENE)


func _close_panel() -> void:
	if _editing_name:
		_finish_name_edit()
	_panel = Sheet.NONE


# ------------------------------------------------------------
# THE NICKNAME (Profile — the local guest name, no account needed)
# ------------------------------------------------------------
func _make_name_edit() -> LineEdit:
	var e := LineEdit.new()
	e.max_length = Profile.MAX_LENGTH
	e.visible = false
	e.alignment = HORIZONTAL_ALIGNMENT_CENTER
	var box := StyleBoxFlat.new()
	box.bg_color = Color(0, 0, 0, 0.45)
	box.border_color = Color(WorldPalette.ACTION.lightened(0.3), 0.9)
	box.set_border_width_all(1)
	e.add_theme_stylebox_override("normal", box)
	e.add_theme_stylebox_override("focus", box)
	e.add_theme_color_override("font_color", Color.WHITE)
	e.add_theme_color_override("caret_color", WorldPalette.ACTION.lightened(0.3))
	e.add_theme_font_size_override("font_size", 20)
	e.text_submitted.connect(func(_t: String) -> void: _finish_name_edit())
	return e


func _begin_name_edit() -> void:
	var rect: Rect2 = _rects.get("name_field", Rect2())
	if rect.size.x <= 0.0:
		return
	_editing_name = true
	_name_edit.text = Profile.username
	_name_edit.position = rect.position
	_name_edit.size = rect.size
	_name_edit.visible = true
	_name_edit.grab_focus()
	_name_edit.select_all()


func _finish_name_edit() -> void:
	if not _editing_name:
		return
	_editing_name = false
	Profile.set_username(_name_edit.text)
	_name_edit.visible = false
	_name_edit.release_focus()


# ------------------------------------------------------------
# DRAWING — called by the Overlay child, which is the only Node2D here
# ------------------------------------------------------------
# THE PHONE'S REAL SIZES. The 2D canvas is 540 units tall whatever the
# screen is (project.godot: 960x540, stretch canvas_items), and the test
# iPhone hands the game 1179 device pixels at 3 per point — so one canvas
# unit is 0.73 pt and the brief's "tap targets >= 48 pt" means
# TAP_MIN units, not 48. Every button below is at least that tall.
# MARGIN also has to clear the notch, which in landscape eats about 44 pt
# off one side.
const TAP_MIN := 66.0
const MARGIN := 88.0
const BOTTOM := 30.0            # clear of the home indicator (~22 pt)

func draw_overlay(c: CanvasItem) -> void:
	_rects = {}
	var screen := get_viewport().get_visible_rect().size
	var font := ThemeDB.fallback_font

	# Landscape only, the same words the run uses (ui/ui.gd).
	if screen.y > screen.x:
		Hud.centre_text(c, font, "ROTATE YOUR PHONE", Vector2(screen.x * 0.5, screen.y * 0.5 - 24), 26, Color.WHITE)
		Hud.centre_text(c, font, "This one is played sideways", Vector2(screen.x * 0.5, screen.y * 0.5 + 18), 16, Palette.TEXT)
		return

	if _loading:
		c.draw_rect(Rect2(Vector2.ZERO, screen), Color(0.04, 0.05, 0.08, 0.86), true)
		Hud.centre_text(c, font, "LOADING", screen * 0.5, 26, Palette.GOAL)
		Hud.centre_text(c, font, "building the course", screen * 0.5 + Vector2(0, 30), 12,
			Color(Palette.TEXT.r, Palette.TEXT.g, Palette.TEXT.b, 0.8))
		return

	# The leaderboard is a whole screen, not a sheet: while it is up the
	# menu draws nothing of its own, and the world stays live behind it.
	# Not even the dim: this Overlay is added after the leaderboard, so it
	# draws OVER it, and a dim here was a 60 % dark sheet over every row
	# (2026-09-29, "barely visible" on the phone). The screen dims itself.
	# The account panel the same (2026-10-23): with the menu centred, its
	# title and PLAY were drawn straight over the panel's card.
	if lb_screen.visible or account_panel.visible:
		return

	var a := _alpha
	_draw_title(c, screen, font, a)
	_draw_buttons(c, screen, font, a)
	_draw_season_card(c, screen, font, a)
	_draw_name_chip(c, screen, font, a)
	_draw_scarf_teaser(c, font, a)
	if Progress.UNLOCK_ALL:
		var dev := Rect2(Vector2(screen.x - MARGIN - 86.0, TOP + 76.0), Vector2(86.0, 48.0))
		_rects["dev"] = dev
		Hud.button(c, dev, "DEV", "glass", _press.state("dev"), 13, 0.6 * a)
	# The settings sheet dims the menu behind it.
	if _panel == Sheet.SETTINGS:
		var dim := Color(0.05, 0.04, 0.09, 0.62 * Hud.rise(_panel_age, 0.0, 0.4))
		var clear := Color(dim, 0.0)
		c.draw_polygon(PackedVector2Array([Vector2.ZERO, Vector2(screen.x, 0), screen, Vector2(0, screen.y)]),
			PackedColorArray([Color(dim, dim.a * 0.25), dim, dim, Color(dim, dim.a * 0.25)]))
		# The sheet is modal: the menu's own buttons are behind it, so
		# their tap targets are dropped and only the sheet's are live.
		_rects = {}
		_draw_settings(c, screen, font)
	elif _panel == Sheet.STATS:
		c.draw_rect(Rect2(Vector2.ZERO, screen), Color(0.05, 0.04, 0.09, 0.6), true)
		_rects = {}
		_draw_stats_question(c, screen, font)
	for b in _bursts:
		Hud.burst(c, b.at, _age - float(b.t0), 8, Color(1, 1, 1), Hud.UI_GOLD, 70.0)


# ------------------------------------------------------------
# THE MENU IN DIRECTION C (STEP_6_BRIEF_UI_C.md section 2, 2026-12-14;
# the menu lab, https://claude.ai/artifact/7Ekf9U6XEejzBGTAqDF7LG).
# An asymmetric grid on the notch-safe margins: the title top-left in ink
# straight on the sky, the profile top-right, the season bottom-left,
# PLAY bottom-right, the scarf teaser over the creature. Everything
# arrives on a stagger (Hud.rise: a fade and a 14-unit rise); every tap
# target is live from the first frame.
# ------------------------------------------------------------
const TOP := 40.0
const STAGGER := {"kicker": 0.0, "title": 0.06, "profile": 0.2, "season": 0.28, "play": 0.34, "teaser": 0.45}

# Fade + rise for one element: sets the transform, returns its alpha.
func _enter(c: CanvasItem, key: String, at: Vector2, k := 1.0) -> float:
	var r := Hud.rise(_age, float(STAGGER.get(key, 0.0)), 0.7)
	Hud.push_off(c, at, k, Vector2(0.0, (1.0 - r) * 14.0))
	return r


# THE TITLE: a mono kicker, then The Last Game (Game in a light weight),
# ink on the pale sky -- no outline needed.
func _draw_title(c: CanvasItem, screen: Vector2, _font: Font, a: float) -> void:
	var x := MARGIN
	var ka := _enter(c, "kicker", Vector2(x, TOP))
	Hud.label(c, "Endless run · season 1", Vector2(x + 2.0, TOP + 16.0), 12, Color(Hud.UI_INK, 0.7 * a * ka), 2.2)
	Hud.pop_t(c)
	var ta := _enter(c, "title", Vector2(x, TOP + 60.0))
	var ink := Color(Hud.UI_INK, 0.96 * a * ta)
	var w := Hud.tracked(c, Hud.geist(700), "The Last", Vector2(x, TOP + 76.0), 64, -3.4, ink)
	Hud.tracked(c, Hud.geist(300), "Game", Vector2(x + w + 16.0, TOP + 76.0), 64, -3.4, ink)
	Hud.pop_t(c)


# PLAY, bottom right: the one paper-white body on the screen. "Play" big,
# and in mono on its right what the run will be (the start lap and the
# speed ramp's start speed). A slow light sweeps it; a press tightens it
# and rings it sage (Hud.capsule_button PRESSED).
const PLAY_SIZE := Vector2(340.0, 92.0)
const SWEEP_EVERY := 3.6

func _draw_buttons(c: CanvasItem, screen: Vector2, _font: Font, a: float) -> void:
	var play := Rect2(Vector2(screen.x - MARGIN - PLAY_SIZE.x, screen.y - BOTTOM - PLAY_SIZE.y), PLAY_SIZE)
	_rects["play"] = play
	var ps := _press.state("play")
	var pa := _enter(c, "play", play.get_center(), _press.scale("play")) * a
	var body := Hud.UI_PAPER.darkened(0.045)
	Hud.capsule_button(c, play, body, body.darkened(0.03), pa, 0.0, ps)
	var t := fmod(maxf(_age - 1.4, 0.0), SWEEP_EVERY)
	if _age > 1.4 and t < 1.5:
		Hud.sweep(c, play, lerpf(-0.3, 1.3, t / 1.5), Color(1, 1, 1, 0.95 * pa), 110.0)
	Hud.tracked(c, Hud.geist(700), "Play", play.position + Vector2(30.0, 60.0), 42, -1.8, Color(Hud.UI_INK, pa))
	var meta_col := Color(Hud.UI_INK, 0.55 * pa)
	var lap := "LAP %d" % Rules.START_LAP
	var spd := "× %.2f" % SpeedRamp.run_speed(1)
	Hud.label(c, lap, Vector2(play.end.x - 26.0 - Hud.label_width(lap, 11), play.position.y + 40.0), 11, meta_col)
	Hud.label(c, spd, Vector2(play.end.x - 26.0 - Hud.label_width(spd, 11), play.position.y + 60.0), 11, meta_col)
	Hud.pop_t(c)


# THE SEASON, bottom left (the leaderboard's door): THIS SEASON in gold
# mono, the line, the gap in mono, and a thin gold meter -- the player's
# best against #1's -- that fills on arrival. The whole panel is the
# button. A red dot when someone has passed the player since they last
# opened the board (a badge, never a popup).
#   ranked     YOU #12 · 38 m TO #11   (or YOU LEAD)
#   not yet    #1 VoidHusk · 609 m TO BEAT
const SEASON_SIZE := Vector2(330.0, 120.0)

func _draw_season_card(c: CanvasItem, screen: Vector2, _font: Font, a: float) -> void:
	var card := Rect2(Vector2(MARGIN, screen.y - BOTTOM - SEASON_SIZE.y), SEASON_SIZE)
	var on := _season_state != "off"
	if on:
		_rects["leaderboard"] = card
	var st := _press.state("leaderboard", on)
	var sa := _enter(c, "season", card.get_center(), _press.scale("leaderboard")) * a
	Hud.capsule_button(c, card, Hud.GLASS_TOP, Hud.GLASS_BOTTOM, sa, 0.0, st)
	var o := card.position
	var gold := Color(Hud.UI_GOLD, sa * (0.5 if not on else 1.0))
	Hud.label(c, "This season", o + Vector2(18.0, 26.0), 11, gold, 2.0)
	var line := "Leaderboard"
	var sub := ""
	var best := Progress.best_distance_for(LapGen.SEASON_SEED)
	var fill := -1.0
	if _season_state == "loading":
		sub = "loading…"
	elif _season_state == "failed":
		sub = "can't load · tap to retry"
	elif _season_state == "ok":
		var rank := int(_season.get("rank", 0))
		var top_m := int(_season.get("top_m", 0))
		if rank == 1:
			line = "You lead the season"
			sub = "#1 · " + Hud.metres(int(_season["my_m"]))
			fill = 1.0
		elif rank > 1:
			line = "You  #%d" % rank
			sub = "%s to #%d" % [Hud.metres(int(_season["above_m"]) - int(_season["my_m"]) + 1), rank - 1]
			fill = float(_season["my_m"]) / maxf(1.0, float(top_m))
		elif _season.has("top_name"):
			line = "#1  %s" % _season["top_name"]
			sub = "%s to beat" % Hud.metres(top_m)
			fill = float(best) / maxf(1.0, float(top_m)) if best > 0 else 0.0
		else:
			line = "Nobody yet"
			sub = "be the first on the board"
	c.draw_string(Hud.geist(650), o + Vector2(18.0, 56.0), line, HORIZONTAL_ALIGNMENT_LEFT, card.size.x - 36.0, 21, Color(Hud.UI_TXT, sa))
	c.draw_string(Hud.mono(400), o + Vector2(18.0, 78.0), sub, HORIZONTAL_ALIGNMENT_LEFT, card.size.x - 36.0, 13, Color(Hud.UI_MUTE, Hud.UI_MUTE.a * sa))
	if fill >= 0.0:
		var bar := Rect2(o + Vector2(18.0, 93.0), Vector2(card.size.x - 36.0, 3.0))
		c.draw_rect(bar, Color(1, 1, 1, 0.12 * sa), true)
		var f := clampf(fill, 0.0, 1.0) * Hud.rise(_age, 0.7, 1.2)
		c.draw_rect(Rect2(bar.position, Vector2(bar.size.x * f, bar.size.y)), gold, true)
		if best > 0 and _season.has("top_m"):
			var cap := "you %d · #1 %d" % [best, int(_season["top_m"])]
			Hud.label(c, cap, Vector2(bar.end.x - Hud.label_width(cap, 10, 1.0), bar.end.y + 15.0), 10, Color(Hud.UI_MUTE, 0.8 * sa), 1.0)
	if bool(_season.get("dot", false)):
		var dot := card.position + Vector2(card.size.x - 16.0, 16.0)
		c.draw_circle(dot, 6.0, Color(0.93, 0.2, 0.25, sa), true, -1.0, true)
	Hud.pop_t(c)


# The gear: a disc, eight teeth, a hole in the middle in the glass colour.
func _draw_gear(c: CanvasItem, at: Vector2, col: Color, hole: Color, r := 1.0) -> void:
	for i in 8:
		var t := TAU * i / 8.0
		var d := Vector2(cos(t), sin(t))
		var s := Vector2(-d.y, d.x)
		c.draw_colored_polygon(PackedVector2Array([at + d * 9.0 * r - s * 3.6 * r, at + d * 15.0 * r - s * 2.6 * r,
			at + d * 15.0 * r + s * 2.6 * r, at + d * 9.0 * r + s * 3.6 * r]), col)
	c.draw_circle(at, 11.0 * r, col)
	c.draw_circle(at, 4.6 * r, hole)


# THE SCARF TEASER until the scarf is earned: a small glass tag in mono
# with a breathing sage dot, on the right, sitting on PLAY and lined up
# with its right edge (Milko 2026-12-14: over the creature's head it took
# too much room). The menu creature still wears the scarf as the preview.
func _draw_scarf_teaser(c: CanvasItem, _font: Font, a: float) -> void:
	if Progress.scarf_unlocked:
		return
	var screen := c.get_viewport_rect().size
	var text := "Scarf unlocks at %s" % Hud.metres(Scarf.UNLOCK_M).replace(" 000 m", " km")
	var w := Hud.label_width(text, 11, 1.6) + 50.0
	var right := screen.x - MARGIN
	var play_top := screen.y - BOTTOM - PLAY_SIZE.y
	var tag := Rect2(Vector2(right - w, play_top - 12.0 - 34.0), Vector2(w, 34.0))
	var ta := _enter(c, "teaser", tag.get_center()) * a
	Hud.capsule_button(c, tag, Hud.GLASS_TOP, Hud.GLASS_BOTTOM, 0.92 * ta)
	var dot := tag.position + Vector2(19.0, 17.0)
	var breathe := 0.55 + 0.45 * (0.5 + 0.5 * cos(_age * TAU / 1.6))
	c.draw_circle(dot, 7.5, Color(Hud.UI_SAGE, 0.22 * ta * breathe), true, -1.0, true)
	c.draw_circle(dot, 3.2, Color(Hud.UI_SAGE, ta), true, -1.0, true)
	Hud.label(c, text, tag.position + Vector2(34.0, 21.5), 11, Color(Hud.UI_TXT, ta), 1.6)
	Hud.pop_t(c)


# THE PROFILE, top right (settings, the nickname and the account behind
# one corner button): a dot (sage when signed in), the name, a gear in a
# hairline square. A tap opens SETTINGS.
func _draw_name_chip(c: CanvasItem, screen: Vector2, _font: Font, a: float) -> void:
	var label := Profile.username
	var w: float = Hud.geist(600).get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, 17).x + 104.0
	var chip := Rect2(Vector2(screen.x - MARGIN - w, TOP), Vector2(w, 60.0))
	_rects["name_chip"] = chip.grow_individual(0, 3, 0, 3)
	var cs := _press.state("name_chip")
	var ca := _enter(c, "profile", chip.get_center(), _press.scale("name_chip")) * a
	Hud.capsule_button(c, chip, Hud.GLASS_TOP, Hud.GLASS_BOTTOM, ca, 0.0, cs)
	var mid := chip.position.y + chip.size.y * 0.5
	var dot_col: Color = Hud.UI_SAGE if Talo.logged_in() else Hud.UI_MUTE
	c.draw_circle(Vector2(chip.position.x + 22.0, mid), 3.6, Color(dot_col, dot_col.a * ca), true, -1.0, true)
	c.draw_string(Hud.geist(600), Vector2(chip.position.x + 36.0, mid + 6.0), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 17, Color(Hud.UI_TXT, ca))
	var box := Rect2(Vector2(chip.end.x - 50.0, mid - 20.0), Vector2(40.0, 40.0))
	Hud._outline(c, box, 9.0, Color(Hud.UI_LINE, Hud.UI_LINE.a * ca), 1.5)
	_draw_gear(c, box.get_center(), Color(Hud.UI_TXT, 0.92 * ca), Color(0.1, 0.09, 0.17, ca), 0.72)
	Hud.pop_t(c)


# ------------------------------------------------------------
# SETTINGS IN C (STEP_6_BRIEF_UI_C.md section 3): a smoked-glass panel
# sliding in from the right, the world still visible on the left. Rows
# with mono sub-labels and switches (the whole row is the switch); the
# name; and the account row -- for a player not signed in, THE REGISTER
# BUTTON (Hud.register_button, v2): the rank their best would take, as a
# number that rolls down each time the panel opens.
# ------------------------------------------------------------
const SETTINGS_W := 500.0
var _settings_rect := Rect2()
var _register_go := Vector2.ZERO   # where the register button's arrow is (the burst starts there)

func _switch_on(key: String) -> bool:
	match key:
		"effects":
			return Progress.effects_on
		"music":
			return Progress.music_on
		"stats":
			return Consent.stats_yes()
	return false


func _switch_t(key: String) -> float:
	if not _sw.has(key):
		_sw[key] = 1.0 if _switch_on(key) else 0.0
	var t := float(_sw[key])
	return t * t * (3.0 - 2.0 * t)


func _draw_settings(c: CanvasItem, screen: Vector2, _font: Font) -> void:
	var slide := Hud.rise(_panel_age, 0.0, 0.55)
	var panel := Rect2(Vector2(screen.x - 20.0 - SETTINGS_W + (1.0 - slide) * (SETTINGS_W + 40.0), 16.0), Vector2(SETTINGS_W, screen.y - 32.0))
	_settings_rect = panel
	Hud.card(c, panel)
	var x0 := panel.position.x + 28.0
	var x1 := panel.end.x - 74.0                # the notch side keeps its margin
	var y := panel.position.y
	Hud.tracked(c, Hud.geist(650), "Settings", Vector2(x0, y + 56.0), 28, -1.2, Hud.UI_TXT)
	var close := Rect2(Vector2(x1 - 48.0, y + 22.0), Vector2(48.0, 48.0))
	_rects["close"] = close.grow(9.0)
	var cs := _press.state("close")
	Hud.push(c, close.get_center(), _press.scale("close"))
	Hud.capsule_button(c, close, Color(1, 1, 1, 0.04), Color(1, 1, 1, 0.02), 1.0, 0.0, cs, Hud.UI_LINE)
	var xc := close.get_center()
	c.draw_line(xc + Vector2(-7, -7), xc + Vector2(7, 7), Hud.UI_TXT, 2.2, true)
	c.draw_line(xc + Vector2(-7, 7), xc + Vector2(7, -7), Hud.UI_TXT, 2.2, true)
	Hud.pop_t(c)

	var rows := [["Effects", "jumps, hits, pickups", "effects"], ["Music", "the song", "music"]]
	if Talo.configured():
		rows.append(["Play stats", "anonymous · helps us test", "stats"])
	var ry := y + 88.0
	for i in rows.size():
		var row: Array = rows[i]
		var r := Hud.rise(_panel_age, 0.08 + 0.04 * i, 0.5)
		var key := String(row[2])
		var rect := Rect2(Vector2(x0, ry), Vector2(x1 - x0, 58.0))
		_rects[key + "_toggle"] = rect
		Hud.push_off(c, rect.get_center(), 1.0, Vector2((1.0 - r) * 30.0, 0.0))
		c.draw_string(Hud.geist(500), Vector2(x0, ry + 27.0), String(row[0]), HORIZONTAL_ALIGNMENT_LEFT, -1, 17, Color(Hud.UI_TXT, r))
		Hud.label(c, String(row[1]), Vector2(x0, ry + 45.0), 10, Color(Hud.UI_MUTE, 0.8 * r), 0.9)
		Hud.switch(c, Rect2(Vector2(x1 - 52.0, ry + 15.0), Vector2(52.0, 28.0)), _switch_t(key), r)
		c.draw_line(Vector2(x0, ry + 58.0), Vector2(x1, ry + 58.0), Color(1, 1, 1, 0.09 * r), 1.0)
		Hud.pop_t(c)
		ry += 58.0

	# The name: a mono field (tap it, or EDIT, to type one), RANDOM, EDIT.
	var nr := Hud.rise(_panel_age, 0.2, 0.5)
	var ny := ry + 16.0
	var field := Rect2(Vector2(x0, ny), Vector2(x1 - x0 - 196.0, 52.0))
	_rects["name_field"] = field
	Hud.push_off(c, field.get_center(), 1.0, Vector2((1.0 - nr) * 30.0, 0.0))
	if not _editing_name:
		Hud.capsule_button(c, field, Color(1, 1, 1, 0.03), Color(1, 1, 1, 0.02), nr, 0.0, _press.state("name_field", not Profile.claimed), Hud.UI_LINE)
		c.draw_string(Hud.mono(500), Vector2(field.position.x + 14.0, field.get_center().y + 6.0), Profile.username,
			HORIZONTAL_ALIGNMENT_LEFT, field.size.x - 24.0, 16, Color(Hud.UI_TXT, nr))
	if Profile.claimed:
		Hud.label(c, "your account name", Vector2(field.end.x + 14.0, field.get_center().y + 4.0), 10, Color(Hud.UI_MUTE, nr), 0.9)
	else:
		for b in [["random", "Random", 0.0, 104.0], ["edit", "Edit", 112.0, 76.0]]:
			var br := Rect2(Vector2(field.end.x + 8.0 + float(b[2]), ny), Vector2(float(b[3]), 52.0))
			_rects[String(b[0])] = br.grow_individual(0, 7, 0, 7)
			var bs := _press.state(String(b[0]))
			Hud.push(c, br.get_center(), _press.scale(String(b[0])))
			Hud.capsule_button(c, br, Color(1, 1, 1, 0.03), Color(1, 1, 1, 0.02), nr, 0.0, bs, Hud.UI_LINE)
			var t := String(b[1])
			Hud.label(c, t, br.get_center() + Vector2(-Hud.label_width(t, 11) * 0.5, 4.0), 11, Color(Hud.UI_TXT, nr))
			Hud.pop_t(c)
	Hud.pop_t(c)

	# PRIVACY POLICY: a quiet mono link under the name (opens the browser).
	var pr := Hud.rise(_panel_age, 0.23, 0.5)
	var pt := "Privacy policy"
	var prect := Rect2(Vector2(x0, ny + 60.0), Vector2(Hud.label_width(pt, 11) + 22.0, 32.0))
	_rects["privacy"] = prect.grow_individual(4, 6, 4, 6)
	Hud.push(c, prect.get_center(), _press.scale("privacy"))
	var pw := Hud.label(c, pt, Vector2(x0, prect.get_center().y + 4.0), 11, Color(Hud.UI_MUTE, pr))
	c.draw_line(Vector2(x0, prect.get_center().y + 9.0), Vector2(x0 + pw, prect.get_center().y + 9.0), Color(Hud.UI_MUTE, 0.5 * pr), 1.0)
	Hud.pop_t(c)

	# The account row. Not signed in: THE REGISTER BUTTON.
	var acc := Rect2(Vector2(x0, panel.end.y - 22.0 - Hud.REGISTER_SIZE.y), Vector2(x1 - x0, Hud.REGISTER_SIZE.y))
	var ar := Hud.rise(_panel_age, 0.26, 0.6)
	if not Talo.configured():
		Hud.button(c, acc, "Accounts are not set up in this build", "glass", Hud.Btn.DISABLED, 13)
	elif Talo.logged_in():
		var row := Rect2(Vector2(x0, acc.end.y - 64.0), Vector2(acc.size.x, 64.0))
		_rects["account"] = row
		var st := _press.state("account")
		Hud.push_off(c, row.get_center(), _press.scale("account"), Vector2(0.0, (1.0 - ar) * 14.0))
		Hud.capsule_button(c, row, Hud.GLASS_TOP, Hud.GLASS_BOTTOM, ar, 0.0, st)
		c.draw_string(Hud.geist(600), row.position + Vector2(18.0, 29.0), "Account", HORIZONTAL_ALIGNMENT_LEFT, -1, 17, Color(Hud.UI_TXT, ar))
		Hud.label(c, "signed in as " + Talo.identifier, row.position + Vector2(18.0, 48.0), 10, Color(Hud.UI_MUTE, ar), 0.9)
		Hud.pop_t(c)
	else:
		_rects["account"] = acc
		_register_go = Vector2(acc.end.x - 42.0, acc.get_center().y)
		var info := Hud.register_info(Progress.best_distance_for(LapGen.SEASON_SEED), _season.get("scores", []))
		Hud.push_off(c, acc.get_center(), 1.0, Vector2(0.0, (1.0 - ar) * 14.0))
		Hud.register_button(c, acc, _panel_age, info, _press.state("account"), ar, _press.scale("account"))
		Hud.pop_t(c)


# THE PLAY STATS QUESTION (STEP_6_BRIEF_RETURNS.md; Milko's "the question
# is okey") in C: a glass card, a mono kicker, YES paper-white (the
# screen's main action), NO glass and as easy to reach. Asked once.
const STATS_CARD := Vector2(560.0, 316.0)
const STATS_LINES := [
	"Send anonymous play stats: the days you play,",
	"how many runs, and your best distance.",
	"No name, no account. Change it any time in Settings.",
]

func _draw_stats_question(c: CanvasItem, screen: Vector2, _font: Font) -> void:
	var r := Hud.rise(_panel_age, 0.0, 0.6)
	var panel := Rect2(screen * 0.5 - STATS_CARD * 0.5, STATS_CARD)
	Hud.zoom(c, panel.get_center(), 0.96 + 0.04 * r)
	Hud._base = Hud._base * Transform2D(0.0, Vector2(0.0, (1.0 - r) * 18.0))
	c.draw_set_transform_matrix(Hud._base)
	Hud.card(c, panel, r)
	var x := panel.position.x + 32.0
	var y := panel.position.y
	Hud.label(c, "Testing · build " + str(ProjectSettings.get_setting("application/config/version", "")), Vector2(x, y + 44.0), 11, Color(Hud.UI_SAGE, r), 2.0)
	Hud.tracked(c, Hud.geist(650), "Help test the game?", Vector2(x, y + 86.0), 32, -1.4, Color(Hud.UI_TXT, r))
	for i in STATS_LINES.size():
		c.draw_string(Hud.geist(400), Vector2(x, y + 124.0 + 24.0 * i), STATS_LINES[i], HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color(Hud.UI_MUTE, Hud.UI_MUTE.a * r))
	var w := (panel.size.x - 64.0 - 12.0) * 0.5
	var yes := Rect2(Vector2(x, y + 220.0), Vector2(w, TAP_MIN))
	var no := Rect2(Vector2(x + w + 12.0, y + 220.0), Vector2(w, TAP_MIN))
	_rects["stats_yes"] = yes
	_rects["stats_no"] = no
	Hud.button(c, yes, "Yes, send", "go", _press.state("stats_yes"), 18, r, _press.scale("stats_yes"))
	Hud.button(c, no, "No thanks", "glass", _press.state("stats_no"), 18, r, _press.scale("stats_no"))
	Hud.unzoom(c)
