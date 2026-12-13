extends SceneTree
# ============================================================
# PITCH CHECK — the speed ramp's pitch lock (step 6, section 3), measured
# and made listenable, headless.
#
#   godot --headless --path . -s tools/pitch_check.gd -- out=../the-last-game-build/pitch_check speed=1.2
#
# The song plays through a bus of its own: [capture: dry] -> pitch shift ->
# [capture: wet]. Two kinds of WAV come out of it (16-bit stereo):
#   lat_fftN_dry.wav / lat_fftN_wet.wav  the same 3 s before and after the
#        effect at pitch 0.999: the wet one is the dry one delayed by the
#        effect's latency (cross-correlate them to measure it).
#   clip_x1.00.wav            the song as it is (the reference)
#   clip_xS_nolock.wav        sped up to S, pitch rising (pitch_lock false)
#   clip_xS_lock_fftN.wav     sped up to S, key kept (pitch_lock true) at
#        each FFT size: smaller = less delay, rougher sound.
# Real time (the headless audio driver mixes on a timer): about a minute.
# Plays nothing out loud and writes no save file.
# ============================================================

const SONG := "res://assets/audio/fuffens_endless.wav"
const FROM_S := 70.0            # a busy part of the song
const LAT_S := 3.0
const CLIP_S := 12.0
const LAT_PITCH := 0.999
const FFTS := [AudioEffectPitchShift.FFT_SIZE_512, AudioEffectPitchShift.FFT_SIZE_1024, AudioEffectPitchShift.FFT_SIZE_2048]
const FFT_N := {AudioEffectPitchShift.FFT_SIZE_512: 512, AudioEffectPitchShift.FFT_SIZE_1024: 1024, AudioEffectPitchShift.FFT_SIZE_2048: 2048}

var _bus := -1
var _player: AudioStreamPlayer


func _initialize() -> void:
	var progress = root.get_node_or_null("Progress")
	if progress != null:
		progress.save_enabled = false
	_run()


func _run() -> void:
	var out := "../the-last-game-build/pitch_check"
	var speed := 1.2
	for a in OS.get_cmdline_user_args():
		var kv: PackedStringArray = a.split("=")
		if kv.size() == 2 and kv[0] == "out":
			out = kv[1]
		if kv.size() == 2 and kv[0] == "speed":
			speed = float(kv[1])
	out = ProjectSettings.globalize_path("res://").path_join(out).simplify_path()
	DirAccess.make_dir_recursive_absolute(out)
	_bus = AudioServer.bus_count
	AudioServer.add_bus(_bus)
	AudioServer.set_bus_name(_bus, "PitchCheck")
	AudioServer.set_bus_send(_bus, "Master")
	_player = AudioStreamPlayer.new()
	_player.stream = load(SONG)
	_player.bus = "PitchCheck"
	root.add_child(_player)
	var rate := int(AudioServer.get_mix_rate())
	print("PITCH CHECK mix rate %d Hz, driver %s, out %s" % [rate, AudioServer.get_driver_name(), out])
	for fft in FFTS:
		# 0.999, not 1.0: at exactly 1.0 Godot skips the effect (measured: zero delay,
		# a perfect copy), so nothing would be measured. 1.7 cents is inaudible.
		var r: Array = await _record(LAT_S, 1.0, LAT_PITCH, fft)
		_save(out.path_join("lat_fft%d_dry.wav" % FFT_N[fft]), r[0], rate)
		_save(out.path_join("lat_fft%d_wet.wav" % FFT_N[fft]), r[1], rate)
		print("LAT fft %d: formula %d samples = %.1f ms (fft x 3/4, oversampling 4)" % [FFT_N[fft], FFT_N[fft] * 3 / 4, FFT_N[fft] * 0.75 / rate * 1000.0])
	var ref: Array = await _record(CLIP_S, 1.0, -1.0, 0)
	_save(out.path_join("clip_x1.00.wav"), ref[1], rate)
	var nolock: Array = await _record(CLIP_S, speed, -1.0, 0)
	_save(out.path_join("clip_x%.2f_nolock.wav" % speed), nolock[1], rate)
	for fft in FFTS:
		var c: Array = await _record(CLIP_S, speed, 1.0 / speed, fft)
		_save(out.path_join("clip_x%.2f_lock_fft%d.wav" % [speed, FFT_N[fft]]), c[1], rate)
	print("PITCH CHECK done")
	quit()


# [dry, wet] frames of `seconds` of the song at player pitch `pitch`,
# through a pitch shift of `fx_pitch` (-1: no effect).
func _record(seconds: float, pitch: float, fx_pitch: float, fft: int) -> Array:
	while AudioServer.get_bus_effect_count(_bus) > 0:
		AudioServer.remove_bus_effect(_bus, 0)
	var dry := AudioEffectCapture.new()
	dry.buffer_length = 1.0
	var wet := AudioEffectCapture.new()
	wet.buffer_length = 1.0
	AudioServer.add_bus_effect(_bus, dry)
	if fx_pitch > 0.0:
		var fx := AudioEffectPitchShift.new()
		fx.pitch_scale = fx_pitch
		fx.fft_size = fft
		fx.oversampling = 4
		AudioServer.add_bus_effect(_bus, fx)
	AudioServer.add_bus_effect(_bus, wet)
	await process_frame
	_player.pitch_scale = pitch
	_player.play(FROM_S)
	var want := int(seconds * AudioServer.get_mix_rate())
	var a := PackedVector2Array()
	var b := PackedVector2Array()
	var guard := Time.get_ticks_msec() + int(seconds * 4000.0) + 5000
	while (a.size() < want or b.size() < want) and Time.get_ticks_msec() < guard:
		await process_frame
		a.append_array(dry.get_buffer(dry.get_frames_available()))
		b.append_array(wet.get_buffer(wet.get_frames_available()))
	_player.stop()
	a.resize(mini(a.size(), want))
	b.resize(mini(b.size(), want))
	return [a, b]


func _save(path: String, frames: PackedVector2Array, rate: int) -> void:
	var f := FileAccess.open(path, FileAccess.WRITE)
	var n := frames.size()
	f.store_buffer("RIFF".to_ascii_buffer())
	f.store_32(36 + n * 4)
	f.store_buffer("WAVEfmt ".to_ascii_buffer())
	f.store_32(16)
	f.store_16(1)
	f.store_16(2)
	f.store_32(rate)
	f.store_32(rate * 4)
	f.store_16(4)
	f.store_16(16)
	f.store_buffer("data".to_ascii_buffer())
	f.store_32(n * 4)
	var pcm := PackedByteArray()
	pcm.resize(n * 4)
	for i in n:
		pcm.encode_s16(i * 4, int(clampf(frames[i].x, -1.0, 1.0) * 32767.0))
		pcm.encode_s16(i * 4 + 2, int(clampf(frames[i].y, -1.0, 1.0) * 32767.0))
	f.store_buffer(pcm)
	print("WROTE %s (%.1f s)" % [path.get_file(), float(n) / rate])
