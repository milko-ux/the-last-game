extends Node2D
# ============================================================
# PHASE R HUD — the progress bar and the one-word demo label, in the
# same frosted-glass language as the touch controls (ui/ui.gd's
# draw_glass_disc), drawn here so ui.gd stays untouched.
#
# Progress bar (addendum 2): fill = song_time / duration, ticks at
# checkpoint bars, a "best" marker at the furthest point reached
# (persisted per level in Progress). On death the fill jumps back to
# the checkpoint; the best marker stays — that gap is the retry hook.
# ============================================================

const BAR_H := 6.0
const BAR_Y := 10.0
const MARGIN := 18.0

var fill := 0.0             # 0..1
var best := 0.0             # 0..1
var ticks: Array = []       # 0..1 positions
var lit := 0                # brief 3: the first `lit` ticks have been reached
var word := ""
var word_alpha := 0.0
# The endless run (Phase E section 5): no song progress bar. Top centre is
# the distance (a Label the run scene owns); this node draws what sits
# beside it, in the same glass language: the lives, left of the number,
# and the shield meter, right of it — a small glass ring that fills amber
# as notes charge it and turns cyan when the shield is armed.
var endless := false
var lives := 0
var lives_max := 0          # 0 = lives are off (a new player's lap 0): nothing drawn
var shield := 0.0           # 0..1
var shield_armed := false
var shield_pop := 0.0       # 1 -> 0 after the shield was used (the ring flashes)
const SIDE_GAP := 132.0     # from the screen's centre line to the nearest heart / the shield
# 2026-10-23 (Milko: the hearts and the shield "need to pop out a bit
# more"): bigger hearts in a dark glass tray, and the shield a round glass
# badge with a thick ring -- dark behind them is what reads on the light sky.
const HEART_SIZE := 34.0
const HEART_GAP := 40.0
const SHIELD_D := 58.0      # the shield badge's diameter
const HEART_POP_S := 0.45
var _heart_pop := []        # per heart, 1 -> 0 after it was lost
var _lives_seen := -1
const HUD_Y := 38.0
# The end screen (section 6, minimal: the share / roast screen is its own
# brief). Distance big, BEST, NEW BEST when it is, RETRY (big) and MENU.
var end_shown := false
var end_distance := ""
var end_best := ""
var end_new_best := false
var end_alpha := 0.0
var retry_rect := Rect2()
var share_rect := Rect2()
var menu_rect := Rect2()
# Section 8: the rank line ("#12 GLOBAL   ·   #3 SE", or "POSTING…", or
# an error) under BEST, and for a guest the JOIN pill that leads to the
# account panel.
var end_rank := ""
var end_join := false
# Step 5: the roast line under the distance (prototype/roast.gd), and how
# far this run was from the next place on the board ("38 m TO BEAT #12").
var end_roast := ""
var end_beat := ""
var join_rect := Rect2()
# STEP_6_BRIEF_UI_C.md section 4: a guest whose run would make the board's
# first page gets THE REGISTER BUTTON (register_button, v2) in place of the
# JOIN pill -- Hud.register_info's {rank, kick}; {} = the plain JOIN pill.
var end_register := {}
var _sparks := []           # [[where, _t at the tap]] the register button's burst
# PAUSE (2026-09-22): a small glass pill top-left while the run is on,
# the panel (RESUME · RESTART · HOME) while paused, and the 3-2-1 count
# back in. The run scene owns the state; this only draws it.
var show_pause := false
var paused := false
var countin := 0.0          # seconds left of the count-in, 0 = none
var pause_rect := Rect2()
var pressed := ""           # the pause panel's / end screen's button held down (press.gd), "" = none
var best_flag := ""         # "BEST 92 m" while the best line is ahead and on screen, "" = none
var best_flag_at := Vector2.ZERO   # where the line meets the runway's rim, on screen
var press: Object = null    # the run's press.gd: the buttons' squash and spring
var end_metres := -1        # the distance as a number: the end screen counts up to it
var _pause_t := 0.0         # seconds the pause panel has been up (its pop-in)
var _end_t := 0.0           # seconds the end screen has been up (count-up, NEW BEST)
var _best_played := false
const COUNT_S := 0.8        # the distance counts up over this; NEW BEST lands at its end
var resume_rect := Rect2()
var restart_rect := Rect2()
var home_rect := Rect2()
const PAUSE_AT := Vector2(88.0, 20.0)   # clear of the notch (menu.gd MARGIN)
const PAUSE_SIZE := 66.0                 # 48 pt on the phone


func _process(delta: float) -> void:
	delta /= maxf(Engine.time_scale, 0.0001)   # real time: the HUD never speeds up with the run (the speed ramp)
	shield_pop = maxf(0.0, shield_pop - delta * 2.5)
	_t += delta
	if shield_armed and endless and not paused and not end_shown:
		queue_redraw()             # the armed shield pulses
	_pause_t = _pause_t + delta if paused else 0.0
	_end_t = _end_t + delta if end_shown else 0.0
	_sparks = _sparks.filter(func(b): return _t - float(b[1]) < BURST_T)
	if end_shown and end_new_best and _end_t >= COUNT_S and not _best_played:
		_best_played = true
		Sfx.play("best")
	# The pause panel and the end screen move (pop-in, count-up, the
	# buttons' spring): they repaint every frame while up. Neither is play.
	if paused or end_shown:
		queue_redraw()
	if _heart_pop.size() != lives_max:
		_heart_pop.resize(lives_max)
		_heart_pop.fill(0.0)
	if _lives_seen >= 0 and lives < _lives_seen:
		for i in range(lives, mini(_lives_seen, lives_max)):
			_heart_pop[i] = 1.0
	_lives_seen = lives
	for i in _heart_pop.size():
		_heart_pop[i] = maxf(0.0, float(_heart_pop[i]) - delta / HEART_POP_S)
	end_alpha = minf(1.0, end_alpha + delta * 3.0) if end_shown else 0.0
	if word_alpha > 0.0 and word == "":
		word_alpha = maxf(0.0, word_alpha - delta * 2.5)
	# Repaint only when something drawn has changed (2026-09-24). Every
	# draw_circle / draw_arc below is a GPU buffer built and deleted per
	# repaint, and iOS Safari's GPU process crashes on that churn (see
	# ui/ui.gd's header). Steady play repaints nothing.
	var key := [endless, end_shown, end_alpha, paused, countin, fill, best, ticks, lit, word, word_alpha,
		lives, lives_max, _heart_pop.duplicate(), shield, shield_armed, shield_pop, show_pause, end_distance, end_best, end_new_best,
		end_rank, end_join, end_roast, end_beat, pressed, best_flag, best_flag_at.round(), get_viewport_rect().size]
	if key != _drawn_key:
		_drawn_key = key
		queue_redraw()


var _drawn_key: Array = []
var _t := 0.0


func show_word(w: String) -> void:
	word = w
	word_alpha = 1.0


func hide_word() -> void:
	word = ""


