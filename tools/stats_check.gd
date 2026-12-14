extends SceneTree
# ============================================================
# STATS CHECK — the play stats' live acceptance (STEP_6_BRIEF_RETURNS.md):
# one real note to Talo, marked as a DEV build (the headless editor is a
# debug build), from a throwaway device ID that starts with "check-".
#
#   godot --headless --path . -s tools/stats_check.gd
#
# Prints "STATS CHECK PASS" when Talo took the identify and the event,
# or the step that failed and Talo's answer (a 403 on the event = the
# game's key has no write:events scope yet, docs/TALO_SETUP.md).
# tools/returns.py --dev then shows the note. Writes no save file:
# Progress.save_enabled is off and the consent answer is set in memory.
# ============================================================

var _t := 0.0
var _started := false


func _initialize() -> void:
	pass


func _process(delta: float) -> bool:
	_t += delta
	if not _started:
		_started = true
		_run()
	return _t > 40.0


func _run() -> void:
	var progress = root.get_node("Progress")
	progress.save_enabled = false
	var consent = root.get_node("Consent")
	var talo = root.get_node("Talo")
	if not talo.configured():
		print("STATS CHECK FAIL: no Talo key in talo.cfg")
		quit(1)
		return
	consent.stats = 1
	consent.stats_version = consent.STATS_VERSION
	consent.device_id = "check-" + Crypto.new().generate_random_bytes(8).hex_encode()
	talo.allow_tool_notes = true
	print("STATS CHECK device %s, debug build %s" % [consent.device_id, OS.is_debug_build()])
	await talo.send_play_note(true)
	var ok: bool = talo._note_sent and not talo._device_ids.is_empty()
	print("STATS CHECK %s (alias %s)" % ["PASS" if ok else "FAIL", str(talo._device_ids.get("alias", "-"))])
	quit(0 if ok else 1)
