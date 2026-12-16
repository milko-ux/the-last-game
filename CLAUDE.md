# THE LAST GAME — Project Brief for Claude Code

## Who you're working with

Milko — musician/creative director (ODZ collective), self-taught builder with **zero prior coding or game-dev background**. All development happens through AI assistance. Communicates in Swedish and English.

**How to work with Milko:**
- Zero prior Godot/GDScript knowledge. The first time you use a technical term in a session (scene, node, script, signal, shader, commit, export, uniform, vertex), give a one-line plain-English explanation — an analogy helps. Never say "just tweak the X function" — always state the exact file path and show the exact code change.
- After finishing a task, summarise in plain English: what changed, why it matters for how the game looks/feels/plays, and whether Milko needs to do anything.
- Milko is hands-off from the terminal by preference — execute builds and commands directly, but narrate what you're doing and why.
- Mobile-first lens always: touch responsiveness and iPhone performance beat desktop assumptions.
- Responds well to honest, data-backed pushback. Don't agree with an idea that works against the game or the schedule — say so, explain why, propose the alternative.

## Milko's hard rules — these are not negotiable

1. **Never push to GitHub without staging the diff and getting an explicit go-ahead.** Show `git diff --staged` and wait for a yes. No exceptions, no "this one's trivial". A hook (`.claude/hooks/git-push-gate.sh`) denies Claude's push outright; **Milko pushes himself with `! git push origin phase-r-prototype`, which the gate does not see — measured 2026-09-22, commit `ba2e2ee` went through that way.**
2. **One commit per section of a brief.** Not one commit per session, not one per file — per section, so any single piece can be reverted on its own.
3. **Update "Where we are" in `prototype/README.md` at the end of every session.** It is the canonical snapshot and the first thing the next session reads. If it's stale, the next session starts wrong.
4. **Judging how the game looks and feels is Milko's job, on his phone.** Never open a visible game window on his Mac to play or look at the game. Code only runs the game invisibly in the background (headless bots, validators and the screenshot tools).
   Godot is only run with --headless. Screenshot/probe jobs that need a renderer are batched at the end of a section, run with ALLOW_WINDOW=1, and announced first. (Enforced by `.claude/hooks/block-godot-window.sh`; the Godot MCP's `play_scene`, `run_test_scenario` and `deploy_to_android` are denied in `.claude/settings.json`.)
5. **Always run Godot from scripts with a kill switch.** A script error makes a `-s` tool spin forever and there is no `timeout` on this Mac.
6. **Bots and tools set `Progress.save_enabled = false`** — never let one write the save file.
7. **Never make things more complicated than they need to be — one file per real thing.** A new song = one audio file + one beatmap. A tempo variant = audio only, scaled in code. If a change needs a second copy of something that already exists, that is the signal to stop and ask whether it needs to exist at all.
8. **Before the FIRST upload to App Store Connect / TestFlight, STOP and ask Milko to confirm the final bundle ID — confirmed 2026-10-15: `se.karrot.thelastgame`, one iOS preset, cable builds use it too. If App Store Connect refuses it, STOP and tell Milko before switching to the fallback `se.karrot.lastgame`. The first upload locks the bundle ID forever.**

## What this project is

A mobile game built in Godot 4 (GDScript). **One endless run, driven by music.** How far can you get. The song is the level: hazards are placed from a beatmap, so the course and the track are the same thing.

- **GitHub:** github.com/milko-ux/the-last-game
- **Target platforms:** iOS, Android. A local HTTPS web build on Milko's iPhone is the testing loop.
- **Active branch:** `phase-r-prototype`. Everything new lives in `prototype/`.

**Read `prototype/README.md`'s "Where we are" section first, every session.** It's the live status. This file carries only what outlives any one phase. The phase-by-phase history is in `docs/PHASE_LOG.md`.

**The plan to launch is `docs/ROADMAP.md`: read it at the start of every session.** Finish a step's 'done when' before starting the next step. Small fixes can happen anywhere; new features wait for their step. If a request doesn't fit the current step, tell me before building it.

## The pivot — what's live and what's history

The project began as an isometric neon-synthwave maze game with 30 hand-authored levels (Phases 0–3: touch controls, difficulty tiers, a Talo backend for accounts and leaderboards). **That game is no longer what's being built, and since 2026-09-23 it is no longer in the repo (tag `archive/2d-game`).** The synthwave art direction is dropped.

The isometric maze itself (`main.gd`, `main.tscn`, `entities/`, `levels.json`, `autoload/iso.gd`, `tools/check_levels.py`) was DELETED on 2026-09-23 — it lives at the git tag `archive/2d-game`. What remains of the 2D game (`ui/`, and the `Profile`/`Consent`/`Talo`/`Palette`/`Progress` autoloads) **is not history at all**.

**Do not "clean up" the 2D code.** Phase E Stage 2 (the menu and the leaderboard) is built on it: `autoload/talo.gd` is the only file in the project that talks to the internet, `autoload/consent.gd` owns GDPR consent and the self-declared country, and `ui/leaderboard_screen.gd` + `ui/account_panel.gd` are the screens. `autoload/palette.gd` and `autoload/progress.gd` are already read by the prototype's HUD and unlock logic. All of these must stay in the export.

`autoload/profile.gd` stays too: the menu's nickname (RANDOM / EDIT) is `Profile`. Every file in the repo is now reachable from `prototype/menu.tscn`, the autoloads, `tools/` or the export preset (the scan of 2026-09-23); the model sources in `assets/models/` and the three song MP3s are reached by paths built at runtime — by the headless tools only: the MP3s are kept out of the pack (`*.mp3` in the preset's `exclude_filter`, 2026-09-29), the game plays `fuffens_endless.wav`, and `tools/make_endless_audio.py` cuts that WAV from `fuffens_instrumental_vers.mp3`.