func _draw() -> void:
	var screen := get_viewport_rect().size
	var font := ThemeDB.fallback_font
	var x0 := MARGIN
	var w := screen.x - MARGIN * 2.0
	var rect := Rect2(Vector2(x0, BAR_Y), Vector2(w, BAR_H))

	if endless and end_shown:
		_draw_end_screen(screen, font)
		return
	if endless and paused:
		_draw_pause_panel(screen, font)
		return
	if endless:
		_draw_run_hud(screen)
		if countin > 0.0:
			_draw_countin(screen, font)
	else:
		# glass trough
		draw_rect(Rect2(rect.position - Vector2(2, 2), rect.size + Vector2(4, 4)), Color(1, 1, 1, 0.05), true)
		draw_rect(rect, Color(1, 1, 1, 0.07), true)
		draw_rect(rect, Color(1, 1, 1, 0.22), false, 1.0)
		draw_line(rect.position + Vector2(1, 0), rect.position + Vector2(w - 1, 0), Color(1, 1, 1, 0.35), 1.0)

		# fill (cyan = where you are)
		var fw := w * clampf(fill, 0.0, 1.0)
		if fw > 0.0:
			draw_rect(Rect2(rect.position, Vector2(fw, BAR_H)), Color(Palette.EDGE.r, Palette.EDGE.g, Palette.EDGE.b, 0.55), true)
			draw_line(rect.position + Vector2(fw, -1), rect.position + Vector2(fw, BAR_H + 1), Palette.EDGE, 1.5)

		# checkpoint ticks (amber; a reached one is lit: wider and full)
		for i in ticks.size():
			var tx := x0 + w * float(ticks[i])
			var on := i < lit
			draw_line(Vector2(tx, BAR_Y - (5 if on else 3)), Vector2(tx, BAR_Y + BAR_H + (5 if on else 3)),
				Color(Palette.GOAL.r, Palette.GOAL.g, Palette.GOAL.b, 1.0 if on else 0.6), 3.0 if on else 1.5)

		# best marker (white)
		if best > 0.001:
			var bx := x0 + w * clampf(best, 0.0, 1.0)
			draw_line(Vector2(bx, BAR_Y - 4), Vector2(bx, BAR_Y + BAR_H + 4), Color(1, 1, 1, 0.9), 2.0)

	# demo word: a dark-glass capsule below the bar (the kit's, so it
	# reads on the canyon's light sky like every other label)
	if word_alpha > 0.0 and (word != "" or word_alpha > 0.0):
		var label := word if word != "" else _last_word
		if label != "":
			var size := 24
			var pw: float = bold().get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x + 64.0
			var ph := 48.0
			var c := Vector2(screen.x * 0.5, (HUD_Y + 72.0) if endless else (BAR_Y + BAR_H + 46.0))
			button(self, Rect2(c - Vector2(pw * 0.5, ph * 0.5), Vector2(pw, ph)), label, "glass", Btn.NORMAL, size, word_alpha)
	if word != "":
		_last_word = word

var _last_word := ""


# Lives (left of the distance) and the shield ring (right of it).
func _draw_run_hud(screen: Vector2) -> void:
	_draw_pause_button()
	_draw_best_flag()
	var cx := screen.x * 0.5
	# The lives as clay hearts (2026-10-22): a lost one is a dent, and for
	# HEART_POP_S after the loss the heart squashes flat over its dent. They
	# sit in a dark glass tray (2026-10-23) so the coral reads on the sky.
	if lives_max > 0:
		var right := cx - SIDE_GAP + HEART_GAP * 0.5 + 6.0
		var left := cx - SIDE_GAP - (lives_max - 1) * HEART_GAP - HEART_GAP * 0.5 - 6.0
		capsule_button(self, Rect2(Vector2(left, HUD_Y - 27.0), Vector2(right - left, 54.0)), GLASS_TOP, GLASS_BOTTOM, 0.88)
	for i in lives_max:
		var c := Vector2(cx - SIDE_GAP - i * HEART_GAP, HUD_Y)
		var on := i < lives
		clay_heart(self, c, HEART_SIZE, WorldPalette.HEART, 1.0, on)
		var pop: float = _heart_pop[i] if i < _heart_pop.size() else 0.0
		if not on and pop > 0.0:
			clay_heart(self, c, HEART_SIZE, WorldPalette.HEART, pop, true, 1.0 - pop)
	_draw_shield(Vector2(cx + SIDE_GAP + SHIELD_D * 0.5 - HEART_GAP * 0.5, HUD_Y))


# THE SHIELD BADGE (2026-10-23, it was a thin ring): a round glass badge,
# a shield in it, and a thick ring around it that fills amber as the dots
# charge it. Armed: the ring and the shield go cyan (cyan = safe, as the
# bubble round the creature is) and the badge pulses with a soft glow.
# Used: it flashes white and swells for a moment.
func _draw_shield(rc: Vector2) -> void:
	var pulse := 1.0 + (0.06 * sin(_t * 5.0) if shield_armed else 0.0) + 0.25 * shield_pop
	var safe := WorldPalette.SAFE.lightened(0.25)
	push(self, rc, pulse)
	if shield_armed:
		draw_circle(rc, SHIELD_D * 0.5 + 8.0, Color(safe, 0.18 + 0.08 * sin(_t * 5.0)))
	capsule_button(self, Rect2(rc - Vector2(SHIELD_D, SHIELD_D) * 0.5, Vector2(SHIELD_D, SHIELD_D)), GLASS_TOP, GLASS_BOTTOM, 0.92)
	var r := SHIELD_D * 0.5 - 7.0
	draw_arc(rc, r, 0.0, TAU, 40, Color(1, 1, 1, 0.16), 5.0, true)
	var col: Color = safe if shield_armed else Palette.GOAL
	if shield_pop > 0.0:
		col = safe.lerp(Color.WHITE, shield_pop)
	var f := 1.0 if shield_armed else clampf(shield, 0.0, 1.0)
	if f > 0.0 or shield_pop > 0.0:
		draw_arc(rc, r, -PI * 0.5, -PI * 0.5 + TAU * maxf(f, shield_pop), 40, col, 5.0, true)
	# The shield: a crest, flat on top, coming to a point.
	var glyph := Color(safe, 1.0) if shield_armed else Color(1, 1, 1, 0.45 + 0.4 * clampf(shield, 0.0, 1.0))
	var k := 1.0
	draw_colored_polygon(PackedVector2Array([rc + Vector2(-9, -10) * k, rc + Vector2(0, -12) * k, rc + Vector2(9, -10) * k,
		rc + Vector2(8, 1) * k, rc + Vector2(0, 11) * k, rc + Vector2(-8, 1) * k]), glyph)
	pop_t(self)


