extends Node
# ============================================================
# PALETTE — the fixed colour language of the game.
#
# These are a NON-NEGOTIABLE part of the visual identity:
#   magenta = death, cyan = safe, amber = goal.
# Every entity reads its colours from here so the meaning stays
# consistent no matter which script does the drawing.
# ============================================================

const BG := Color("0a0612")
const FLOOR := Color("160c28")
const FLOOR_LINE := Color("2b1b4d")
const WALL_TOP := Color("311a5c")
const WALL_LEFT := Color("1a0e33")
const WALL_RIGHT := Color("120a24")
const EDGE := Color("00fff2")        # cyan - safe
const PLAYER := Color("7dfaff")      # cyan - safe
const HAZ := Color("ff2bd6")         # magenta - death
const CHAIN := Color("ff7a1f")
const CHASER := Color("ff2b6b")
const GOAL := Color("ffd23d")        # amber - goal
const PIT := Color("05030a")
const TEXT := Color("a89fc2")


# ============================================================
# NEON GLOW
#
# The game renders in HDR, which means a colour is allowed to be
# BRIGHTER than pure white. The bloom pass is set to only pick up
# things brighter than white (glow threshold = 1.0).
#
# So: anything passed through glow() below lights up, and anything
# not passed through it never does. That's how the dark floor stays
# dark while the neon edges bloom — and it's why the touch controls,
# which never call this, keep their exact frosted-glass look.
#
# Turn NEON down to 1.0 to switch the bloom off everywhere at once.
# ============================================================
const NEON := 2.0


func glow(c: Color, amount: float = NEON) -> Color:
	return Color(c.r * amount, c.g * amount, c.b * amount, c.a)


# THE TYPE (STEP_6_BRIEF_UI_C.md, 2026-12-14): the game's default font is
# Geist (assets/fonts/, SIL Open Font License), set here -- the first
# autoload -- before any screen draws, so every label, LineEdit and
# ThemeDB.fallback_font call site uses it. The weights live in hud.gd
# (Hud.geist / Hud.mono / Hud.bold).
func _ready() -> void:
	var fv := FontVariation.new()
	fv.base_font = load("res://assets/fonts/Geist.ttf")
	fv.variation_opentype = {TextServerManager.get_primary_interface().name_to_tag("wght"): 450}
	ThemeDB.fallback_font = fv