Briefs, in order: `docs/briefs/done/PHASE_R_BRIEF.md` + `PHASE_R_ADDENDUM_1..4.md` (done), then `PHASE_E_BRIEF_1_ENDLESS.md` (the endless run, which supersedes the level-based game; live), then `docs/briefs/done/PHASE_A_BRIEF_1..5` (art: creature, world, materials, motion, props, walk; done) and `PHASE_A_BRIEF_6_LIGHT.md` (light; live, sections 1–4 built).

## Art direction

The goal is a **premium, modern 2026 look. No AI slop.** Everything in frame should read as deliberately designed and deliberately made — not as something a generator produced and nobody looked at twice.

- **The monolith canyon** (Milko's pick 2026-10-21, `docs/concept/directions/D_monolith_canyon.png`; it replaced "dark stone, grey fog"). A cream limestone runway above a sea of clouds; pastel faceted stone mesas (lilac, sage, sand, slate blue) rising out of the clouds, mostly below the runway; a warm low sun, a hazy sky with far mesas on the horizon; shadows lilac, never black. **Next, once Milko approves the canyon: the time of day progressing with the run (sunrise → sunset → night)** — the palette's canyon colours are grouped as one time of day for that. Build plan: `STEP_3_BRIEF_2_CANYON.md`.
- **The interface: direction C, "Instrument"** (Milko's pick 2026-12-14, `STEP_6_BRIEF_UI_C.md`): Geist + Geist Mono (`assets/fonts/`, SIL OFL), flat smoked-glass panels with a hairline edge, ONE paper-white main action per screen, gold only for the prize, sage for "on". Every screen draws with `prototype/hud.gd`'s kit — a new screen uses it, never its own button style.
- **Clay beings.** The player is a one-eyed clay creature with four flippers and two legs. It walks, it tucks in the air, it spins once per jump.
- **Textures: procedural, or baked in Blender from our own 3D models — never AI images as textures** (rule changed 2026-09-23; it was "procedural only"). Materials are generated in shader code from noise and vertex colours, or baked from our own meshes. Blender is at `/Applications/Blender.app/Contents/MacOS/Blender` and is **always run headless (`-b`)**. Vertex colours sampled from a bake are allowed; a generated image file is not.
- **Higgsfield is a pre-production tool, not a production one.** Use it for concept references and for image-to-3D model generation. Never for in-game textures.
- **Colour logic is fixed and means something:** **magenta = will kill you · cyan = safe · amber = goal.** Every colour in the world lives in `prototype/palette.gd` (`WorldPalette`) and nowhere else.

## Rules that were learned the hard way — keep them

- **`levels/verdicts.json` ships the fairness verdicts of laps 0–9.** After touching `placement.gd`, `rules.gd`, `hazard_math.gd`, `fairness.gd`, the curriculum or the beatmap, **bump `LapGen.LAYOUT_VERSION`** and re-run `godot --headless --path . -s tools/lap_stats.gd -- laps=0-9 write=1` (~3 min). Forget, and the phone validates every lap live — that's the difference between a 2.2 s load and a 6.5 s one.
- **The validator bot must be judged at `fps=60`.** At 30 it can graze a wall by centimetres.
- **Layout hashes are the proof a refactor changed nothing.** `tools/plan_stats.gd` prints `HASH level=N`; they must not change.
- **Any new material or particle effect must be added to `prototype/prewarm.gd`**, or its first use is a frame hitch on the phone.
- **Knobs are ALWAYS an argument** (`field.knobs_of(spec)`, `Rules.x(k)`), never a global.
- **Nothing that can raise, and no `JavaScriptBridge`, inside a `RenderingServer.frame_post_draw` callback.**
- **Every loading gate needs a ceiling** (`FrameMeter.LABEL_TIMEOUT_MS`, 2 s, then carry on and mark the line `TIMED OUT`).
- **A branch behind `OS.has_feature("web")`, or anything reading a file the exporter transforms, has been tested by nothing on this Mac.**
- **An acceptance number must measure the thing that can break.** "Zero drift during stance" was true and useless — nothing in it said how far a planted foot could be from its hip.
- **The speed ramp runs the game at `Engine.time_scale` = the song's rate while playing** (step 6). Every `delta` in a run is sped up: anything that measures REAL time (frame times, UI fades, the HUD) divides by `Engine.time_scale`. Anything that is part of the fairness verdicts' fingerprint (`curriculum.json`, the four `LapGen.LAYOUT_SCRIPTS`) must not carry settings that change without changing the course.
- **Headless audio is not clocked:** the Dummy driver's song falls ~4 % behind real time (~10 % with the pitch lock). A clock-vs-song number from a headless run means nothing; the phone's black box is the judge.
- **`tools/shot.gd` is flaky for a paired screenshot** (its clock disagrees with the run's after a fast load). Use `tools/shot_walk.gd` (`--fixed-fps 60`, `cam=game`) when a frame must be reproducible.

## Build, serve, test

Godot 4.7.1 lives at `/Users/benim/Downloads/Godot.app/Contents/MacOS/Godot` — not on PATH, call the full path.

```
tools/package_web.sh                     # export + zip (preset "Web (Phase R)"), refuses a stale zip
godot --headless --path . --export-debug "iOS" ../the-last-game-build/ios/TheLastGame.ipa   # the iPhone app: an Xcode project (roadmap step 2)
godot --headless --path . --export-debug "Android" ../the-last-game-build/android/TheLastGame.apk   # the Android cable app (Nothing Phone 3, 2026-12-13)
~/Library/Android/sdk/platform-tools/adb install -r ../the-last-game-build/android/TheLastGame.apk   # install over USB
tools/package_android.sh                 # the Google Play AAB (preset "Android (Play)": Gradle, release, signed with the upload key in ~/.thelastgame/android/)
tools/serve.py tls                       # HTTPS on the LAN, port 8443, self-signed
```

**Android toolchain** (2026-12-13): JDK 17 from `brew install openjdk@17` (Godot editor setting `export/android/java_sdk_path`), SDK at `~/Library/Android/sdk` (platform-tools + build-tools 36.1.0), Godot's debug keystore in `~/Library/Application Support/Godot/keystores/`. The Android preset uses the prebuilt template (no Gradle). The share sheet (`native/share/`) is iOS-only: SHARE does nothing on Android. The black box: `adb exec-out run-as se.karrot.thelastgame cat files/blackbox.log`. **Google Play** (2026-12-16): preset "Android (Play)" (`preset.3`) builds the AAB with Gradle (SDK platform android-36, target 36 as Play requires); Godot's template unpacks into `android/` (git-ignored). The upload key + its password live in `~/.thelastgame/android/` — never in the repo, never in `export_presets.cfg` (the script passes them through `GODOT_ANDROID_KEYSTORE_RELEASE_*`). **Raise `version/code` in `[preset.3.options]` before every Play upload.**

Builds are written to `../the-last-game-build/` — **outside the project on purpose.** A build folder inside `res://` is scanned by Godot, so the next export packs the previous export's icons into itself.

A Godot web build needs a **secure context**: plain `http://<LAN-IP>` fails with *"Secure Context — Check web server configuration"*. That's the expected failure, not a broken build. The phone accepts the certificate warning once.

**Always serve with `Cache-Control: no-store`.** Browsers cache `index.pck` hard, and a stale `.pck` silently runs an OLD build while every file on disk looks correct.

**Dev URL switches** (all behind `FrameMeter.enabled()`, read in `frame_meter.gd`): `?scale=X` · `?autoplay=1&live=1` · `?grad=1`. **Any of them skips the main menu and opens the run directly.**

### Before any release export — checklist

- [x] The dev tools (DEV button, level select, frame readout, red black-box line, look switch, URL switches) follow the build since 2026-10-24: OFF in any `--export-release` iOS export, ON in `--export-debug` (the cable app) and the web preview (`phase_r` feature). **A TestFlight / App Store build is always exported with `--export-release`.**
- [ ] Confirm the Phase R preset's `exclude_filter` still keeps `docs/` and `addons/` out of the pack.
- [x] The Godot MCP plugin is OFF (2026-09-22) — see below.
- [ ] `tools/` ships deliberately — `?autoplay=1` loads `res://tools/autoplay.gd`. The MP3s do NOT ship (`*.mp3` in `exclude_filter`); the old levels (`level=N`) exist for the headless tools only.
- [x] `talo.cfg` is in BOTH presets' `include_filter` (2026-09-22). Keep it there: `.cfg` is not a resource and the exporter drops it silently, and the build then ships with no leaderboard and no error. The key is safe to ship as scoped — `docs/TALO_SETUP.md`, "The access key".
- [ ] Bump `application/config/version` in `project.godot` — every leaderboard entry carries it as `build`.
- [x] iOS preset: bundle ID `se.karrot.thelastgame`, Team ID `36S75NUDV8` (the paid team kept the Personal Team's ID, confirmed 2026-10-15), Release signing fixed (`code_sign_identity_release`, 2026-10-15).
- [x] A real icon (2026-12-15): `assets/brand/` (Milko's pieces from the Claude desktop app, `docs/DESIGN_HANDOFF.md`) — the iOS icon + launch storyboard, Android's adaptive layers, the boot splash on cream `#F7E2D0`. Godot's robot is gone.
- [ ] iOS: decide `user_data/accessible_from_files_app` (on for the black box's log — but it also lets a player edit `progress.save` in the Files app: settle before prizes).
- [ ] iOS: confirm the encryption declaration. Godot's template writes `ITSAppUsesNonExemptEncryption = false` into Info.plist, so App Store Connect never asked (2026-10-15). The game's only encryption is HTTPS to Talo (Godot's own TLS library), which Apple exempts — Milko to confirm against Apple's export-compliance questions before the App Store release.

### The Godot MCP plugin is disabled on purpose

`project.godot` has `[editor_plugins] enabled=PackedStringArray()`. Turning the plugin OFF is the only thing that makes this stick: `addons/godot_mcp/plugin.gd` re-injects its three `MCP*Bridge` autoloads into `project.godot` and calls `ProjectSettings.save()` every time it starts, so deleting those lines by hand is a change that undoes itself the next time the editor opens.

They were running in the shipped phone build — two of them checking the filesystem for a command file on **every frame**, and one of them injecting synthetic input if it found one.

To get it back for a session: Project → Project Settings → Plugins → enable `godot_mcp`. It re-injects itself, so remember to turn it off again. Nothing in the project needs it — `tools/shot_walk.gd` is deterministic where the MCP screenshot is not, `tools/autoplay.gd` drives the game far more precisely than synthetic taps, and `tools/frame_probe.gd` covers performance.

## Repo map

**`prototype/` — the game.** `beat_clock.gd` (autoload `BeatClock`: song time, beats, seek) · `rules.gd` (constants, per-level knobs, death rules) · `hazard_math.gd` (where is it / is it lethal at time t) · `placement.gd` (deterministic layout from the beatmap) · `fairness.gd` (the mandatory validator) · `lap_gen.gd` (`LAYOUT_VERSION`) · `field.gd` (builds tiles, hazards, notes; floor/pit queries) · `hazard3d.gd` + `hazard_{slammer,sweeper,gate,orbiter,volley}.gd` · `player3d.gd` (movement, jump, hit box) · `creature.gd` (everything you see: pose, walk, dust, death) · `camera_rig.gd` · `monoliths.gd` · `props/props.gd` · `flat_mats.gd` · `motion.gd` · `palette.gd` (`WorldPalette`) · `sfx.gd` (autoload `Sfx`: the sound effects, their volumes, the pickup's scale) · `speed_ramp.gd` (the speed ramp: run bar → speed, the pitch lock's FFT; knobs in `levels/speed_ramp.json`) · `prewarm.gd` · `frame_meter.gd` · `hud.gd` · `menu.gd/.tscn` (the MAIN MENU — the scene the game opens into) · `track_test.gd/.tscn` (the run scene) · `level_select.gd/.tscn` (a dev tool: tap N to start the run at lap N-1).

**`tools/`** — dev-only. Note they are still *packed* into the web build: `?autoplay=1` loads `res://tools/autoplay.gd` at runtime, so filtering them out would break that switch. They cost a few KB. `autoplay.gd` (headless bots) · `talo_check.gd` (the live leaderboard acceptance: register → post → read → delete) · `stats_check.gd` (the play stats' live check: one dev-flagged note) · `returns.py` (do testers come back? reads the play stats from Talo's Admin API with the admin key in `~/.thelastgame/talo_admin_key`, never in the repo) · `plan_stats.gd` (layout + `HASH`) · `lap_stats.gd` (regenerates `verdicts.json`) · `shot.gd` (a run; `pause=1` is the pause-sync proof) / `shot_walk.gd` / `shot_creature.gd` / `shot_scene.gd` (a PNG of any scene file — the screens) · `frame_probe.gd` · `package_web.sh` · `serve.py` · `make_endless_audio.py` · `make_sfx.py` (synthesises every sound effect into `assets/audio/sfx/`; re-run it to change a sound) · `speed_table.gd` (prints the speed ramp's curve from its json) · `pitch_check.gd` (the pitch lock's delay per FFT size + listening clips, to `../the-last-game-build/pitch_check/`) · `decimate_models.py`.

**`levels/`** — `curriculum.json` (knobs per level) · `verdicts.json` (shipped fairness verdicts) · `speed_ramp.json` (the speed ramp's five knobs — its own file because `curriculum.json` is part of the verdicts' fingerprint).

**`assets/`** — `audio/fuffens_endless.wav` + `fuffens_beatmap.json` (the live pair) · `audio/sfx/*.wav` (one per sound effect, made by `tools/make_sfx.py`, never edited by hand) · `models/` (source GLBs) · `models/lod/` (the decimated copies the game actually loads).

**From the 2D game, still live:** `ui/` (the touch controls, the account panel, the leaderboard screen) and `autoload/{profile,consent,talo,palette,progress}.gd`. The maze itself is gone (tag `archive/2d-game`).

## Deep-dives, read on demand

`docs/PHASE_LOG.md` (the phase-by-phase history) · `docs/briefs/done/` (the finished briefs) · `docs/2D_GLOW.md` · `docs/2D_HAZARD_COLLISION.md` · `docs/2D_ROCK_TEXTURES.md` · `docs/TALO_GOTCHAS.md` · `docs/TALO_SETUP.md` — the three 2D docs concern the deleted maze; the Talo ones are live (the leaderboard).