# The best line's flag: an amber pill (the goal / prize colour) on a thin
# stem down to where the line meets the rim, a dot on the spot.
func _draw_best_flag() -> void:
	if best_flag == "":
		return
	var gold := Palette.GOAL
	var w: float = bold().get_string_size(best_flag, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x + 26.0
	var pill := Rect2(best_flag_at + Vector2(-w * 0.5, -54.0), Vector2(w, 26.0))
	draw_line(best_flag_at, Vector2(best_flag_at.x, pill.end.y), Color(gold, 0.9), 2.0, true)
	draw_circle(best_flag_at, 3.5, gold)
	button(self, pill, best_flag, "goal", Btn.NORMAL, 12)


# The pause button: two bars on a round glass button, top-left (the
# menu's round buttons). It acts on the touch, not the lift: in a run a
# pause must be instant.
func _draw_pause_button() -> void:
	pause_rect = Rect2(PAUSE_AT, Vector2(PAUSE_SIZE, PAUSE_SIZE))
	if not show_pause:
		return
	capsule_button(self, pause_rect, GLASS_TOP, GLASS_BOTTOM, 0.85)
	var c := pause_rect.get_center()
	for dx in [-6.0, 6.0]:
		draw_rect(Rect2(c + Vector2(dx - 3.0, -11.0), Vector2(6.0, 22.0)), Color(1, 1, 1, 0.95), true)


# The buttons on screen now, by name, for press.gd: the pause panel's or
# the end screen's.
func button_rects() -> Dictionary:
	if paused:
		return {"resume": resume_rect, "restart": restart_rect, "home": home_rect}
	if end_shown:
		var r := {"retry": retry_rect, "share": share_rect, "menu": menu_rect}
		if end_join:
			r["join"] = join_rect
		return r
	return {}


func _state(name: String) -> int:
	return Btn.PRESSED if pressed == name else Btn.NORMAL


func _k(name: String, delay := 0.0, age := -1.0) -> float:
	var t := _pause_t if paused else _end_t
	return intro_k(t if age < 0.0 else age, delay) * (press.scale(name) if press != null else 1.0)


# The register button's burst (the run calls it on the lift).
func spark(at: Vector2) -> void:
	_sparks.append([at, _t])


# One element of the pause panel or the end screen arriving (C's stagger:
# a fade and a rise, Hud.rise) with press.gd's squash: sets the
# transform, returns its alpha.
func _arrive(name: String, at: Vector2, delay: float) -> float:
	var t := _pause_t if paused else _end_t
	var r := rise(t, delay, 0.6)
	push_off(self, at, press.scale(name) if press != null and name != "" else 1.0, Vector2(0.0, (1.0 - r) * 14.0))
	return r


# PAUSE in C. Near-opaque on purpose: a paused screen must not be a way
# to study the hazards at leisure. A glass card: a mono kicker, "Paused",
# RESUME paper-white (the main action), RESTART and HOME glass.
func _draw_pause_panel(screen: Vector2, _font: Font) -> void:
	draw_rect(Rect2(Vector2.ZERO, screen), Color(0.05, 0.04, 0.09, 0.93), true)
	var c := screen * 0.5
	var r := rise(_pause_t, 0.0, 0.5)
	var panel := Rect2(c + Vector2(-210, -190), Vector2(420, 380))
	zoom(self, c, 0.97 + 0.03 * r)
	card(self, panel, r)
	var x := panel.position.x + 30.0
	label(self, "Run on hold", Vector2(x, panel.position.y + 44.0), 11, Color(UI_MUTE, r), 2.0)
	tracked(self, geist(650), "Paused", Vector2(x, panel.position.y + 86.0), 34, -1.4, Color(UI_TXT, r))
	resume_rect = Rect2(Vector2(x, panel.position.y + 116.0), Vector2(panel.size.x - 60.0, 84.0))
	restart_rect = Rect2(Vector2(x, resume_rect.end.y + 14.0), Vector2((resume_rect.size.x - 12.0) * 0.5, 66.0))
	home_rect = Rect2(Vector2(restart_rect.end.x + 12.0, restart_rect.position.y), restart_rect.size)
	var a := _arrive("resume", resume_rect.get_center(), 0.05)
	capsule_button(self, resume_rect, UI_PAPER, UI_PAPER.darkened(0.04), a, 0.0, _state("resume"))
	tracked(self, geist(700), "Resume", resume_rect.position + Vector2(26.0, 54.0), 34, -1.4, Color(UI_INK, a))
	_play_arrow(Vector2(resume_rect.end.x - 40.0, resume_rect.get_center().y), a)
	pop_t(self)
	for b in [["restart", "Restart", restart_rect, 0.1], ["home", "Home", home_rect, 0.14]]:
		var br: Rect2 = b[2]
		var ba := _arrive(String(b[0]), br.get_center(), float(b[3]))
		button(self, br, String(b[1]), "glass", _state(String(b[0])), 18, ba)
		pop_t(self)
	unzoom(self)


# A paper button's arrow: a small ink triangle (RESUME, RETRY).
func _play_arrow(at: Vector2, a: float) -> void:
	draw_colored_polygon(PackedVector2Array([at + Vector2(-6, -9), at + Vector2(9, 0), at + Vector2(-6, 9)]), Color(UI_INK, a))


# 3 · 2 · 1, big, with the world visible behind it so what is coming can
# be seen coming. In Geist Mono (C's numbers).
#
# The digit is drawn at ONE font size (COUNTIN_SIZE, its largest) and
# scaled down to the size of the moment: every font size is its own glyph
# cache, and the old int(96 + 40 * frac) made 41 of them -- +160 MB on
# the phone after the first PAUSE -> RESUME (2026-10-06). Same sizes, same
# place: the scale is the old size over COUNTIN_SIZE, around the same point.
const COUNTIN_SIZE := 136

func _draw_countin(screen: Vector2, _font: Font) -> void:
	var n := int(ceil(countin))
	var frac: float = countin - floorf(countin)   # 1 -> 0 within the second
	var k := float(int(96 + 40 * frac)) / COUNTIN_SIZE
	draw_set_transform(screen * 0.5 + Vector2(0, -20), 0.0, Vector2(k, k))
	_text(mono(600), str(n), Vector2.ZERO, COUNTIN_SIZE, Color(1, 1, 1, 0.5 + 0.5 * frac))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


func show_end(distance: String, best: String, new_best: bool, metres_run := -1) -> void:
	end_shown = true
	end_distance = distance
	end_best = best
	end_new_best = new_best
	end_metres = metres_run
	_best_played = false


# The dark glass every button and card is made of (the canyon's lesson,
# 2026-10-21, Milko: "all the buttons are barely visible": on the light
# sky a label needs a dark body under it). The square glass pill that was
# drawn with it is gone (2026-10-23): every button is the kit's capsule.
const PILL_BODY := Color(0.13, 0.11, 0.22)


# ============================================================
# THE UI KIT -- DIRECTION C, "INSTRUMENT" (STEP_6_BRIEF_UI_C.md,
# 2026-12-14). Milko on the Nothing Phone: the layered capsules "look like
# old JavaScript from a 2000 website" -- he picked C in the menu lab
# (https://claude.ai/artifact/7Ekf9U6XEejzBGTAqDF7LG). One set of parts
# every screen draws with (the menu, settings, the leaderboard, the
# account panel, pause and the end screen), so they read as one game:
#   capsule_button  a flat smoked-glass (or paper) body with a hairline
#                   edge, radius 12 -- no gloss, no lip, no glow
#   button          a capsule_button with its label, in a named STYLE
#   card            the smoked-glass panel a sheet sits on
#   switch          a thin track, a knob that slides, sage when on
#   title / tracked tracked lettering (Geist), no outline
# Type: Geist for words, Geist Mono for numbers and small labels
# (assets/fonts/, SIL Open Font License). A button acts when the finger
# LIFTS on it (prototype/press.gd): PRESSED is what the finger is holding.
# ============================================================
enum Btn { NORMAL, PRESSED, DISABLED }
const PRESS_SINK := 0.0              # C does not sink: a press tightens (press.gd) and lights the edge
# The smoked glass: GLASS_TOP over GLASS_BOTTOM is a barely-there
# gradient; every caller that passed the old pair gets C's glass.
const GLASS_TOP := Color(0.125, 0.11, 0.205, 0.88)
const GLASS_BOTTOM := Color(0.075, 0.066, 0.135, 0.9)
const UI_RADIUS := 12.0
const UI_LINE := Color(1, 1, 1, 0.2)          # the hairline edge on glass
const UI_TXT := Color(0.961, 0.953, 0.984)    # white type, a touch of lilac
const UI_MUTE := Color(0.961, 0.953, 0.984, 0.62)
const UI_PAPER := Color(0.961, 0.953, 0.984)  # the main action's body
const UI_INK := Color(0.082, 0.075, 0.122)    # type on paper and on the sky
const UI_GOLD := Color(0.953, 0.753, 0.416)   # the prize (the season, the register rank)
const UI_SAGE := Color(0.561, 0.816, 0.635)   # "on"
const INK := UI_INK
# A STYLE is [body top, body bottom, label colour, edge colour].
#   go     paper-white, ink label: THE main action of a screen, one per
#          screen (PLAY, RESUME, RETRY, YES)
#   chosen paper at low strength: the chosen side of a tab
#   glass  smoked glass, white label: everything else
#   goal   glass with a gold edge and gold label: the leaderboard
#   danger the lethal magenta's edge and label on glass: deleting the account
#   scarf  glass with the cyan edge: the scarf teaser (cyan = the scarf)
static func style(name: String) -> Array:
	match name:
		"go":
			return [UI_PAPER, UI_PAPER.darkened(0.04), UI_INK, Color(1, 1, 1, 0.0)]
		"goal":
			return [Color(0.2, 0.15, 0.08, 0.9), Color(0.13, 0.09, 0.05, 0.92), UI_GOLD, Color(UI_GOLD, 0.75)]
		"danger":
			return [GLASS_TOP, GLASS_BOTTOM, WorldPalette.LETHAL_LIVE.lightened(0.3), Color(WorldPalette.LETHAL_LIVE.lightened(0.2), 0.8)]
		"scarf":
			return [GLASS_TOP, GLASS_BOTTOM, WorldPalette.SAFE.lightened(0.35), Color(WorldPalette.SAFE, 0.7)]
		"chosen":
			return [Color(UI_PAPER, 0.92), Color(UI_PAPER.darkened(0.06), 0.92), UI_INK, Color(1, 1, 1, 0.0)]
	return [GLASS_TOP, GLASS_BOTTOM, UI_TXT, UI_LINE]


# THE BUTTON BODY. `top` / `bottom` are its fill (a barely-there vertical
# gradient); the edge is a hairline -- `edge` when given, else white on a
# dark body and nothing on a light one. PRESSED: the edge goes bright and
# the body lifts a touch (the squash itself is press.gd's scale). DISABLED:
# grey and half see-through. `glow` is kept for the callers' signature and
# reads as the edge's strength (0 = the default edge).
static func capsule_button(c: CanvasItem, rect: Rect2, top: Color, bottom: Color, a: float, glow: Variant = 0.0, state := Btn.NORMAL, edge = null) -> void:
	if glow is Color and edge == null:   # a STYLE's 4th entry passed where the old glow went
		edge = glow
	var light := top.get_luminance() > 0.6
	var e: Color = edge if edge != null else (Color(0, 0, 0, 0) if light else UI_LINE)
	if state == Btn.DISABLED:
		var grey := Color(0.5, 0.5, 0.56, 0.55)
		top = top.lerp(grey, 0.75)
		bottom = bottom.lerp(grey, 0.75)
		e = Color(e, e.a * 0.4)
		a *= 0.6
	elif state == Btn.PRESSED:
		top = top.lightened(0.06) if not light else top.darkened(0.06)
		bottom = bottom.lightened(0.06) if not light else bottom.darkened(0.06)
		e = Color(1, 1, 1, 0.85) if not light else Color(UI_SAGE, 1.0)
	var r := minf(UI_RADIUS, rect.size.y * 0.5)
	# a soft shadow under it, so glass reads on the pale sky
	_round(c, Rect2(rect.position + Vector2(0, 6), rect.size).grow(-2.0), r, Color(0.05, 0.03, 0.1, 0.16 * a))
	_round(c, rect, r, Color(top, top.a * a), Color(bottom, bottom.a * a))
	if e.a > 0.0:
		_outline(c, rect, r, Color(e, e.a * a), 1.5)
	if state == Btn.PRESSED and light:
		_outline(c, rect.grow(2.5), r + 2.5, Color(UI_SAGE, 0.9 * a), 2.5)


# How far a button's face has moved (labels and icons move with it): C
# does not sink, so nothing moves.
static func sink(_state: int) -> Vector2:
	return Vector2.ZERO


# A capsule_button in a STYLE with its label centred on it, drawn `k`
# times its size around its centre (press.gd's squash and spring).
static func button(c: CanvasItem, rect: Rect2, label: String, style_name := "glass", state := Btn.NORMAL, size := 16, a := 1.0, k := 1.0) -> void:
	push(c, rect.get_center(), k)
	var st := style(style_name)
	capsule_button(c, rect, st[0], st[1], a, 0.0, state, st[3])
	var ink: Color = st[2]
	var ia := a * (0.5 if state == Btn.DISABLED else 1.0)
	centre_text(c, geist(600), label, rect.get_center() + Vector2(0, -1), size, Color(ink, ink.a * ia))
	pop_t(c)


# ============================================================
# MOTION (2026-10-23, "okay is not GREAT": nothing on the screens moved).
# Sheets and buttons pop in with a small overshoot, a pressed button
# squashes and springs back (press.gd), PLAY breathes. Never in the way:
# every tap target is live from the first frame; only the drawing moves.
# zoom() scales a whole sheet about a point; push() / pop_t() scale one
# thing on it about its own centre, on top of the sheet's zoom.
# ============================================================
const POP_S := 0.34

# 0 -> 1 with a small overshoot (ease-out-back), `age` seconds after
# `delay`; 0 before it.
static func intro(age: float, delay := 0.0) -> float:
	if age <= delay:
		return 0.0
	var x := clampf((age - delay) / POP_S, 0.0, 1.0)
	const C1 := 1.70158
	return 1.0 + (C1 + 1.0) * pow(x - 1.0, 3.0) + C1 * pow(x - 1.0, 2.0)


# A pop-in as a scale: from 0.85 up through a slight overshoot to 1.
static func intro_k(age: float, delay := 0.0) -> float:
	return 0.85 + 0.15 * intro(age, delay)


static var _base := Transform2D.IDENTITY

static func _about(at: Vector2, k: float) -> Transform2D:
	return Transform2D(0.0, Vector2(k, k), 0.0, at * (1.0 - k))


static func zoom(c: CanvasItem, at: Vector2, k: float) -> void:
	_base = _about(at, k)
	c.draw_set_transform_matrix(_base)


static func unzoom(c: CanvasItem) -> void:
	_base = Transform2D.IDENTITY
	c.draw_set_transform_matrix(_base)


static func push(c: CanvasItem, at: Vector2, k: float) -> void:
	if k != 1.0:
		c.draw_set_transform_matrix(_base * _about(at, k))


static func pop_t(c: CanvasItem) -> void:
	c.draw_set_transform_matrix(_base)


# THE CARD: a sheet's smoked-glass panel -- a soft shadow, the glass (a
# barely-there gradient) and the hairline edge. Radius 14.
const CARD_RADIUS := 14.0

static func card(c: CanvasItem, rect: Rect2, a := 1.0) -> void:
	_round(c, Rect2(rect.position + Vector2(0, 14), rect.size).grow(-4.0), CARD_RADIUS, Color(0.04, 0.02, 0.08, 0.28 * a))
	_round(c, rect, CARD_RADIUS, Color(0.105, 0.092, 0.185, 0.93 * a), Color(0.07, 0.06, 0.125, 0.95 * a))
	_outline(c, rect, CARD_RADIUS, Color(UI_LINE, UI_LINE.a * a), 1.5)


# A filled rounded shape: radius -1 = a capsule (a stadium: half circles
# at the ends). Flat, or a vertical gradient when `bottom` is given; its
# outline is drawn antialiased in the same colours so the edge is not
# stair-stepped.
static func _round(c: CanvasItem, rect: Rect2, radius: float, top: Color, bottom = null) -> void:
	var pts := _round_points(rect, radius)
	var cols := PackedColorArray()
	var low: Color = top if bottom == null else bottom
	for p in pts:
		cols.append(top.lerp(low, clampf((p.y - rect.position.y) / maxf(rect.size.y, 1.0), 0.0, 1.0)))
	c.draw_polygon(pts, cols)
	var ring := pts.duplicate()
	ring.append(pts[0])
	var ring_cols := cols.duplicate()
	ring_cols.append(cols[0])
	c.draw_polyline_colors(ring, ring_cols, 1.0, true)


static func _outline(c: CanvasItem, rect: Rect2, radius: float, col: Color, width := 1.0) -> void:
	var ring := _round_points(rect, radius)
	ring.append(ring[0])
	c.draw_polyline(ring, col, width, true)


# The thin light along a shape's top edge.
static func _top_light(c: CanvasItem, rect: Rect2, radius: float, a: float) -> void:
	var r := minf(rect.size.x, rect.size.y) * 0.5 if radius < 0.0 else radius
	var edge := PackedVector2Array()
	for p in _round_points(rect, radius):
		if p.y < rect.position.y + r * 0.65:
			edge.append(p)
	# The points run clockwise from the top-right corner, so the top edge
	# can arrive in two pieces (the top-left corner last): put it in order.
	var sorted := Array(edge)
	sorted.sort_custom(func(u, v): return u.x < v.x)
	if sorted.size() > 1:
		c.draw_polyline(PackedVector2Array(sorted), Color(1, 1, 1, a), 1.2, true)


# The outline of a rounded rectangle, clockwise from the top-right
# corner; radius -1 (or anything past half the short side) = a capsule.
static func _round_points(rect: Rect2, radius: float, seg := 7) -> PackedVector2Array:
	var half := minf(rect.size.x, rect.size.y) * 0.5
	var r := half if radius < 0.0 else minf(radius, half)
	var pts := PackedVector2Array()
	var corners := [
		[Vector2(rect.end.x - r, rect.position.y + r), -PI * 0.5],    # top-right
		[Vector2(rect.end.x - r, rect.end.y - r), 0.0],               # bottom-right
		[Vector2(rect.position.x + r, rect.end.y - r), PI * 0.5],     # bottom-left
		[Vector2(rect.position.x + r, rect.position.y + r), PI],      # top-left
	]
	for cn in corners:
		for i in seg + 1:
			var t: float = float(cn[1]) + PI * 0.5 * float(i) / seg
			var q: Vector2 = cn[0] + Vector2(cos(t), sin(t)) * r
			# On a capsule two corners share a centre, so where they meet the
			# same point comes twice -- and the polygon filler refuses a
			# shape with a repeated point ("triangulation failed": a layer
			# of the button not drawn). Each point once.
			if pts.is_empty() or q.distance_to(pts[pts.size() - 1]) > 0.01:
				pts.append(q)
	if pts.size() > 1 and pts[0].distance_to(pts[pts.size() - 1]) <= 0.01:
		pts.remove_at(pts.size() - 1)
	return pts


# THE LETTERING (C, 2026-12-14). Geist for words, Geist Mono for numbers
# and small labels (assets/fonts/, SIL OFL), each a FontVariation of the
# variable font at a weight, cached. bold() is Geist 700, so every older
# call site follows. tracked() spaces letters by `track` (negative =
# tighter: the big words) with a faint shadow, no outline.
const GEIST := "res://assets/fonts/Geist.ttf"
const GEIST_MONO := "res://assets/fonts/GeistMono.ttf"
static var _fonts := {}

static func _variable(path: String, weight: int) -> Font:
	var key := "%s@%d" % [path, weight]
	if not _fonts.has(key):
		var fv := FontVariation.new()
		fv.base_font = load(path)
		fv.variation_opentype = {TextServerManager.get_primary_interface().name_to_tag("wght"): weight}
		_fonts[key] = fv
	return _fonts[key]


static func geist(weight := 450) -> Font:
	return _variable(GEIST, weight)


static func mono(weight := 500) -> Font:
	return _variable(GEIST_MONO, weight)


static func bold() -> Font:
	return geist(700)


static func tracked(c: CanvasItem, f: Font, text: String, at: Vector2, size: int, track: float, col: Color) -> float:
	var x := at.x
	var shade := Color(0.05, 0.03, 0.1, 0.18 * col.a)
	for i in text.length():
		var ch := text[i]
		c.draw_string(f, Vector2(x, at.y + 1.0), ch, HORIZONTAL_ALIGNMENT_LEFT, -1, size, shade)
		c.draw_string(f, Vector2(x, at.y), ch, HORIZONTAL_ALIGNMENT_LEFT, -1, size, col)
		x += f.get_string_size(ch, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x + track
	return maxf(0.0, x - at.x - track)


static func tracked_width(f: Font, text: String, size: int, track: float) -> float:
	var w := 0.0
	for i in text.length():
		w += f.get_string_size(text[i], HORIZONTAL_ALIGNMENT_LEFT, -1, size).x + track
	return maxf(0.0, w - track)


static func title(c: CanvasItem, f: Font, text: String, cx: float, y: float, size: int, track: float, col: Color) -> void:
	tracked(c, f, text, Vector2(cx - tracked_width(f, text, size, track) * 0.5, y), size, track, col)


# A small label in Geist Mono, upper case, tracked wide (C's captions).
static func label(c: CanvasItem, text: String, at: Vector2, size: int, col: Color, track := 1.6) -> float:
	return tracked(c, mono(500), text.to_upper(), at, size, track, col)


static func label_width(text: String, size: int, track := 1.6) -> float:
	return tracked_width(mono(500), text.to_upper(), size, track)


# ============================================================
# C'S MOTION AND PARTS (2026-12-14)
# ============================================================
# 0 -> 1, ease-out-expo, `age` seconds after `delay`, over `dur`.
static func rise(age: float, delay := 0.0, dur := 0.6) -> float:
	if age <= delay:
		return 0.0
	var x := clampf((age - delay) / dur, 0.0, 1.0)
	return 1.0 if x >= 1.0 else 1.0 - pow(2.0, -10.0 * x)


# Scale about `at` by k and shift by `off`, on top of the sheet's zoom.
static func push_off(c: CanvasItem, at: Vector2, k: float, off: Vector2) -> void:
	c.draw_set_transform_matrix(_base * Transform2D(0.0, Vector2(k, k), 0.0, at * (1.0 - k) + off))


# THE SWITCH: a thin rounded track with a hairline, a round knob. `t` is
# the knob's place, 0 = off .. 1 = on (the caller eases it); on tints the
# track sage and lights the knob.
static func switch(c: CanvasItem, rect: Rect2, t: float, a := 1.0) -> void:
	var r := rect.size.y * 0.5
	_round(c, rect, -1.0, Color(1, 1, 1, lerpf(0.07, 0.0, t) * a).lerp(Color(UI_SAGE, 0.2 * a), t))
	_outline(c, rect, -1.0, Color(UI_LINE, UI_LINE.a * a).lerp(Color(UI_SAGE, a), t), 1.5)
	var kr := r - 4.0
	var x := lerpf(rect.position.x + r, rect.end.x - r, t)
	c.draw_circle(Vector2(x, rect.get_center().y), kr, Color(UI_MUTE, a).lerp(Color(UI_SAGE, a), t), true, -1.0, true)


# A short bright spark travelling the hairline edge of a rounded rect:
# `phase` 0..1 around it, `length` a fraction of the perimeter. Drawn as a
# few segments fading toward the tail, over a faint wide glow.
static func comet(c: CanvasItem, rect: Rect2, radius: float, phase: float, length: float, col: Color, width := 2.2) -> void:
	var pts := _round_points(rect, radius, 10)
	pts.append(pts[0])
	var lens := PackedFloat32Array([0.0])
	for i in range(1, pts.size()):
		lens.append(lens[i - 1] + pts[i].distance_to(pts[i - 1]))
	var total := lens[lens.size() - 1]
	const STEPS := 14
	for j in STEPS:
		var d0 := fposmod(phase - length * float(j) / STEPS, 1.0) * total
		var d1 := fposmod(phase - length * float(j + 1) / STEPS, 1.0) * total
		var p0 := _along(pts, lens, d0)
		var p1 := _along(pts, lens, d1)
		if p0.distance_to(p1) > total * 0.5:
			continue
		var fade := 1.0 - float(j) / STEPS
		c.draw_line(p0, p1, Color(col, col.a * 0.25 * fade), width * 3.0, true)
		c.draw_line(p0, p1, Color(col, col.a * fade), width, true)


static func _along(pts: PackedVector2Array, lens: PackedFloat32Array, d: float) -> Vector2:
	for i in range(1, pts.size()):
		if lens[i] >= d:
			var seg := maxf(lens[i] - lens[i - 1], 0.0001)
			return pts[i - 1].lerp(pts[i], (d - lens[i - 1]) / seg)
	return pts[pts.size() - 1]


# The light sweep across a body (PLAY): a slanted soft band at `x01`
# (-0.3 .. 1.3 across the rect), kept inside the rect.
static func sweep(c: CanvasItem, rect: Rect2, x01: float, col: Color, band := 90.0) -> void:
	var cx := rect.position.x + x01 * rect.size.x
	var slant := rect.size.y * 0.35
	var y0 := rect.position.y + 2.0
	var y1 := rect.end.y - 2.0
	var lo := rect.position.x + 6.0
	var hi := rect.end.x - 6.0
	var xs := [cx - band * 0.5, cx, cx + band * 0.5]
	var clear := Color(col, 0.0)
	for h in 2:
		var a0: float = xs[h]
		var a1: float = xs[h + 1]
		var quad := PackedVector2Array([Vector2(clampf(a0 + slant, lo, hi), y0), Vector2(clampf(a1 + slant, lo, hi), y0),
			Vector2(clampf(a1 - slant, lo, hi), y1), Vector2(clampf(a0 - slant, lo, hi), y1)])
		if quad[0].distance_to(quad[1]) < 0.5 and quad[3].distance_to(quad[2]) < 0.5:
			continue
		var cols := PackedColorArray([clear, col, col, clear]) if h == 0 else PackedColorArray([col, clear, clear, col])
		c.draw_polygon(quad, cols)


# THE REGISTER BUTTON, v2 (Milko 2026-12-14: "the best designed button
# there ever was" -- and, after the all-gold v1, "tone down on the gold").
# The prize as ONE number: #N in gold mono that rolls down like an
# odometer (#N+7 -> #N) `age` seconds after the screen opened; one short
# gold spark orbiting the hairline edge; the player's own numbers in mono,
# "Claim your spot", "register · free · 20 sec"; a paper-white arrow
# circle (PLAY's colour: this is the screen's main action). Gold only in
# the number and the spark. `info`: {"rank": int (0 = none: no number,
# "Get on the board"), "kick": String}. A press lights the edge and bumps
# the number; the caller bursts sparks on the lift (burst()).
# The menu's SETTINGS and the end screen draw it (STEP_6_BRIEF_UI_C.md).
const REGISTER_SIZE := Vector2(398.0, 104.0)

static func register_button(c: CanvasItem, rect: Rect2, age: float, info: Dictionary, state := Btn.NORMAL, a := 1.0, k := 1.0) -> void:
	push(c, rect.get_center(), k)
	capsule_button(c, rect, Color(0.2, 0.18, 0.31, 0.94), Color(0.12, 0.105, 0.2, 0.94), a, 0.0, state, Color(1, 1, 1, 0.2))
	comet(c, rect, UI_RADIUS, fposmod(age / 5.5, 1.0), 0.075, Color(UI_GOLD, a))
	var rank := int(info.get("rank", 0))
	var col := Rect2(rect.position, Vector2(92.0, rect.size.y))
	var gold := Color(UI_GOLD, a)
	if rank > 0:
		var n := 7
		var p := float(n) * rise(age, 0.35, 1.25)
		var bump := 1.12 if state == Btn.PRESSED else 1.0
		push_off(c, col.get_center(), bump, Vector2.ZERO)
		for i in n + 1:
			var d := float(i) - p
			if absf(d) > 1.2:
				continue
			var v := str(rank + n - i)
			var w := mono(600).get_string_size(v, HORIZONTAL_ALIGNMENT_LEFT, -1, 58).x
			var y := rect.position.y + 74.0 + d * 46.0
			c.draw_string(mono(600), Vector2(col.get_center().x - w * 0.5 + 9.0, y), v, HORIZONTAL_ALIGNMENT_LEFT, -1, 58,
				Color(gold, gold.a * clampf(1.0 - absf(d) * 1.15, 0.0, 1.0)))
		var hw := mono(600).get_string_size(str(rank), HORIZONTAL_ALIGNMENT_LEFT, -1, 58).x
		c.draw_string(mono(500), Vector2(col.get_center().x - hw * 0.5 - 9.0, rect.position.y + 52.0), "#", HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color(gold, 0.75 * gold.a))
		push(c, rect.get_center(), k)
	else:
		c.draw_string(mono(600), Vector2(col.position.x + 20.0, rect.position.y + 66.0), "#–", HORIZONTAL_ALIGNMENT_LEFT, -1, 34, Color(gold, 0.8 * gold.a))
	var tx := rect.position.x + 106.0
	label(c, str(info.get("kick", "")), Vector2(tx, rect.position.y + 33.0), 11, Color(UI_MUTE, 0.85 * a), 0.9)
	tracked(c, geist(700), "Claim your spot" if rank > 0 else "Get on the board", Vector2(tx, rect.position.y + 64.0), 26, -1.3, Color(UI_TXT, a))
	label(c, "register · free · 20 sec", Vector2(tx, rect.position.y + 85.0), 11, Color(UI_MUTE, 0.7 * a), 0.9)
	var gc := Vector2(rect.end.x - 42.0, rect.get_center().y)
	c.draw_circle(gc + Vector2(0, 4), 26.0, Color(0, 0, 0, 0.25 * a), true, -1.0, true)
	c.draw_circle(gc, 26.0, Color(UI_PAPER, a), true, -1.0, true)
	var nudge := 0.0
	var ph := fmod(maxf(age - 1.8, 0.0), 2.4) / 2.4
	if age > 1.8 and ph > 0.7:
		nudge = sin((ph - 0.7) / 0.3 * PI) * 4.0
	var ac := gc + Vector2(nudge, 0)
	var ink := Color(UI_INK, a)
	c.draw_line(ac + Vector2(-8, 0), ac + Vector2(8, 0), ink, 2.8, true)
	c.draw_line(ac + Vector2(2, -6.5), ac + Vector2(8.5, 0), ink, 2.8, true)
	c.draw_line(ac + Vector2(2, 6.5), ac + Vector2(8.5, 0), ink, 2.8, true)
	pop_t(c)


# What the register button says for a best of `best` metres against a
# board page of `scores` (best first). rank 0 = not on this page / no run.
static func register_info(best: int, scores: Array) -> Dictionary:
	if best <= 0:
		return {"rank": 0, "kick": "no run on the board yet"}
	var ahead := 0
	for sc in scores:
		if float(sc) > float(best):
			ahead += 1
	if scores.size() >= 50 and ahead >= scores.size():
		return {"rank": 0, "kick": "%s · this season" % metres(best)}
	var who := "you'd lead the season" if ahead == 0 else ("one player ahead" if ahead == 1 else "%d players ahead" % ahead)
	return {"rank": ahead + 1, "kick": "%s · %s" % [metres(best), who]}


# THE BURST: a ring and `n` sparks flying out from `at`, `t` seconds after
# the tap (0 .. BURST_T). Stateless: the caller keeps the start time.
const BURST_T := 0.75

static func burst(c: CanvasItem, at: Vector2, t: float, n := 8, col := Color(1, 1, 1), glow := UI_GOLD, reach := 70.0) -> void:
	if t < 0.0 or t > BURST_T:
		return
	var x := t / BURST_T
	var e := 1.0 - pow(2.0, -8.0 * x)
	c.draw_arc(at, 10.0 + 80.0 * e, 0.0, TAU, 40, Color(col, 0.8 * (1.0 - x)), maxf(0.6, 2.0 * (1.0 - x)), true)
	for i in n:
		var ang := TAU * float(i) / n + 0.37 * float(i % 3)
		var d := (0.75 + 0.35 * float((i * 7) % 5) / 4.0) * reach * e
		var p := at + Vector2(cos(ang), sin(ang)) * d
		var r := lerpf(3.2, 0.8, x)
		c.draw_circle(p, r * 2.4, Color(glow, 0.25 * (1.0 - x)), true, -1.0, true)
		c.draw_circle(p, r, Color(col, 1.0 - x), true, -1.0, true)


# THE CLAY HEART (2026-10-22, step 4: "clay hearts for lives"). One life,
# drawn as a puffy lump of clay: the heart outline as rings shrinking to
# its middle, each ring shaded as a dome lit from the upper left (so it
# reads round, not flat), a darker lip under it like the buttons', a soft
# highlight on the left lobe and a few pressed-in specks. `full` false:
# the life is gone -- a flat, pale dent where the heart was. `squash` > 0
# squashes it flat and wide (the moment a life is lost).
const HEART_RINGS := [1.0, 0.82, 0.6, 0.34, 0.0]

static func clay_heart(c: CanvasItem, centre: Vector2, size: float, col: Color, a: float, full := true, squash := 0.0) -> void:
	var k := Vector2(1.0 + 0.35 * squash, 1.0 - 0.45 * squash) * size / 34.0
	var outline := _heart_points(32)
	if not full:
		var dent := PackedVector2Array()
		for p in outline:
			dent.append(centre + p * k)
		c.draw_colored_polygon(dent, Color(PILL_BODY, 0.28 * a))
		var ring := dent.duplicate()
		ring.append(dent[0])
		c.draw_polyline(ring, Color(1, 1, 1, 0.35 * a), 1.2, true)
		return
	# The lip: the same heart a little lower, in the clay's shadow.
	var lip := PackedVector2Array()
	for p in outline:
		lip.append(centre + (p + Vector2(0, 2.6)) * k)
	c.draw_colored_polygon(lip, Color(col.darkened(0.45), a))
	# The body: ring by ring, each band shaded as a dome. draw_primitive,
	# not draw_polygon: a band piece is drawn as given (a quad, or the
	# centre's triangle), never triangulated -- near the notch a piece can
	# fold over itself, which the triangulator refuses with an error.
	var light := Vector3(-0.55, -0.6, 0.6).normalized()
	for ri in HEART_RINGS.size() - 1:
		var s0: float = HEART_RINGS[ri]
		var s1: float = HEART_RINGS[ri + 1]
		for i in outline.size():
			var j := (i + 1) % outline.size()
			var corners := [[outline[i], s0], [outline[j], s0], [outline[j], s1], [outline[i], s1]]
			if s1 == 0.0:
				corners.pop_back()       # the middle: one point, a triangle
			var pts := PackedVector2Array()
			var cols := PackedColorArray()
			for q in corners:
				pts.append(centre + q[0] * q[1] * k)
				cols.append(_clay_shade(col, q[0], q[1], light, a))
			c.draw_primitive(pts, cols, PackedVector2Array())
	var edge := PackedVector2Array()
	for p in outline:
		edge.append(centre + p * k)
	edge.append(edge[0])
	c.draw_polyline(edge, Color(col.darkened(0.3), a), 1.0, true)
	# The highlight on the left lobe, and three specks pressed into the clay.
	c.draw_circle(centre + Vector2(-8.5, -6.0) * k, 3.4 * k.y, Color(1, 1, 1, 0.38 * a))
	c.draw_circle(centre + Vector2(-9.5, -7.0) * k, 1.5 * k.y, Color(1, 1, 1, 0.5 * a))
	for sp in [Vector2(5.0, -3.0), Vector2(-2.0, 6.0), Vector2(8.0, 4.0)]:
		c.draw_circle(centre + sp * k, 0.8 * k.y, Color(col.darkened(0.3), 0.6 * a))


# The heart's outline around its middle, ~34 units across (the classic
# heart curve, x = 16 sin^3 t, y = 13 cos t - 5 cos 2t - 2 cos 3t - cos 4t,
# turned screen-way up and centred on its bulk rather than its box).
static func _heart_points(n: int) -> PackedVector2Array:
	var pts := PackedVector2Array()
	for i in n:
		var t := TAU * float(i) / n
		var x := 16.0 * pow(sin(t), 3.0)
		var y := 13.0 * cos(t) - 5.0 * cos(2.0 * t) - 2.0 * cos(3.0 * t) - cos(4.0 * t)
		pts.append(Vector2(x, -y - 2.5))
	return pts


# A point of the heart at ring `s` (1 = its edge, 0 = its middle), shaded
# as if the heart were a dome: the edge faces out, the middle faces you.
static func _clay_shade(col: Color, p: Vector2, s: float, light: Vector3, a: float) -> Color:
	var d := p.normalized() if p.length() > 0.001 else Vector2.ZERO
	var n := Vector3(d.x * s, d.y * s, sqrt(maxf(0.0, 1.0 - s * s * 0.85))).normalized()
	var lit := clampf(n.dot(light), 0.0, 1.0)
	return Color(col.darkened(0.32).lerp(col.lightened(0.22), lit), a)


# A distance the way the game writes it: "1 240 m". Thin groups of three,
# a space (never a comma: it reads the same in every country).
static func metres(m: int) -> String:
	var txt := str(m)
	var out := ""
	while txt.length() > 3:
		out = " " + txt.substr(txt.length() - 3) + out
		txt = txt.substr(0, txt.length() - 3)
	return txt + out + " m"


# Text centred on a point (the baseline maths is the fiddly part, so it
# lives in one place too).
static func centre_text(c: CanvasItem, font: Font, text: String, at: Vector2, size: int, col: Color) -> void:
	var w: float = font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x
	c.draw_string(font, at - Vector2(w * 0.5, -size * 0.35), text, HORIZONTAL_ALIGNMENT_LEFT, -1, size, col)


func _text(font: Font, text: String, c: Vector2, size: int, col: Color) -> void:
	centre_text(self, font, text, c, size, col)


# Every pill here is at least 66 units tall: 48 pt on the phone (the
# sum is in menu.gd, TAP_MIN), and the last one stops clear of the home
# indicator.
# THE END SCREEN IN C (STEP_6_BRIEF_UI_C.md section 4), the menu's grid:
# the run's numbers on the left, the actions in a column on the right,
# the world (dimmed) between them. The distance counts up in Geist Mono
# (ease-out over COUNT_S); a new best then lands with a burst and its own
# sound. RETRY is the paper-white main action (the fail-screen rule: the
# way back in is the loudest button); SHARE and MENU glass under it. A
# guest whose run would make the board's first page gets THE REGISTER
# BUTTON over RETRY (end_register); any other guest a quiet JOIN row.
const END_COL := 398.0
const SAFE_X := 88.0        # clear of the notch, as the menu (menu.gd MARGIN)
const SAFE_BOTTOM := 30.0

func _draw_end_screen(screen: Vector2, _font: Font) -> void:
	var a := end_alpha
	var dim := Color(0.05, 0.04, 0.09, 0.78 * a)
	draw_polygon(PackedVector2Array([Vector2.ZERO, Vector2(screen.x, 0), screen, Vector2(0, screen.y)]),
		PackedColorArray([dim, Color(dim, dim.a * 0.75), Color(dim, dim.a * 0.75), dim]))
	var x := SAFE_X
	var shown := end_distance
	if end_metres >= 0:
		var u := clampf(_end_t / COUNT_S, 0.0, 1.0)
		shown = metres(int(round(end_metres * (1.0 - pow(1.0 - u, 3.0)))))
	var top := screen.y * 0.5 - 118.0
	var r0 := rise(_end_t, 0.0, 0.6) * a
	label(self, "Run over", Vector2(x + 2.0, top), 12, Color(UI_MUTE, r0), 2.2)
	tracked(self, mono(600), shown, Vector2(x - 4.0, top + 92.0), 96, -5.0, Color(UI_TXT, r0))
	var r1 := rise(_end_t, 0.15, 0.6) * a
	if end_roast != "":
		draw_string(geist(500), Vector2(x, top + 134.0), end_roast, HORIZONTAL_ALIGNMENT_LEFT, screen.x - x - END_COL - SAFE_X - 40.0, 21, Color(UI_TXT, 0.92 * r1))
	var gold := Color(UI_GOLD, a)
	if end_new_best:
		_draw_burst(Vector2(x + 140.0, top + 50.0), _end_t - COUNT_S)
		if _end_t >= COUNT_S:
			var k := intro_k(_end_t, COUNT_S)
			push(self, Vector2(x + 60.0, top + 168.0), k)
			label(self, "New best", Vector2(x, top + 176.0), 16, gold, 3.0)
			pop_t(self)
	elif end_best != "":
		label(self, end_best, Vector2(x, top + 176.0), 13, Color(gold, gold.a * r1), 2.0)
	var board := end_rank if end_beat == "" else (end_beat if end_rank == "" else end_rank + "  ·  " + end_beat)
	if board != "":
		label(self, board, Vector2(x, top + 204.0), 11, Color(UI_MUTE, 0.9 * r1), 1.4)

	# The column of actions, from the bottom up.
	var cx := screen.x - SAFE_X - END_COL
	var row_y := screen.y - SAFE_BOTTOM - 62.0
	share_rect = Rect2(Vector2(cx, row_y), Vector2(96.0, 62.0))
	menu_rect = Rect2(Vector2(cx + 108.0, row_y), Vector2(END_COL - 108.0, 62.0))
	retry_rect = Rect2(Vector2(cx, row_y - 14.0 - 92.0), Vector2(END_COL, 92.0))
	var ra := _arrive("retry", retry_rect.get_center(), 0.2) * a
	capsule_button(self, retry_rect, UI_PAPER, UI_PAPER.darkened(0.04), ra, 0.0, _state("retry"))
	tracked(self, geist(700), "Retry", retry_rect.position + Vector2(30.0, 60.0), 42, -1.8, Color(UI_INK, ra))
	_play_arrow(Vector2(retry_rect.end.x - 44.0, retry_rect.get_center().y), ra)
	pop_t(self)
	_draw_share_button(share_rect, _arrive("share", share_rect.get_center(), 0.26) * a, 1.0)
	pop_t(self)
	var ma := _arrive("menu", menu_rect.get_center(), 0.3) * a
	button(self, menu_rect, "Menu", "glass", _state("menu"), 18, ma)
	pop_t(self)
	join_rect = Rect2()
	if end_join:
		if not end_register.is_empty():
			join_rect = Rect2(Vector2(cx, retry_rect.position.y - 16.0 - REGISTER_SIZE.y), Vector2(END_COL, REGISTER_SIZE.y))
			var ja := _arrive("", join_rect.get_center(), 0.45) * a
			register_button(self, join_rect, maxf(_end_t - 0.45, 0.0), end_register, _state("join"), ja, press.scale("join") if press != null else 1.0)
			pop_t(self)
		else:
			join_rect = Rect2(Vector2(cx, retry_rect.position.y - 14.0 - 58.0), Vector2(END_COL, 58.0))
			var ja := _arrive("join", join_rect.get_center(), 0.4) * a
			capsule_button(self, join_rect, GLASS_TOP, GLASS_BOTTOM, ja, 0.0, _state("join"))
			draw_string(geist(600), join_rect.position + Vector2(18.0, 27.0), "Join the leaderboard", HORIZONTAL_ALIGNMENT_LEFT, -1, 17, Color(UI_TXT, ja))
			label(self, "post your distance · free", join_rect.position + Vector2(18.0, 45.0), 10, Color(UI_MUTE, ja), 0.9)
			label(self, "→", Vector2(join_rect.end.x - 32.0, join_rect.get_center().y + 6.0), 18, Color(UI_GOLD, ja), 0.0)
			pop_t(self)
	for b in _sparks:
		burst(self, b[0], _t - float(b[1]), 8, Color(1, 1, 1), UI_GOLD, 70.0)


# SHARE: a glass button with the phone's own share sign (a tray open at
# the top, an arrow out of it) -- smaller than RETRY, the way back in
# stays the loudest. `a` already carries the arrival.
func _draw_share_button(rect: Rect2, a: float, _k: float) -> void:
	var state := _state("share")
	capsule_button(self, rect, GLASS_TOP, GLASS_BOTTOM, a, 0.0, state)
	var o := rect.get_center() + Vector2(0, 2)
	var col := Color(UI_TXT, 0.95 * a)
	draw_polyline(PackedVector2Array([o + Vector2(-5, -5), o + Vector2(-11, -5), o + Vector2(-11, 13),
		o + Vector2(11, 13), o + Vector2(11, -5), o + Vector2(5, -5)]), col, 2.2, true)
	draw_line(o + Vector2(0, 5), o + Vector2(0, -16), col, 2.2, true)
	draw_polyline(PackedVector2Array([o + Vector2(-6, -10), o + Vector2(0, -16), o + Vector2(6, -10)]), col, 2.2, true)


# NEW BEST: amber and white sparks flying out from the number and fading,
# `t` seconds after it landed (nothing before).
const BURST_S := 0.9

func _draw_burst(at: Vector2, t: float) -> void:
	if t < 0.0 or t > BURST_S:
		return
	var e := t / BURST_S
	var out := 1.0 - pow(1.0 - e, 2.0)
	for i in 22:
		var ang := TAU * float(i) / 22.0 + 0.3 * sin(float(i) * 1.7)
		var reach := (70.0 + 50.0 * fposmod(float(i) * 0.618, 1.0)) * (0.4 + 1.6 * out)
		var p := at + Vector2(cos(ang) * reach * 1.6, sin(ang) * reach)
		var col: Color = UI_GOLD if i % 3 != 0 else Color.WHITE
		draw_circle(p, 5.0 * (1.0 - e) + 1.0, Color(col, 1.0 - e))
