# Phase R prototype — "an album you survive"

## Where we are (2026-12-14) — start here

### START HERE (2026-12-16): GOOGLE PLAY SET UP ON THE MAC — MILKO DOES THE PLAY CONSOLE PART

Milko's personal Play Console account is verified. Built (`ac28a99` + the guide commit):
- **Preset "Android (Play)"** (`preset.3`): Gradle, AAB, release, target API 36 (Play's requirement since 31 Aug 2026). SDK platform `android-36` installed. Godot's template unpacks into `android/` (git-ignored).
- **The upload key:** `~/.thelastgame/android/upload.keystore` + `upload_keystore_password.txt` (alias `upload`, SHA-256 `FD:43:3D:…:E4:B2`). Never in the repo; `tools/package_android.sh` hands it to Godot through its environment. **Milko: back both files up.**
- **`tools/package_android.sh`** → `../the-last-game-build/android/TheLastGame.aab` (39 MB, verified signed; now 0.11.1 / versionCode 2). Dev tools are off in it (release build). **Not yet run on a phone** — the first real install is Milko's own, from the closed test.
- The debug cable APK rebuilt (phone not plugged in on 2026-12-16).
- Store icon 512 + a stand-in feature graphic (the launch screen on cream) in `../the-last-game-build/store/`.
- **`docs/GOOGLE_PLAY_SETUP.md`**: Milko's click-by-click (create app, App content forms incl. data safety answers, store listing, closed test track, testers, every later upload).
- **Done the same day:** Milko confirmed the package name `se.karrot.thelastgame`; the upload key is backed up (a locked folder + iCloud). The privacy policy + deletion page are live at `https://milko-ux.github.io/the-last-game-privacy/` (+ `delete.html`, contact milko@badingo.se — swap when the game gets its own address; the source lives only in that repo). Five store screenshots, cropped to 2520×1260, in `../the-last-game-build/store/play_screenshots/` (taken on a RELEASE APK).
- **Fixed:** the run's bottom dev line (lap · bar · s · notes · sync) showed in release builds — iPhone testers saw it too (`63cbaee`; reaches iOS with the next TestFlight build).
- **The Nothing Phone now carries a RELEASE APK** signed with the upload key (`TheLastGame-release.apk`, preset "Android" + `--export-release` with the key's env vars). To go back to the cable app: `adb uninstall se.karrot.thelastgame` first (different key; the phone's local best is lost). The Play install needs the same uninstall.
- **Play Console filled in by Claude in Chrome (2026-12-16):** app created (app id 4972372976595336115); every App content form saved (privacy URL, access, no ads, audience 13+, no ad ID, data safety, content rating PEGI 3 / ESRB Everyone, trader status: **not a trader for this app** — the account itself is declared a trader; Milko flips the app once Skatteverket is sorted); store listing (texts, icon, feature graphic, 5 screenshots, all assets labelled "made with AI help" — the models are image-to-3D); store settings (Game → Arcade, milko@badingo.se, the policy site). Nothing sent for review yet.
- **Privacy link in the game** (Play requires it): Settings → PRIVACY POLICY opens the policy (`3342aa0`). **0.11.1, versionCode 2** (`3baed81`): `TheLastGame.aab` rebuilt + `TheLastGame-release.apk` (phone was not plugged in — install it with `adb install -r`).
- **NEXT:** Milko sends 12+ tester Gmail addresses → closed test track: countries, testers, upload the 0.11.1 AAB (39 MB — Milko drags it in himself), then "Send for review" (ask Milko first). iOS gets 0.11.1 (dev line + privacy link) with the next TestFlight build.


### START HERE (2026-12-15): 0.11.0 ON TESTFLIGHT, THE BRAND DONE — NEXT: WATCH THE TESTERS, THEN THE SEASON FRAMED

**0.11.0 is uploaded** (2026-12-14 23:54, export-release, version 0.11.0 / build 0.11.0, `se.karrot.thelastgame`): the speed ramp, the play stats question, 3 lives from the first second, the interface in direction C. **Milko: add 0.11.0 (NOT 0.10.0) to the Friends group** once Apple has processed it.
- **Milko's verdict on the Nothing Phone:** "Everything looks good now. Great update, feels clean and serious." His one note fixed (`5b0324f`): the scarf tag moved from over the creature's head to the right, on PLAY. Black box: menu flat 16.7 ms, mem 81 MB.
- Both briefs closed: `STEP_6_BRIEF_UI_C.md` (sections 0–5) and `STEP_6_BRIEF_RETURNS.md` (sections 0–4).
- **Parked:** a hat at 3 km (Milko asked 2026-12-14) waits for ROADMAP step 7 — the roadmap's hat is the golden top hat for the top 3; 3 km is ~5× the board's best (609 m).
- Pushed by Milko (`255852e..2171537`).

**WHAT'S LEFT OF STEP 6** (`docs/ROADMAP.md`; done when testers keep coming back and there are no known crashes), in order:
1. **The logotype and the app icon — BUILT 2026-12-15** (`3231042`, `43e8064`). Milko designed them in the Claude desktop app from `docs/DESIGN_HANDOFF.md` (every brand and store piece with its size) and the creature renders from `tools/blender/icon.py` (our own model, Blender headless → `../the-last-game-build/design/`). In `assets/brand/`, wired for iOS (icon + launch storyboard), Android (adaptive layers) and the boot splash (cream `#F7E2D0`, Godot's logo gone). The creature's dark speck on the crown painted out of the model's texture (in the game too). **Milko on the Nothing Phone 2026-12-15: the icon "looks good". DONE.** The three creature renders in `../the-last-game-build/design/` are re-rendered from the fixed model (the full shot's shadow re-tinted lilac by hand after each render — `icon.py` leaves it black). It reaches iPhone testers with the next TestFlight build (0.11.1) — Code proposes riding along with the season (item 3) rather than an icon-only build. Store screenshots / feature graphic (handoff items 6–9) wait for item 4.
2. **Watch the testers:** `python3 tools/returns.py` from 2026-12-15 (next day / within a week); fix what they hit.
3. **The season, framed:** a start and an end date, a countdown on the season card, the board reset each season (today the season is only the seed 20260901).
4. **Store pages:** screenshots, a short video, the privacy policy (must describe the play stats), App Privacy / Data safety.
5. **Colour-blindness check** of a normal frame (magenta vs cyan never the only cue).
6. **Google Play closed testing** once the developer account is approved: AAB/Gradle, a release keystore, **ask Milko before the first upload — the package name locks**; the Android share sheet; Android audio latency (~95 ms) if it is ever felt.
7. Milko: the Instagram + TikTok accounts.
- **Parked to step 7:** the 3 km hat.

### (2026-12-14) THE INTERFACE IN DIRECTION C BUILT — MILKO JUDGES IT ON THE NOTHING PHONE; THEN THE iPHONE 0.11.0

**What happened 2026-12-14 (all local commits, nothing pushed since `255852e`):**
- **0.10.0 uploaded to TestFlight (`c96f4af`) — stale:** the play stats question came right after it. Don't add 0.10.0 to the Friends group; **0.11.0 replaces it** (memory rule: plan the whole sequence before any upload).
- **Measuring returns built and proven** (`STEP_6_BRIEF_RETURNS.md`, sections 0–3, `0c36ebb`..`9aedb97`): the opt-in play stats question (`autoload/consent.gd`, YES / NO THANKS, changeable in Settings), one anonymous `app_open` note per app start (`autoload/talo.gd` PLAY STATS: build, platform, days since first launch, runs, best; a random device ID, deleted on NO), `tools/stats_check.gd` (the live check, PASS), `tools/returns.py` (cohorts: next day / within a week; the admin key lives at `~/.thelastgame/talo_admin_key`, never in the repo). The game's Talo key now has `write:events` (Milko, 2026-12-14). Milko's own note from the cable app arrived (dev-flagged). **Section 4 of that brief (this proof + the CLAUDE.md repo map lines) is still to write.**
- **3 lives for every player from the first second** (`9d383a7`, Milko: the free lap 0's die loop "just doesn't make sense").
- **THE INTERFACE IN DIRECTION C** (`STEP_6_BRIEF_UI_C.md`, sections 0–4, `1f0805a`..`fd0afab`). Milko: the old menu "looks really AI-slop", buttons "like old JavaScript from a 2000 website". He picked direction C ("Instrument") in the menu lab (https://claude.ai/artifact/7Ekf9U6XEejzBGTAqDF7LG) and **register button v2** (v1, the all-gold one, kept in the lab as an example):
  - Type: Geist + Geist Mono (`assets/fonts/`, SIL OFL), the game's default font. Kit (`prototype/hud.gd`): flat smoked glass with a hairline edge, paper-white main action, gold only for the prize, sage for "on"; `switch`, `comet`, `sweep`, `burst`, `rise`, `register_button`, `register_info`.
  - Menu: title top-left in ink, profile top-right, season panel bottom-left with a gold meter, PLAY bottom-right (paper, light sweep, LAP / ×1.08), the scarf tag; everything on a stagger.
  - Settings slides in from the right (switch rows, the name, the register button / Account); the stats question as a glass card.
  - End screen: numbers left, actions right (RETRY paper, SHARE + MENU glass), **the register button over RETRY for a guest whose run would make page 0** (rank from `Talo.next_place_above`'s scores). Pause and the count-in in C.
  - Headless: runs, menu, settings, stats question, end screen with the register button forced, pause, leaderboard, account panel — 0 script errors.
- **Installed on the Nothing Phone 2026-12-14** (debug cable build of `fd0afab`). No phone screenshot yet: the phone was asleep.

**NEXT:**
1. **Milko on the Nothing Phone:** the menu, Settings (the register button's rolling number and orbiting spark), the stats question (Settings → Play stats), a run to the end screen, pause, the leaderboard, the account panel. Code takes screenshots only while the game is in front.
2. Fix what he flags; the leaderboard screen and account panel only took the new kit — expect layout touch-ups. Check the `mem` readout: the new fonts add glyph caches per weight × size.
3. Brief section 5 (proof) + returns brief section 4; commit `project.godot`'s **0.11.0** bump (uncommitted) and `tools/stats_check.gd.uid`.
4. **Then the iPhone 0.11.0:** `--export-release "iOS"` → archive → upload; Milko adds **0.11.0** (not 0.10.0) to the Friends group. One build carrying the ramp, the stats question, 3 lives and the new interface.
5. Later: Google Play (account pending approval: AAB/Gradle, release keystore, ask before the first upload — the package name locks), Android share sheet, Android audio latency (~95 ms, see below), store basics (icon, privacy policy incl. play stats).

### START HERE (2026-12-13, later): THE PHONE TEST MOVES TO ANDROID (Nothing Phone 3) — CABLE APP INSTALLED

**Milko's iPhone is broken.** The speed ramp's phone test (the block below, its NEXT list) now runs on his **Nothing Phone 3** (model A024, Android 15, Snapdragon, Adreno 825 GPU, 2800×1260, 120 Hz). Pitch lock on, FFT 1024 (unchanged).

**Set up 2026-12-13 (all on this Mac, nothing in the repo but the preset):**
- `export_presets.cfg` gains **preset "Android"** (`preset.2`): the prebuilt template (no Gradle), arm64 only, package `se.karrot.thelastgame` (same as iOS — free for sideloading; **ask Milko before the first Google Play upload, it locks the package name forever**), permissions INTERNET (Talo) + VIBRATE (haptics), immersive, the iOS preset's include/exclude filters (talo.cfg in, models' sources / docs / addons / MP3s out).
- JDK 17: `brew install openjdk@17` → `/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home`, set as Godot's `export/android/java_sdk_path` (editor settings).
- Android SDK at `~/Library/Android/sdk` (Godot's `android_sdk_path`): `brew install --cask android-commandlinetools`, then `sdkmanager --sdk_root=$HOME/Library/Android/sdk "platform-tools" "build-tools;36.1.0"` (36.1.0 = what Godot 4.7.1's template asks for). Licences accepted by Milko 2026-12-13.
- Debug keystore: `~/Library/Application Support/Godot/keystores/debug.keystore` (alias `androiddebugkey`, password `android` — Godot's defaults), made with the JDK's `keytool`.

**Build + install (the cable app):**
```
godot --headless --path . --export-debug "Android" ../the-last-game-build/android/TheLastGame.apk
~/Library/Android/sdk/platform-tools/adb install -r ../the-last-game-build/android/TheLastGame.apk
```
41 MB, signed, debuggable; `levels/speed_ramp.json` packed byte for byte. **Installed on the phone 2026-12-13** (USB debugging authorised for this Mac).

**First boot on the phone (logcat, 2026-12-13):** Compatibility renderer on OpenGL ES 3.2; first launch → straight into a run; lap 0 loaded from the shipped verdicts (validate 0.0 s); prewarm 4.1 s (cold shader cache, frames up to 518 ms during it — first launch only?); then a **flat 16.7 ms**. Three `share.gdextension` errors at start: the share sheet is iOS-only code, **SHARE does nothing on Android** (the game says "share sheet off" and carries on). An Android share sheet is a job of its own.

**The black box on Android:** no Files app step — `adb exec-out run-as se.karrot.thelastgame cat files/blackbox.log` (works because the cable app is debuggable). Live log: `adb logcat godot:V '*:S'`.

**MILKO'S PHONE VERDICT (2026-12-13, Nothing Phone 3): the speed ramp PASSES.** "It feels faster, everything feels fine, actually a bit better than on the iPhone. The music sounds good, it speeds up a bit but that's fine." Died past 400 m; no stutter after a restart.

**The black box agrees** (`adb exec-out run-as se.karrot.thelastgame cat files/blackbox.log`, 571 lines, 2 sessions):
- Furthest bar 69 ≈ 550 m at **×1.16** (twice; both orbiter deaths). 29 deaths, all rewinding to the bar-40 checkpoint at its own **×1.12**, then stepping up on the downbeats (×1.13 at bar 41, ×1.14 at 49, …) — the ramp works exactly as designed.
- Frames in the run: **average 16.9 ms, 3 of 224 two-second lines over 17.5** (the run's first second only). The pitch lock does not show in the frame time.
- Sync: the audio drift sits at +9…+62 ms around the follower's own base (+21…+51) through every speed step and seek — no step or rewind moves it. The −1…−62 s "drift" values are the death freeze's preroll (expected).
- Second launch: prewarm **1.1 s** (first launch 4.1 s): the shader cache works, as Milko felt.
- A death loop at the bar-40 checkpoint: **12 deaths in ~16 s** at bar 40 (back edge), each ~1 s after the rewind, before he got through. Not a ramp bug (the checkpoint's place and time are the same as before; only the real time to react is 11 % shorter at ×1.12) — ask Milko if it felt unfair.
- After a resume from the background (804 s) the song sat ~180 ms behind the clock for a second until the follower re-based. Watch for it; not fixed.

**One Android gap, not felt yet:** Godot reports **no output latency on Android** (`lat 0.000` on every line; the iPhone reports its own), but Android's audio report (`adb shell dumpsys media.audio_flinger`) gave the game's track **~95 ms** latency. The game mixes at 44.1 kHz into the phone's 48 kHz, so Android resamples it and keeps it off the low-latency path. The picture may run up to ~95 ms ahead of the sound on this phone — Milko felt it as fine. If hazards ever feel ahead of the beat on Android (or with Bluetooth headphones, often 150–250 ms): first try `audio/driver/mix_rate=48000`, then an "audio offset" setting.

**Milko's answers (2026-12-14):** the music "just goes faster" (the pitch lock holds the key, confirmed by ear) · the bar-40 death loop was on purpose · **the ramp's numbers stay as they are** · "there should only be one speed": yes — every run since this build plays the same ramp.
- **Proposed by Code, waiting for Milko:** NO ×1.0 first lap for new players. One speed for everyone keeps the board fair (a ×1.0 start would put two speeds at the same distance); lap 0 "new" already has the easier layout; the testers' complaint was "too slow". Revisit only if new testers die before ~100 m.
- **Old bests:** the scores already on season 20260901's board (and in the testers' saves) were set before the ramp, at ×1.0 all the way — easier than a run today. No action now: the soft launch's first real season resets the board (ROADMAP step 6, "the season, framed from the soft launch").

### (2026-12-13) STEP 6 — THE SPEED RAMP BUILT (brief sections 0–4), PHONE TEST NEXT

**The plan is `docs/ROADMAP.md`. Read it first; finish a step's "done when" before the next step.**

| Step | | Status |
|---|---|---|
| 1 | Stable and fast | DONE 2026-09-29 |
| 2 | Native iPhone build (TestFlight) | DONE 2026-10-15 |
| 3 | Look, round 3 (canyon, time of day, hero, scarf) | DONE 2026-10-22 |
| 4 | Feel and UI (sounds, hearts, menu, UI kit, motion, season card) | DONE 2026-10-23 |
| 5 | The share screen — built, phone-tested; the friend test was to close it (not ticked in the roadmap yet: did a friend share unasked?) | 2026-10-23/24 |
| **6** | **Soft launch — started: TestFlight friends said "too slow" → the speed ramp (built, phone test next)** | 2026-12-12 → |
| 7 | The full code review (agents), launch, then money | — |

**Why:** two TestFlight friends independently said "it's too slow". The endless run played the song at 117.45 bpm for ever, slower than old level 2 (the old 1.0 / 1.05 / 1.10 tempo ramp was lost when levels became laps), and difficulty only climbed per 2.5-minute lap. Brief: `STEP_6_BRIEF_SPEED_RAMP.md` (repo root).

**What it does:** the whole run plays like a fast-forward by a rate r — the song clock, the music (`pitch_scale`), and `Engine.time_scale` (the player, jumps, creature, camera) together, so everything stays on the beat and the course is the same one, only sooner. r = ×1.08 at 0 m, +0.01 every 8 bars (64 m), cap ×1.30 at 1 408 m (`godot --headless --path . -s tools/speed_table.gd` prints the curve). The song keeps its key (the pitch lock). A rewind lands at the checkpoint's speed: r is a function of the run bar, the same for every player (fair for the board).

**Commits (pushed by Milko 2026-12-13):** `64b5dfa` s0 the brief · `c679d61` s1 the ramp as a pure function · `e7b6490` s2 the clock warp, music, game speed · `1af97dc` s3 the pitch lock · s4 the proof + these notes.

**Where things are:**
- `levels/speed_ramp.json` — Milko's five knobs (start / step / every_bars / cap / pitch_lock). **Its own file, not `curriculum.json`** (Milko 2026-12-13): the curriculum is hashed into the verdicts' fingerprint, so tuning it there would make the phone re-check every lap (the 6.5 s load). Tuning this file needs NO `lap_stats.gd` re-run.
- `prototype/speed_ramp.gd` — `run_speed(run_bar)`, `pitch_lock()`, the lock's FFT (`LOCK_FFT` 1024). `SpeedRamp.enabled`: on for the menu's PLAY; **off (×1.0) in the dev level select and every headless tool unless `ramp=1`**.
- `prototype/beat_clock.gd` — `rate`, `ramp`, `_set_rate` (rebases the clock on a step's downbeat; tells the drift follower the step is not drift), `rate_for(t)` (start / seek / preroll take the bar they land on), the pitch lock (`_setup_pitch_lock`, off in `stop()`), `_lock_latency` (added to the output delay and the heard position).
- `prototype/track_test.gd` — `Engine.time_scale = BeatClock.rate` only in `State.RUN`; 1.0 in the run-up wait, the death freeze, pause, count-in, end screen, and on leaving the scene.
- Real time, not run time: the frame governor (a ×1.30 delta would have read every frame as 21.7 ms and blurred the 3D to its minimum), `hud.gd`, `ui/ui.gd`. Sound effects rise with the speed only with `pitch_lock` false.
- The speed is on every black box clock line, a `speed x1.14 at bar N` line per step, `DEATH`/`REWIND`, and the dev readout (`x1.14` after the 3D scale).

**The proof (section 4, headless, 2026-12-13):**

| Check | Result |
|---|---|
| Layout HASHes laps 0–9, both lap-0 variants | **all 11 unchanged** (lap 0 new `0302f736…`, grad `cfe69d3e…`, laps 1–9 as before) — `verdicts.json` still valid, no `LAYOUT_VERSION` bump |
| Validator bot, `fps=60`, ramp on, lap 0 → lap 2 (new and grad) | **0 deaths both**, reached 1 172 m at ×1.26 in 264 s real time; seam into lap 1: step 1.00 frames' worth, 0 negative |
| Human bot, 8 seeds, 3 lives, ramp off / on | median distance **637 / 636.5 m** (real time to get there 187 / 166 s) |
| Human bot, 8 seeds, no lives, lap 0, ramp off / on | median deaths **3 / 1** |
| Rewind: die at ×1.14 (bar 53) | lands at the checkpoint (bar 39) at **×1.12**, steps back up on the downbeats; clock vs song −30 / −35 ms at +0.5 s |
| Pitch lock (`tools/pitch_check.gd`) | FFT 512 = a semitone off (out); 1024 and 2048 keep the key exactly; delay = one whole window (1024 → 21 ms at 48 kHz); ~6 % of one Mac core on the audio thread |
| Pack | `levels/speed_ramp.json` ships byte for byte (checked in an iOS `--export-pack`) |

**Read the bot numbers honestly:**
- **The human bot cannot say whether it is harder.** It dies at its own known blind spots (the bar-63 orbiter on all 16 lap runs, then bars 70 / 77) — gaps in its planning, not slow reactions, and they do not move with the speed. Its 0.2 s reaction is now REAL seconds (×rate in song time); before, it would have sped up with the song. **The phone is the judge of "harder".**
- **Clock vs song cannot be judged headless.** The Dummy audio driver is not clocked: its song falls ~4 % behind real time even at ×1.0, ~10 % with the pitch lock (measured, 40 s each). That is the −13.6 s "audio drift" in the validator's seam line and the −230 ms 2 s after a rewind. The phone's black box (`0.5s after seek` / `2.0s after seek` lines, now with `x1.14`) is the real ±30 ms check.
- **Not measured: the phone cost of the pitch lock.** It runs on the audio thread, not the frame's; the readout must stay a flat 16.7.

**NEXT (Milko, phone — needs a cable build, brief section 5):**
1. Play from PLAY. Does 0 m feel faster? Does it feel harder by 400–800 m? Any moment the hazards feel off the beat (the 21 ms lock delay is compensated — say if it feels early or late)?
2. Listen: does the song sound clean with the lock (FFT 1024)? A/B on the Mac first: `../the-last-game-build/pitch_check/` has `clip_x1.00.wav`, `clip_x1.20_nolock.wav` and `clip_x1.20_lock_fft512/1024/2048.wav` (12 s each). If 1024 sounds rough and 2048 clean → Code changes `SpeedRamp.LOCK_FFT` (two lines). If the rising pitch sounds better → `"pitch_lock": false`.
3. Die past 400 m: the readout shows the speed drop to the checkpoint's and climb again; the frame readout stays 16.7.
4. Tune in `levels/speed_ramp.json`, one number at a time (start / step / every_bars / cap — the brief's "How Milko tunes it"). Open from the brief: a new player's first lap also starts at ×1.08 (give them 1.0 if friends die too early); old bests were set on the slower run (season 1 rules).
- **Still open from 2026-10-24** (the list below): retune the sound effects to A-flat minor, the share dSYM, a real app icon, the TestFlight link in `ShareCard.LINK`.

**Step 6 reminder for Code:** said to Milko 2026-12-12: "Ssshh im playing a game".

### (2026-10-24) STEP 5 BUILT AND PASSED ON THE PHONE — FRIENDS TEST IT TODAY, THEN CLOSE STEP 5

**Today (Milko):** a couple of friends play and give feedback → if one shares without being asked, **step 5 is done** (tick it in `docs/ROADMAP.md`). Their feedback = the first fixes.

**Waiting on Apple:** build **0.9.0** (release: no dev tools) is uploaded as "App Store Connect" and **submitted for external TestFlight review** (group **Friends**, Test Information filled in). When Apple approves: Milko turns on **Public Link** in the Friends group and sends it → Code puts it in `ShareCard.LINK` (`prototype/share_card.gd`, one line) in the next build. Don't post the link until the code review (step 7) — Milko's call.

**Code's first jobs today, all for the next build (0.9.1):**
1. **The song is in A♭ minor** (Milko 2026-10-24) — the sound effects are tuned to B♭ C D E A (a guess): retune in `tools/make_sfx.py` (`ROOT_HZ` / the scale) to A♭ minor (A♭ B♭ C♭ D♭ E♭ F♭ G♭), re-run it, Milko listens on the phone.
2. **The share code's dSYM** — the upload warned "Upload Symbols Failed … libshare.ios.framework" (harmless: only crash reports inside the share code would be unreadable). Build the dylib with debug info and a dSYM (`tools/build_share.sh`) so the archive carries it.
3. **A real app icon** — `icon.svg` is still Godot's default robot (testers see it on their home screen). Milko decides the design.
4. The TestFlight link into `ShareCard.LINK` once it exists.
5. Check the memory fix on the end screen (`a2481d4`): the black box's `tex` there should be well under 227 MB (0.9.0 has no readout; the log still has it).
- **The cable folder `../the-last-game-build/ios/` holds the RELEASE build (0.9.0) now** — a cable test build with the readout needs `--export-debug` again. Next upload: raise `application/config/version` (0.9.0 is used), `--export-release`, Archive → Distribute → **App Store Connect**.

**Settled 2026-10-24:** the roast lines — Milko keeps all of them, random within the right situation (`prototype/roast.gd`). **Godot runs only with `--headless`** (hook `.claude/hooks/block-godot-window.sh`; renderer jobs batched, `ALLOW_WINDOW=1`, announced to Milko first). The dev tools follow the build (`Progress.UNLOCK_ALL`: off in `--export-release`).

**Step 6 reminder for Code:** when step 6 starts, say to Milko: **"Ssshh im playing a game"** (his campaign; he knows the rest) — said 2026-12-12. Step 6 also has: an Instagram and a TikTok account for the game.

**Open (not blocking):** delete the two unused grey building models (`assets/models/building_tall*`, `building_stacked*`)?

**State of the repo:** **everything pushed by Milko up to `856c77b`** (2026-10-24, 00:5x): the share freeze fix, the heat state, the window guard, the SHARE memory fix, release build 0.9.0. The cable folder holds the release build 0.9.0 (uploaded to TestFlight 00:27).

**2026-10-24, TestFlight for outside testers (Milko: "I want a TestFlight link, feels professional"):** 0.8.0 was "TestFlight Internal Only" and can never take a public link, so a new upload is needed as **"App Store Connect"**. Code made **release build 0.9.0** (`--export-release`; the dev tools now follow the build: off in release, on in the cable app — `Progress.UNLOCK_ALL`), Xcode Release build: SUCCEEDED. **`../the-last-game-build/ios/` holds that RELEASE build now: the next cable test build must be `--export-debug` again.** Milko's steps (Archive → Distribute → App Store Connect; TestFlight → Test Information, an External group "Friends", Submit for Review, Public Link) are in this session's chat; the link goes into `ShareCard.LINK`. If App Store Connect asks for a privacy policy URL, there is none yet (step 6 item). The app icon is still Godot's default robot. Roast lines: Milko keeps all of them, random within the right situation. The full code review is planned for before the store release (ROADMAP step 7).

**Where things are (step 4's work):**
- `prototype/hud.gd` — the UI kit: `capsule_button` (NORMAL / PRESSED / DISABLED), `button()` with styles (**go = the main action, `WorldPalette.ACTION` dark sage — one per screen**; chosen; glass; goal amber = the prize colour; danger; scarf = cyan), `card()`, the lettering (`bold` / `tracked` / `title`), the motion (`intro_k`, `zoom`, `push`), the clay hearts, the end screen.
- `prototype/press.gd` — buttons act on the finger's LIFT, squash and spring, haptic tick, click.
- `prototype/menu.gd` — PLAY alone and biggest; the season card top left (rank / gap, or #1 to beat, red dot when passed — `Progress.lb_seen_rank`); the profile button top right; the first launch goes straight into a run (`Progress.played`).
- `prototype/sfx.gd` + `tools/make_sfx.py` — the synthesised sounds; EFFECTS / MUSIC are two buses (`Progress`).

**How we work (learned this week):**
- **Milko quits Xcode (⌘Q) BEFORE Code exports a new cable build** — the export replaces the project folder; with Xcode open it asks to "re-save" (answer Close, never Re-save).
- After Xcode stops the app on screen, the next launch shows **one small red line** ("last session did not close… Xcode stopped it") — expected; the detail is in `blackbox.log` (`xcrun devicectl device copy from --device … --domain-type appDataContainer --domain-identifier se.karrot.thelastgame --source Documents/blackbox.log`).
- **Since 2026-10-24 Godot runs only with `--headless`** (a renderer job only batched, `ALLOW_WINDOW=1`, announced first). Before that: Code's windowed screenshots drew nothing while the Mac's screen was asleep/locked (Milko away) — then only headless checks; the phone is the visual check.
- Milko pushes himself: `! git push origin phase-r-prototype` — the `!` must be the very first character.


### (2026-10-23, evening to 2026-10-24 night) STEP 5 BUILT: ROAST LINES, TO BEAT, SHARE (NATIVE SHARE SHEET); THE SHARE FREEZE FOUND AND FIXED; 0.9.0 TO TESTFLIGHT

**Step 5, the share screen** — the run-over screen people want to post; it is how the game spreads for free (ROADMAP §5):
- distance, best, a roast line, a screenshot moment;
- a share button that opens the phone's own share sheet (image + link);
- from the research pass: **RETRY stays the biggest element**, the share button beside it; **"38 m to beat #12" / "62 m to your best"** on the screen; **no ads here, ever**.
- **the best line, labelled** (Milko 2026-10-23, "keep it and label it"): the amber line across the track at your best distance (`track_test.gd` `_best_line`) looked like a glitch — add a small "BEST 92 m" flag at the runway's side, and the NEW BEST fanfare when it is crossed (today: only the rims flash amber, `motion.on_best_crossed`). The cyan line behind the player is the back edge (it kills) — unchanged.
- **Done when:** a friend who has never seen the game shares their result without being asked.
- **Built (part 1, `62fd305`, cable app 14:51):** the best line's amber "BEST 92 m" flag at the runway's rim (only while the line is on screen), the NEW BEST fanfare the moment it is crossed, and the end screen's "62 m TO YOUR BEST" / EQUALLED YOUR BEST when a run falls short.
- **Also (Milko 2026-10-23, `37ac97b`):** the clay hearts bigger in a dark glass tray, the shield a round badge with a crest and a thick ring (amber charging, cyan + pulse armed) — "they need to pop out a bit more". Cable app exported after it.
- **Built (part 2, 2026-10-23 evening, cable app 22:24)** — one commit each:
  - `bdd3690` **the roast lines** (`prototype/roast.gd`): one line under the distance, by situation (new best, equalled, close, warm-up, then a coin toss between the killer — slammer, sweeper, gate, orbiter, volley, plate, fall, back edge — and the time of day the run ended in). **Drafted by Code; Milko edits the wording** — it is all in that one file.
  - `bfb152e` **"38 m TO BEAT #12"** (`Talo.next_place_above`): the nearest board entry above the run that is not yours, after the rank ("#12 GLOBAL · 38 m TO BEAT #11"); for guests too. Today the board has one entry (VoidHusk, 609 m).
  - `bab71d6` **the share sheet's native code** (`native/share/share.mm`, a GDExtension: native iPhone code Godot loads at start; singleton `NativeShare`). Built by `tools/build_share.sh` with godot-cpp (`godot-4.5-stable`, kept at `../godot-cpp`, outside the project); both `.dylib` files are committed — re-run the script only after changing `share.mm`. A do-nothing Mac build keeps the Mac's tools free of "no GDExtension library" errors; the web has none (its export warns, harmless). The iOS export wraps it into `libshare.ios.framework` and embeds it; an `xcodebuild` of an export: BUILD SUCCEEDED.
  - `2a60757` **SHARE + the screenshot moment + the share image**: at game over the UI layer is hidden for ONE frame and that frame is kept (the world, clean); SHARE (round glass button beside RETRY, smaller) makes a 1080×1350 card (`prototype/share_card.gd`: the moment cropped on the creature, THE LAST GAME, NEW BEST / best, the distance, the roast, the rank, CAN YOU BEAT IT?) and opens the phone's share sheet with it and "I ran 312 m in The Last Game. Can you beat it?". The black box logs each share (sent / cancelled, and where to). `tools/shot.gd end=1 share=1` makes the image on the Mac.
- **Milko's first phone test (23:01): "the game freaked out"** — the black box (`Documents/blackbox.log`): the share sheet DID open and a message was sent, but (1) **SHARE froze the game ~5 s** and the song's clock fell 4 s + 3 s behind (the "weird sounds"), 34–195 ms frames with the sheet up, the phone hot; (2) **the whole session was slow from launch**: engine 26 s to reach the game's code (1.4–2.3 s in every other session), menu loaded in 5.0 s (0.2 s in 40 of 57 sessions), 19–33 ms frames on the menu and in the run BEFORE any SHARE (16.7 flat in all three sessions earlier that day).
  - (1) fixed (`6348251`): no screen readback at death (`ShareCard.freeze` keeps the frame on the GPU; the readback was 138–156 ms on the Mac), no outlined 168 px lettering on the card (190–220 ms → 49–69 ms cold), the JPEG on a worker thread, **nothing drawn while the sheet is up** (`render_loop_enabled` off until it closes), and the "frame drawn" waits got a 500 ms ceiling (`ShareCard.drawn`). The phone's renderer could not be checked on the Mac (its compat window stops drawing).
  - (2) NOT explained: the native share code is the only thing in that build that loads at start, but nothing in it runs per frame; a hot / busy phone (Xcode installing, charging, Low Power Mode) fits too. So the black box now writes **the phone's heat state and Low Power Mode on every line** (`c5fc159`, `NativeShare.device_state()`: "thermal nominal|fair|serious|critical, LOW POWER"). **Next phone test decides:** a cool phone, the app started from the HOME SCREEN (not ⌘R: no debugger), sit on the menu 10 s — if the readout still shows >16.7 with "thermal nominal", the build is to blame → next step is a build without `native/share` to prove it.
- **Milko's second phone test (23:48, the fixed build `6348251`/`c5fc159`, cable app 23:44): "everything works fine".** Startup 1.6 s / 0.4 s, menu 0.2 s, the run a flat **16.7 ms to 475 m**, SHARE opened the sheet ~3 s after the run ended with the frame at 16.8–17.8 and the song's clock steady (+27 ms; it lost 4–7 s before), a message sent. The phone read **"thermal serious" all session and still held 16.7** — so the 23:01 slow session was the phone / Xcode state at that launch, not the build (same build, clean now). The red line on the menu was the expected "Xcode stopped it" note.
  - **Follow-up (small):** texture memory on the end screen is **227 MB** (114 MB before step 5): the frozen death frame costs ~113 MB until RETRY frees it — 10x what the card needs. Fix: freeze only the card's crop (~944 x 1179) instead of the whole screen.
- **Not seen by Code: the share sheet itself** — it only exists on the phone. Everything up to it ran on the Mac (end screen, share image).
- **NEXT (Milko, phone — quit Xcode first if open, then `! open /Users/benim/the-last-game-build/ios/TheLastGame.xcodeproj`, ⌘R):** lose a run → read the roast line and the "TO BEAT" line → tap SHARE → the share sheet opens? → "Save Image" and look at it in Photos, and send one to yourself in Messages. Also: any hitch the moment the run ends (the frame grab)? Then edit the roast lines (tell Code which to change). **Done when** (roadmap): a friend who has never seen the game shares their result without being asked.
- **Open for Milko:** the share text has **no link** yet (`ShareCard.LINK`, one line) — a TestFlight public link (needs external testing, step 6) or a website? Android gets its own share code later (before step 6).

### (2026-10-23, afternoon) THE RESEARCH PASS BUILT — MOTION, THE NEW MENU, THE FIRST LAUNCH; MILKO'S PHONE VERDICT CLOSES STEP 4

Milko on the kit build: "everything looks okey, but im not really feeling its GREAT". He researched top games (Clash Royale, Monument Valley, Supercell, Candy Crush, Subway Surfers, PUBG) with Claude desktop; Code checked it against sources and proposed three steps, all built (`ebfa649`, `57e5a6b`), cable app exported 13:48:
1. **Motion** (`Hud.intro_k` / `zoom` / `push`, `press.gd` `scale()` + a haptic tick): every sheet pops in, buttons squash and spring, PLAY breathes; the end screen counts the distance up and a NEW BEST lands with a spark burst and its own fanfare (`best.wav`); RETRY is the biggest element.
2. **The new menu:** PLAY alone (the only cyan: cyan = a screen's one main action; chosen tabs/switches are the new light "chosen" glass); the **season card** bottom left (amber = the prize colour: "YOU #12 · 38 m TO #11" or "#1 VoidHusk · 609 m TO BEAT", a red dot when someone passed you — `Progress.lb_seen_rank`); one **profile button** (name + gear) top right.
3. **First launch straight into a run** (`Progress.played`; old saves with a best or graduated count as played — Milko's phone will NOT show it; a fresh install will).
- Roadmap updated: step 4's result, step 5's fail-screen items, step 6's colour-blind check and **the season framed with a start/end date from the soft launch** (today the season is only a seed — no end, so no countdown yet), step 7's **prize checklist** (Swedish skill-contest law, the 1 800 kr tax line, Apple 5.3, Google Play, nothing paid may help a prize run, cheat check first, email for winners).
- **Next:** Milko's phone verdict → tick step 4 → step 5 (the share / fail screen). Open: the song's key; delete the unused grey building models?
- **Pushed by Milko up to `a08bc87` (2026-10-23).**
- **Milko on the phone (2026-10-23): "a lot a lot better now!! Really nice update" — but the cyan buttons "feel too much like AI-slop".** Swapped (`b8ce9ca`): the main action (PLAY / RESUME / RETRY) is now `WorldPalette.ACTION`, the scarf's sage drawn dark with a white label; the scarf teaser took the cyan; the UI's small cyan accents follow the green. The world's cyan (runway rims, shield ring) stays: cyan = safe. Also fixed (`bb90866`): capsules repeated a point and Godot dropped button layers ("triangulation failed", 243–6 641 errors per shot; now 0) — the pushed build `a08bc87` has that bug. **Not seen on screen by Code: the Mac's display was asleep (Milko away), so windowed shots drew nothing** — headless runs show no script errors. Cable app exported 14:03; Milko's look on the phone decides, then tick step 4.
- **The red wall (Milko's screenshot 14:04):** the black box's "LAST SESSION ENDED AT" list over the menu. Not a crash — `blackbox.log` (copied off the phone) shows the 13:55 session idling on the menu at 16.7 ms, memory steady, until Xcode installed the next build while the app was on screen (no pause = looks like a crash). Now one small line on the readout (`7a08377`); details stay in the log. Exported 14:06. Also on that screenshot: the name was "StaticWraith" (RANDOM in settings, nothing in code changed it).

### (2026-10-23, midday) STEP 4 BUILT TO THE END — EVERY SCREEN IN THE MENU'S LOOK, PRESSED / DISABLED STATES; MILKO JUDGES ON THE PHONE

Milko: "Yes lets finish step 4." Built (`7ea151c`, `a3e01a8`, `5759e46`), cable app exported 2026-10-23 12:58:
- **One UI kit in `prototype/hud.gd`:** `capsule_button` in three states (NORMAL / PRESSED: sinks onto its lip / DISABLED: grey), `button()` with styles (go cyan, glass, goal amber, danger magenta, scarf), `card()` (the rounded glass sheet), the menu's lettering (`bold()`, `tracked()`, `title()`). The old square `glass_pill` is gone.
- **`prototype/press.gd`:** buttons act when the finger LIFTS on them (slide off = cancel), PRESSED while held, the click on the way down. The in-run pause button still acts on the touch.
- **Restyled:** settings, the leaderboard (badges, YOU row, round PREV/NEXT that go DISABLED), the account panel (all four pages), the pause panel, the end screen, the in-run word, the round pause button. The trophy and ACCOUNT go DISABLED without a Talo key.
- **Fixed on the way:** the menu drew its title and PLAY over the account panel.
- `tools/shot_scene.gd`: a tap is press + release; `hold=1` shoots a PRESSED button.
- **Next:** Milko's phone verdict on every screen. If it holds, tick step 4 in `docs/ROADMAP.md` ("every screen looks designed, every action has a sound") and start **step 5, the share screen**. Open from before: the song's real key (the sounds assume Bb), and whether to delete the unused grey building models.

### (2026-10-22, evening) STEP 4 — CLAY HEARTS + THE MOCKUP MENU BUILT, MILKO TESTS BOTH ON THE PHONE

Milko asked for the two together, one phone test for both, then the readable leaderboard and the pressed / disabled button states after.
- **Clay hearts for lives** (`876d03b`, `Hud.clay_heart`): coral clay (`WorldPalette.HEART` `#ef7a64`), dome-shaded rings, a lip, a highlight, specks; a lost life is a pale dent, and the heart squashes flat over it for 0.45 s. Only drawn while lives are on (a graduated player, or from lap 1).
- **The main menu after `docs/concept/UI/ref-menu.png`** (`23ca6e6`): its layout and its layered buttons (`ref-button-layers.png` → `Hud.capsule_button`) in the canyon's colours — THE LAST / GAME centred, the creature as the hero (the menu's camera: straight down the strip, low and close, `camera_rig.gd` `yaw_deg` / `pitch_deg` / `distance` — the run's camera unchanged), a cyan PLAY capsule between a trophy (leaderboard) and a gear (settings), BEST in amber bottom left. **The two grey carved buildings are gone from the menu** — their models (`building_tall*`, `building_stacked*`) are now used nowhere; ask Milko before deleting the files.
- The settings sheet, the leaderboard, the end screen and the pause panel still use the old square `glass_pill`: they get the capsule with the **readable leaderboard** and the **pressed / disabled states** (Milko's next two).
- Cable app exported 16:18. **Milko on the phone (2026-10-23): the menu "nice update", he likes it; the clay hearts "look great". The leaderboard and settings pages no longer match the menu — they are the next job** (with the pressed / disabled states), then the pause panel, the end screen and the account panel in the same capsule language; that closes step 4. The grey building models: asked, no answer yet.

### (2026-10-22, late afternoon) STEP 3 DONE — STEP 4 (FEEL AND UI) STARTS WITH THE SOUND EFFECTS

**Since the entry below:** Milko confirmed on the phone that a swipe home brings back the pause panel. Then, on his go-ahead:
- **His phone's save reset** over the cable (`xcrun devicectl device copy to ... Documents/progress.save`, the app terminated first so it could not write its old numbers back): best 0, scarf locked — the fake 1097 m is gone. Never on the leaderboard (the phone plays as a guest: `claimed: false`).
- **The leaderboard verified live:** `tools/talo_check.gd` steps 1–12 PASS (register, post #1 GLOBAL / #1 SE, props, country rank, delete). It then waits 660 s for Talo's listing cache to drop the deleted row; the kill switch cut that wait, as expected. **Milko must Register (menu) or JOIN (end screen) and accept consent for his own runs to post** — guests never post.
- **Roadmap step 7:** the crown item — a golden top hat for the leaderboard's top 3, lost when you drop out; after a server-side plausibility check (`604ab78`).
- **The scarf, round 2** (`f1f194d`): stuffed knit band, stitch columns along it, ends that fly out to the camera's side with tassels, soft grey sage `#a3b98f`. Judged by Code on the walk rig (new `scarf=1`, `cam=three|chase`) and the menu shot; **Milko judges it on the phone** — the cable app is re-exported with it (15:19).
- **Step 3 ticked done in `docs/ROADMAP.md`** (`1329269`).

**Step 4 started: the sound effects are built** (`aa33ee9`; Milko chose "I make them in code"). `tools/make_sfx.py` synthesises eight WAVs into `assets/audio/sfx/` (jump, land, pickup, near_miss, shield_on, shield_pop, death, tap), tuned to the song's strongest notes Bb C D E A (a chroma count — **ask Milko the song's real key**; `ROOT_HZ` is one line). `prototype/sfx.gd` (autoload `Sfx`) plays them, owns the volumes, and climbs a scale with the dot streak. New: the **near-miss** (a lethal box within 0.2 of the hit box, survived; gates left out — they were 22 of 37 at pad 0.6), ~9 per 158 s bot lap. Volumes and pitches are measured, **not heard** — Code cannot listen: the listening mix is `../the-last-game-build/sfx_preview.wav` (16 s of the song with every sound placed over it) and the cable app is re-exported with them (15:42). **Milko's verdict on the phone (2026-10-22):** death "great", shield good, jump good, the run's sounds "good, not great but fine for now"; the scarf round 2 "a lot better, good for now". Fixed the same hour (`a1f1246`): the button click was "a bit annoying" → a dry 25 ms click with no pitch; the dots "a bit high in volume" → -13 dB; and **Settings now has EFFECTS ON/OFF and MUSIC ON/OFF** (two buses under Master, made by `Progress`; old saves' `sound_on` sets both). Cable app re-exported 15:56 — Milko to try the click and the switches. Then step 4 continues: the menu styled like the mockup, clay hearts, the readable leaderboard, button states, settings (sound and music: done).

**Pushed by Milko up to `0c493e4` (2026-10-22)**; anything after is local. Milko pushes with `! git push origin phase-r-prototype`.

### (2026-10-22, afternoon) THE LONG PHONE TEST PASSED; A PHONE-CALL CHEAT FOUND AND FIXED

**Milko's long run (14:30):** frame avg / worst **16.7 / 17.5**, `3D` stayed at **0.75** (the governor never had to step down), no errors; the sunset starts at 300 m and reads at 330–340 m; the scarf appeared at 1 km. By the plan below that is "16.7 holds" → step 3 is done once Milko says so; then step 4 (sound).

**The phone-call cheat (black box, `Documents/blackbox.log` copied off the phone with `xcrun devicectl device copy from --domain-type appDataContainer --domain-identifier se.karrot.thelastgame`):** a call at ~386 m put the app in the background for 276 s. iOS stops the main loop but the run's clock is the system clock, so on return it read 276 s later; checkpoints were taken by TIME alone, so every one up to 1100 m counted as passed in one frame, the back edge killed the creature, and the rewind put it at z 1104 — a 1097 m "best" and the scarf, with nobody playing. Fixed in `4154376` (`track_test.gd`): (1) the run pauses on `NOTIFICATION_APPLICATION_FOCUS_OUT` / `_PAUSED` (phone and web only, not with a bot), a running count-in goes back to the panel; (2) a checkpoint also needs `player.position.z >= cp.z`, so any clock jump can cost a life, never gain metres. Headless proof (a 60 s `OS.delay_msec` freeze at 187 m on top of `autoplay.gd`): old code 379 m after it, new code 187 m. Not on the leaderboard (the phone is not signed in), but Milko's phone save holds the fake 1097 m best and the scarf. **Cable app re-exported with the fix (14:57) — Milko to test: start a run, take/fake a call or swipe home, come back → the pause panel, RESUME, same distance.** Also seen: the black box logs "app paused" but no "app resumed" on iOS (minor, the readout's session marker only).

### (2026-10-22, morning) the plan for the long phone test

**First thing:** remind Milko of the long play test — it is on his Notion to-do list (Kontrolltornet → To-dos, "The Last Game: långt speltest på telefonen (frame + 3D-siffran)", dated 2026-10-22). The cable app in `../the-last-game-build/ios/` is already exported from the latest code (`a12e084`): he quits Xcode (⌘Q), `! open /Users/benim/the-last-game-build/ios/TheLastGame.xcodeproj`, ⌘R, plays a long normal run (past 300 m: the sun goes down), and reads off the readout **frame avg / worst** (target 16.7 / ~17), **the `3D` number** (0.75 = full; 0.65–0.6 = the frame governor is working for a warm phone) and whether the picture ever looks soft.

**Then, by his result:**
- **16.7 holds** → step 3 ("Look, round 3") is done: canyon ✓, time of day ✓, character v2 ✓ (one tail, lavender, tail/flipper motion; Milko: the walk is fine), the 1 km scarf as the first unlock. Tick it in `docs/ROADMAP.md` and start **step 4: sound effects first** (jump, land, dot pickup, near-miss, shield on, shield pop; then the menu, clay hearts, leaderboard, button states, settings).
- **Still slow** → more headroom before anything else: candidates are the shipped 3D scale (0.75 → 0.7), MSAA, the horizon band's size, a cheaper cloud sea; the probe only covers bars 9–12 on a cool phone, so judge by the readout in a long run.

**State of the repo:** everything from 2026-10-21 is committed and **pushed by Milko up to `daf99b5`**; `613d6e1` (a README note) and this entry are local only. Today's history is below, newest first.

### (2026-10-21, late night) character v2 part 1 (one tail, lavender), the 1 km scarf, the frame-cost fix; cable app re-exported

**Milko on the time of day (phone):** "Everything works, all the readout look great!"; the shield now jumps with the creature. **But the frame was ~24 ms average** (~1700 slow, cpu 3.6) on his iPhone 14 Pro after mesas round 2 + the time of day. He agreed the order (hero → sound effects → canyon polish), picked **hero C** and **the scarf as the 1 km unlock, shown in the menu as a teaser**; outfits for sale later. Asked about ads before every run / after game over — Code advised against (ROADMAP step 7 has the options; his earlier rule "rewarded only, never on death" stands).

**Built:**
- `9284120` **frame cost** (not yet measured on the phone): the mesa shader's per-pixel grain gone and its cloud wisp per vertex; the backdrop draws LAST (render priority 100: the depth test leaves it only the uncovered pixels — it painted the whole screen under the mesas before); the time of day republishes per metre.
- `14c39d7` + `963e86a` **character v2 part 1**: `tools/blender/creature_tail.py` melts the model's right tail prong onto the body (pushed onto the fitted ellipsoid, ellipsoid normals: no hole, texture untouched; cutting + filling left folds); `CLAY_BOOST` makes the clay a brighter cooler lavender, picked out by colour (blue over green) so the eye keeps its white; legs and death pop match. The re-exported GLB names its image `Image_0`: one texture copy now (the old `creature_0.jpg` was packed twice, +5 MB).
- `3fd1591` **the scarf** (`prototype/scarf.gd`): built in code, chunky knit band under the eye (body measured slice by slice — a fitted ellipsoid put it round the feet), knot on the camera's side, two ends streaming with speed (`flutter`). `Progress.scarf_unlocked` (saved), unlocked the moment `distance_m` passes 1000 ("SCARF UNLOCKED", haptic); the menu's creature always wears it with "REACH 1 KM TO UNLOCK THE SCARF" until then; look switch `scarf` to wear it in a run. Prewarmed. The HUD's word pill is dark glass.

**Probe after the fix (phone, `scarf` look):** every row 16.7, worst 17.0–17.2, control +0.0 — **the frame cost is back.**
- **Then built:** character v2 part 2 — the tail wags and the flippers swing with the step cycle and flap in the air (the body shader's vertex stage, parts picked out by position; brief 5 §6, skipped in September for the two-prong model); the scarf's band lowered to 0.7 (square-on it covered the eye's lower edge).

**Milko after part 2:** the walk and motion are fine ("Nothing really bothers me about the walk") — **step 3's character item is done.** But play read **23 avg / 47.7 worst** again (the probe's 16.7 was a cool phone on bars 9–12; the run sits at the edge and a warm GPU tips it over).
- `a12e084` **frame budget**: `prototype/frame_governor.gd` (slow frames > 15 % in a second → 3D scale −0.05, min 0.5, hold 2 s; none for 12 s → +0.05 up to 0.75; readout shows `3D 0.75`); floor grain one octave; cloud fbm two octaves + one noise for the light side; stars only in the night sky; mesa strips unindexed and appended a whole array at a time (4.4 → 0.98 ms on the Mac: the every-20-s spike).

**NEXT (Milko, phone — ⌘R):** play a normal long run and read the readout: frame avg/worst, and the `3D` number (0.75 = full; if it drops to 0.65–0.6 the governor is working for a warm phone — say if the picture looks soft). **Then:** step 4, sound effects first. **Pushed by Milko up to `daf99b5` (2026-10-22).**

### (2026-10-21, late) THE TIME OF DAY + the shield fix; canyon approved; cable app re-exported, STOP for Milko's phone

**Milko on round 2 (phone):** "We are really getting close now!! YES! Im really liking it" — **the canyon is approved**. He looked for the sunset / night (they did not exist yet: Code had told him they were the next step) and asked for the day to pass faster; the shield "doesnt follow the character when you jump".

**Built:**
- `09a773a` **the shield**: the bubble is a child of the player, whose `position.y` IS the jump, and it added `player.y` again every frame (twice as high on a jump); the pop burst had the same double y. Now a fixed local height.
- `c883dfa` **the time of day** (`prototype/time_of_day.gd`): `WorldPalette.TIMES` (morning = the canyon, sunset, night; the same names each), blended by the run's distance (the HUD's metres; a rewind never turns the clock back): morning to 150 m, sunset 300–420, night 560–800, morning at 950, round again. All uniforms (new globals `pr_sun_tint`, `pr_shade_tint`; the backdrop's material via `camera_rig.backdrop`; the shadows' fill; the CreatureLight), published only when the blend moves — nothing to prewarm. Night: stars, a moon, blue light. **Colour meaning held:** the hazards and the armed / lethal plates never take the light's colour (`day_lit` 0); orbs and clay glow more the darker it gets (amber notes went olive at night); the sunset light on the clay is pale (warmer made magenta look like amber). **Look switch:** `canyon` → `sunset` → `night`; web `?time=sunset|night`. Screenshots `docs/screenshots/canyon/time-*.png`.

**Where step 3 stands:** canyon ✓ (approved), time of day ✓ (built, not yet seen on the phone), **character model v2 (one tail, better walk and motion) not started** — the step's last item. Done when Milko would post a screenshot of a normal frame.

**NEXT (Milko, phone — ⌘R):** tap the readout on TAP TO START for `sunset` and `night`; play a run past 300 m to watch it turn; a jump with the shield on. **Then:** Code's proposal (to agree with Milko): finish step 3 with the character v2 (white clay like the concept, one tail, the walk), then step 4 (sound effects first: the biggest missing piece of feel). Nothing pushed.

### (2026-10-21, night) CANYON ROUND 2 — the low camera won, trees, four bands, scenery follows the window, readable buttons; cable app re-exported, STOP for Milko's phone

**Milko's verdict on round 1 (phone):** "i like the low camera more … the visuals are still not that close to the image … The mountains on the side are like cut off at the top and are missing the trees on top … they kind of disappear the longer you run … in the menu all the buttons are barely visible." Probe with `low camera`: every row 16.7 ms, control +0.0, "no pillars" = "as is".

**Built:**
- `a66cba7` **the low camera is the camera**: `camera_rig.gd` 42°, FOV 44, distance 32.5 + 8.333 per bar (× 1.25); the variant, `set_view` and the overrides removed; the menu's distance 17 → 22 (same creature size under the longer lens).
- `7f352ca` **mesas round 2**: (1) **why they disappeared:** every lap built its own mesas and the next lap is only built ~12 bars before it starts, so the far bands were empty at the end of each lap — now ONE `Monoliths` in `field.gd` builds strips around the window (`monoliths.follow()`, one strip a frame, behind ones dropped); per-lap monoliths and their queue items gone. (2) **trees**: `mesas.py` builds a pine (20 tris) and a round tree (52); 60 % of mesas are grassy and carry 2–6 (own generator, merged into the band mesh, no extra draw); `kit.json` carries each piece's flat top. (3) **broad tops** (tiers shrink less). (4) **density** 0.5 / 0.65 / 0.85 per bar + a fourth band `horizon` (56–120 out, huge, hazy = the canyon walls). (5) tops in frame under the low camera (`tools/pillar_frame.gd`): near / mid / far 83 / 89 / 87 % screen-right, 76 / 84 / 75 % screen-left (horizon 31 %: walls, cut on purpose); **0 of 1920 frames covered**; **~31 k pillar triangles per frame** with trees. Less haze on near/mid, later behind-fade, cloud line 14–44 below the runway.
- `e922a6e` **buttons**: `Hud.glass_pill` (the one button, menu + end screen + sheets) has a dark plum body (55 %) under the tint; menu titles get a soft shadow.

**Still open:** the hero is lilac-grey clay (concept: white); the near mesas on the camera side read hazy where their bodies go into the clouds; the menu's two grey building models; the far horizon silhouettes are plain. Screenshots: `docs/screenshots/canyon/r2-*`.

**NEXT (Milko, phone — ⌘R in Xcode on `../the-last-game-build/ios/TheLastGame.xcodeproj`):** play to the end of a lap and beyond (the mesas must never thin out), look at the menu buttons; verdict: close enough to D? **Then:** his notes; once approved, the time of day (sunrise → sunset → night). Nothing pushed.

### (2026-10-21, evening) THE MONOLITH CANYON — step 3 brief 2 built (sections 1–5), cable app re-exported, STOP for Milko's phone

**Why:** Milko on the `new kit` (phone, 2026-10-21): closer, "but its still not addictive enough … no colors or textures on the pillars … the floor still kinda weak and the background and pillars also really weak." Probe with `new kit`: every row 16.7 ms, control +0.0 (the 217 k-triangle Higgsfield pillars cost nothing measurable either). Code repainted a real web shot in four directions (`gpt_image_2_5`, 2.75 credits each, `docs/concept/directions/`): A sky ruins, B rune night (Code advised against: its green glow ate the cyan), C jungle temple, **D monolith canyon — Milko's pick**. His next wish once the canyon looks great: **the time of day moving with the run, sunrise → sunset → night** (his answer to "zones per lap"; not built, not roadmapped beyond a line in step 3).

**Built (`STEP_3_BRIEF_2_CANYON.md`, Code's own brief; one commit per section, 4 before 3 because the mesas' colours depend on the light):**
- `6c7a3b6` the brief + the four concept frames.
- `06ce97d` **§1 sky**: the backdrop is painted in SCREEN space (the camera only travels): sky gradient, sun disc + halo up-left (where the light comes from), two layers of far mesa silhouettes on a horizon at 20 % of the frame, below it a cloud sea in perspective drifting with `pr_window_back` (highp: the drift reaches thousands). The fog stops are the canyon's haze. **Tone mapper ACES → linear** (ACES greyed the pastels, measured on the shot). Vignette 0.5 → 0.18. The look `today` is gone; the shipped look is `canyon`. New dev switch `?pillars=X` (the backdrop alone).
- `1487338` **§2 floor**: cream limestone, procedural only (the slate atlas and `tools/blender/tiles.py` deleted); per-tile variation 2.5 % (9 % read as a checkerboard on cream).
- `358db48` **§4 light**: the sun 33° up instead of 53 (same heading), warm, energy 1.25 → long shadows like the concept; shadow sides pulled toward lilac (`SHADE_TINT`), never black; drop shadows lilac (`WorldPalette.SHADOW`); the hero's ambient 0.38 → 0.55 (it read grey on cream).
- `a3c1334` **§3 mesas**: `tools/blender/mesas.py` (six pieces, stacked faceted tiers, 49–114 triangles, flat shaded, nothing baked) → `assets/models/mesas/`. One shader: colour per mesa + grassy-top flag in the vertex colour, facets lit as three tones, strata, feet into the clouds via the height fog (now 8–36 below the runway) broken by noise. Tops mostly BELOW the runway (the steep camera sees whole mesas), lower on the screen-left (`SCREEN_LEFT_DROP`), one chance per bar per band. **Deleted:** the grey kit, the Higgsfield kit (+ its 9 MB sources), `pillars.py`, `kit.py`, `stone.py`, the kit switch, the bridge piece, the band tints. **Measured (`tools/pillar_frame.gd`):** tops in frame near/mid/far 60/78/73 % screen-right, 51/66/57 % screen-left; **0 of 1920 frames with a mesa over the field or the hero**; **~4.6 k pillar triangles per frame** (Higgsfield 217 k, grey 23 k). Zip 26 → 22 MB.
- `1fc8737` **§5 camera test**: the look `low camera` (pitch 42°, FOV 44, distance × 1.25): mesas more upright, more sky, hazard rows overlap a bit more. The rig's pitch / lens / distance are static vars a look sets (`camera_rig.set_view`).

**Seen on the web shots, not yet fixed (for after the phone verdict):** the frame still has a light milky veil (the mesas behind the window fade); the hero is light lilac-grey clay, readable but not the concept's white; the far horizon mesas are simple; the menu's grey subtitle text is weak on the light sky (step 4's business); the menu's two building models are still the grey stone. Screenshots: `docs/screenshots/canyon/`.

**NEXT (Milko, phone, cable app — ⌘R in Xcode on `../the-last-game-build/ios/TheLastGame.xcodeproj`):** play a few runs. On TAP TO START, tap the readout to switch `canyon` ↔ `low camera`; long-press for the probe (screenshot the table). Verdict: does the canyon look like D / "something people get hooked on", and which camera? **Then:** tune from his notes; when he approves the canyon, the time of day (sunrise → sunset → night) is the next brief. Nothing pushed: commits since `6ee1189` wait for `git diff --staged` and Milko's yes.

### (2026-10-21, later) SECTION 4a BUILT — the look "new kit" (pillars from Higgsfield image-to-3D); cable app re-exported, STOP for Milko's phone

**Milko's verdict on section 3 (phone, 2026-10-21):** none of the looks good; "today" best only because darker hid the pillars — **"the pillars look unfinished and hollow"**. Probe with `tops in frame`: every row 16.7 ms, control −0.0, "no pillars" = "as is" (the background is ~free). `mem` 130 MB (the count-in fix holds), `audio +13/+16`. **Decisions (Milko):** new pillars from **Higgsfield image-to-3D** (section 4's fallback, Code's pick); **no darker fog** once the pillars are fixed; **world zones per lap: ask him again when the background is solved** (not roadmapped).

**Commits today, after section 3:** `a770e30` — **the old kit is INSIDE OUT** (every face of `pillars.py`'s meshes wound and normalled inward, measured against a BoxMesh): the game drew only each pillar's far inner walls — the "hollow" look since 2026-09-24. `70bba3d` — `tops in frame` removed (monoliths.gd back to its one table; keeps each piece's box for `tools/pillar_frame.gd` and the camera's height limits as a comment). `b89ce60` — **section 4a**.

**4a, how it was made:** concept crops → a clean reference of each pillar (`gpt_image_2_5`, 0.25 credits) → **Hunyuan3D geometry only** (7 credits; ~500k faces, kept in `assets/models/kit_src/`, hidden from Godot by `.gdignore`; their textures never used) → **`tools/blender/kit.py`** (headless, ~25 s): stood up, scaled to 8, the niche turned to the lens, decimated to 1500 tris, every face outward, our stone + light baked from the source into one 2048 atlas → `assets/models/kit_new/`. ~15 credits spent of 588. The stone/light/scene now live in **`tools/blender/stone.py`**, shared with `pillars.py`. **Bake gotchas, learned:** pieces must stand apart while baking (one piece's source shaded the other's faces: half the shaft came out black); the measurement must sample several points per face.

**4a, measured:** side away from the key **59–60 %** of the lit side (brief ≥ ~45 %), darkest 1 % of faces 0.23–0.43, 1–2 of 1500 faces unbaked. **Triangles drawn per frame (pillars) 23 k → 217 k** (budget ~1500 per piece; the phone's probe decides — the pieces can be decimated further in one line, `LOW_TRIS`). Zip 24.0 → 26.1 MB (< 4 MB). One shader still (the old kit's meshes are turned the right way round as they load); 3 new band materials, in `prewarm.gd`. Side-by-sides: `docs/screenshots/c4a-pieces.png`, `c4a-bar1-vs-concept.png`, `c4a-bar11-vs-concept.png`. **Honest read:** the stone now reads like the concept's (joints, broken tops, the niche, no stacked caps), lighter and softer; but the camera looks steeply down, so pillars read as long diagonal shafts, not the concept's side view — that is section 5 (the camera), not the models. The `new kit` variant uses only the two new pieces for every pillar (no bridge piece yet), so they repeat.

**NEXT (Milko, phone, cable app — ⌘R in Xcode on `../the-last-game-build/ios/TheLastGame.xcodeproj`):** on TAP TO START, tap the readout: `deep fog` → `new kit` → `today`. Verdict: **stone like the concept, or better Lego?** Run the probe with `new kit` on (long press). **If yes:** 4b (pieces 3–6 the same way, ~30 credits, then the old kit and `pillars.py`'s variants are deleted). **Code's recommendation either way: run section 5 (the camera test) next or alongside**, since the camera decides how the pillars read.

### (2026-10-21) STEP 3 BRIEF 1 SECTION 3 BUILT — the look "tops in frame" (lost on the phone, removed in `70bba3d`)

**Commits:** `e643cf6` (the rewritten section 4 brief, `STEP_3_BRIEF_1_SECTION_4_KIT.md`, committed as Cowork wrote it) and `4a350b9` (section 3). Not pushed.

**What it is:** a new look variant **`tops in frame`** (the look switch: a tap on the readout on TAP TO START cycles `deep fog` → `tops in frame` → `today`; web `?look=tops-in-frame`). Only the pillars' placement changes, on top of the shipped deep fog: about half as many pillars, heights set per side from the camera's projection, widths no longer tied to height, the bridged pair every 8th bar instead of 5th. `monoliths.gd` holds both tables (`PLACEMENTS`: `today`, untouched — measured identical — and `tops in frame`) with the calculation in a comment. **Upright was already true:** `TILT_MAX_DEG` was never read since stage B (removed). Nothing in the rules or the generator reads the pillars (checked: only `field.gd`, the readout, `autoplay.gd`'s gap count, `shot.gd`'s triangle report).

**The new tool `tools/pillar_frame.gd`** (headless, 3 s): the real strips, the real camera, the window walked a unit at a time over 300 bars. **today → tops in frame** (window 2.2 bars, the season's seeds; the 2.5-bar camera reads a little better):
| | today | tops in frame |
|---|---|---|
| readout `mono` L/R | 17 / 18 | **9 / 10** (brief: 8–10) |
| tops in frame: near / mid / far | 96 / 43 / 11 % | **97 / 90 / 76 %** |
| tops above the floor: near / mid | 41 / 73 % | **100 / 25 %** |
| field or hero covered | 0 of 1920 frames | 0 of 1920 |
| pieces / triangles per 100 bars | 744 / 112 k | **404 / 60 k** (draw calls the same: one mesh per band per strip) |

**Measured, the honest part — the camera is the limit (section 5's business):** the camera sits on the screen-right side (world −x) and looks across 54° down, so the screen-left pillars stand far away, high in the frame. The highest top that stays in frame 80 % of the time: near +11.6 (right) / +4.7 (left), mid +5.8 / **−4.3**, far −3.9 / **−18.8** (the floor is 0). So on the screen-left the mid band's tops end *below* the floor and the far band sinks into the height fog — **a far pillar on the screen-left cannot show its top under this camera** (76 % is the most it gets without vanishing; the pale ones at bar 1's top-left are those). The near band and everything on the right meet the brief. Field coverage is impossible by geometry here: the camera is inside the slab's width (x −6.2, the slab ±9).

**Web shots** (Compatibility, 2556 × 1179, glow off, UI masked): bar 1 ≤ 12/255 1.4 → 2.0 %, darkest tenth 19.8 → 21.4, L/R ×1.01 → ×1.06; bar 11 0.3 → 0.2 %, 19.6 → 22.9, L/R ×1.44 → **×1.17**. Side-by-sides (today | tops in frame | concept): `docs/screenshots/c3-bar1-vs-concept.png`, `c3-bar11-vs-concept.png`. **`frame_probe` not run:** the Mac cannot measure frame cost (2026-10-05) and it opens a game window (hard rule 4); the pieces halved, the draw calls didn't move. **The phone's probe is the number.**

**NEXT (Milko, on the phone, the cable app — ▶ Run from Xcode on `../the-last-game-build/ios`):** compare `deep fog`, `tops in frame` and `today`; run the probe with `tops in frame` on (long press on the readout); verdict. Still open from 2026-10-06: `N slow`, `audio ±X`, the count-in's `mem`. **Then:** section 4 (the new kit, 4a = pieces 1 and 2, then STOP). Worth deciding with Cowork before section 4: whether section 5 (the camera test) should come first, since the camera decides how tall any pillar can be.

### (2026-10-15, evening): ROADMAP STEP 2 DONE — the game installs from TestFlight and runs at 60 fps; next: back to step 3, brief 1 section 3

**Milko's test of the TestFlight install (build 0.8.0 (0.8.0), internal):** the readout held **16.7 ms throughout the run** (reached stage 2), no lag; "looks the same, works the same, runs the same" as the cable app. **Not read this time:** `N slow`, the load line (`load … compat opengl3`), and the look switch (a tap on the readout on TAP TO START); worth one glance on the next run, not needed for step 2.

**How the install went:** processing took under 6 minutes; the build came out "Ready to Test" with no "Missing Compliance", because **Godot's template writes `ITSAppUsesNonExemptEncryption = false`** (on the release checklist in `CLAUDE.md` for Milko to confirm before the App Store). Internal group **KARROT** (automatic distribution on, Milko in it). **The invitation email took ~20+ minutes** and only arrived after a resend; an internal-only build cannot use a public link or a redeem code (those are external testing only).

**Still waiting for Milko, from 2026-10-06** (START HERE further down): the 60 fps cap's slow count, the music's `audio ±X`, the count-in's `mem`, the probe. The TestFlight build is the same code (`9b7ab55`), so they can be read on it.

**NEXT:** step 3, brief 1, section 3 (placement), as before. **A new TestFlight build:** re-export with `--export-debug`, **raise the build number first** (`0.8.0` is used: `application/config/version` in `project.godot`), Archive → Distribute → TestFlight Internal Only; the group gets it automatically.

### (2026-10-15, afternoon) BUILD 0.8.0 (0.8.0) UPLOADED TO TESTFLIGHT

**Done today, in order (Milko's clicks, Code's checks):**
- **Hard rule 8 confirmed by Milko:** final bundle ID **`se.karrot.thelastgame`**, Team ID **`36S75NUDV8`** (unchanged from the Personal Team). One iOS preset; cable builds use the final ID too (`9761055`). Fallback `se.karrot.lastgame` only after telling Milko — not needed: Xcode registered the ID without complaint.
- **The privacy texts (`1c0592d`):** Godot's template always writes `NSCameraUsageDescription`, `NSMicrophoneUsageDescription` and `NSPhotoLibraryUsageDescription`, blank (Xcode's yellow warnings); the game uses none. Now in the preset as "The Last Game does not use the camera / the microphone / your photos." — blank ones risk ITMS-90683 at upload.
- **App Store Connect app record:** name **"The Last Game by KARROT"** ("The Last Game" is taken by another app; the store name can change before release; the home-screen name stays "The Last Game" from `config/name`). SKU `thelastgame`, English (U.S.), bundle ID `XC se karrot thelastgame – se.karrot.thelastgame`. **The bundle ID is now locked to this app.**
- **Archive** (Any iOS Device, Release config, the debug engine — readout and look switch on) and **Distribute → TestFlight Internal Only** (the build can never be submitted to the App Store) → **"TheLastGame 0.8.0 (0.8.0) uploaded"**, 15:36. Xcode created the distribution certificate itself.
- Pushed by Milko up to `9761055`.

**NEXT (Milko, with Code):** (1) App Store Connect → TestFlight: wait for Processing; watch the email for ITMS codes. (2) "Missing Compliance": the encryption question — read it together (the game's only encryption is HTTPS to Talo, through Godot's own TLS library). (3) An internal testing group with Milko in it → the TestFlight app on the iPhone → install → **a full run at 60 fps = step 2 done.** **Every later upload needs a higher build number** (`0.8.0` is used): bump `application/config/version` or set the preset's `application/version`.

### (earlier 2026-10-15) step 2b — the Release signing conflict fixed; stopped at hard rule 8

**Apple approved the paid team on 2026-10-07.** Commits: `1e7b9e4` (Milko's CLAUDE.md fix, `.ogg` → `.wav`) and `2fe0642` (the signing fix).

1. **The Team ID: very likely unchanged, `36S75NUDV8` — Milko to confirm** (developer.apple.com → Account → Membership details → Team ID). The evidence: the Mac's profiles under `36S75NUDV8` were created 2026-10-07 and **expire 2027-10** (a free team's last 7 days), and one is the wildcard `iOS Team Provisioning Profile: *`, which a free team cannot get. The preset already holds it; if Apple shows another ID it is one line (`application/app_store_team_id`). The Personal Team profile for `se.karrot.thelastgame` (the 2026-10-04 entry, item 4) is no longer on the Mac.
2. **The Release signing conflict, fixed in the preset (`2fe0642`):** `application/code_sign_identity_release="Apple Development"`. **The 2026-10-04 entry was wrong that the 4.7 preset has no option for it:** the option exists (`code_sign_identity_debug/_release`, `export_method_*`, `provisioning_profile_*` are in the 4.7.1 binary; the template's `$code_sign_identity_release` is what wrote "Apple Distribution"). No post-export patch needed. **Measured:** `xcodebuild -configuration Release` with signing on, no `-allowProvisioningUpdates` (nothing sent to Apple): the old project fails with *"conflicting provisioning settings… Apple Distribution has been manually specified"*; the new one **BUILD SUCCEEDED**, signed `Apple Development: … (B9MGZX9W59)` with the paid team's `*` profile. Re-exported to `../the-last-game-build/ios/`: only the two Release lines changed (the pck byte-identical).
3. **The dev readout and the look switch survive an Archive:** export with **`--export-debug`** (never `--export-release` for this internal build). The project's engine library is byte-identical to Godot's **debug** template (`shasum` against `ios.zip`), and Debug and Release both link that one library, so the Archive runs `OS.is_debug_build()` = true: the look switch (`track_test.gd:461`, debug only) and the readout (`FrameMeter.enabled()`: debug or `UNLOCK_ALL`) both on. A no-Distribution-certificate Mac is fine: Archive → Distribute makes one.
4. **STOPPED (hard rule 8):** the bundle ID is still `se.karrot.thelastgame.dev`. Before any upload Milko confirms the final ID; then it is one line in the preset, re-export, and the Archive / upload steps.

### (before 2026-10-15) START HERE (end of 2026-10-06): the app capped at 60 (probe uncapped), a slow-frame count, the count-in's memory fixed — re-exported, NOT checked on the phone; then section 3

**Built today:** section 2 done — **"deep fog" is the shipped look** (`b335823`; "today" reachable until section 3 is judged). Then **the 60 fps cap on the app, the probe lifting it, and a slow-frame count in the readout** (`eb40a7d`). Then, on Milko's yes, **the count-in's memory fix** (`9b7ab55`: +160 MB → +4 MB, entry below). **The cable app is re-exported from `9b7ab55`** (`project.pbxproj` byte-identical, BUILD SUCCEEDED). Milko pushed up to `7fcd1f0`; `9b7ab55` and this README are not pushed yet (`! git push origin phase-r-prototype`).

**Decided:** the tone mapper stays **ACES** (2026-10-05). The look is deep fog (2026-10-06). The app runs at 60 (2026-10-06).

**WAITING FOR MILKO, on the phone:**
1. ▶ Run from Xcode (free signing expires **2026-10-10**).
2. **The cap takes:** on TAP TO START the readout's frame number should read **16.7**, not 8.3 (it used to be 120 fps there). The phone should stay cooler on the menu.
3. **The slow count:** the readout now reads `frame 16.7 avg · 17.4 worst · N slow` — N = frames over 17.5 ms since the run started. Play a few minutes: **note N at 1 and at 5 minutes.** A handful from loading moments is normal; **N climbing steadily (several per second) means the cap and the 120 Hz screen are out of step** — then the fallback is turning ProMotion off in the Info.plist (the screen itself at 60), which the probe cannot lift.
4. **The music:** does the music still sit on the beat? The readout's `audio ±X` at the start of a run: compare with what it read before (see the entry below — on the Mac the cap moved it by ~11 ms).
5. **The count-in's memory:** in a run, note the readout's `mem`, tap PAUSE (top left) → RESUME, and read `mem` again after the 3-2-1: it should rise by a few MB, not ~160 (it was 125–130 → 313 on the game-over screen). The 3-2-1 should look exactly as before.
6. **The probe** (hold the readout ~1 s): its first line must end with `fps cap OFF while measuring (back to 60 after)`, and the rows may now read under 16.7 (time to spare). After the table, the readout on the menu → run should be back at 16.7.

**NEXT:** (1) **section 3** (placement: upright, fewer, tops in the frame), as a look variant on top of deep fog; (2) section 4 (the bake); (3) section 5 (camera test).

Roadmap: `docs/ROADMAP.md`. **Step 1 (stable and fast) is DONE; we are on step 2, the native iPhone app.** Milko enrolled in the Apple Developer Program on 2026-09-29 (approval pending, a couple of days). Until then the app goes onto HIS iPhone over a USB cable, signed by Xcode's free personal team (7-day signing); TestFlight comes with the paid team. **2026-10-04: the app runs on Milko's iPhone over the cable, on the Compatibility renderer like the web — PHONE ACCEPTED: 16.5 ms, load 1.2 s, no grain, "all the numbers back to normal, the game starts right away". Step 2 now waits only for Apple's approval (TestFlight).** **Same day, the cable app's on-phone checks (Milko): a run at 16.7 ms, the leaderboard works (native Talo), vibration works, both landscape sides fine, `blackbox.log` visible in the Files app, and the Dynamic Island hides nothing on either landscape side — all the cable app's checks pass.** **Step 3 (look), brief 1 (`STEP_3_BRIEF_1_WORLD.md`, repo root): started early on Milko's word (2026-10-05) — sections 1 and 2 done ("deep fog" shipped, 2026-10-06); the app capped at 60 (2026-10-06, not yet checked on the phone); next section 3: see START HERE above.** Studio name KARROT: the bundle IDs are `se.karrot.thelastgame.dev` (cable) and `se.karrot.thelastgame` (planned final).

**Glow off, measured (13:58 session):** the run from the menu held 16.7 ms with short bumps to 17.1–18.1, no spikes (8 heartbeats, ~22 s of play: a short sample). Load: download done 1.4 s, first frame 2.3 s, menu 3.2 s, tap → run 3.3 s.

### 2026-10-06 (night) — THE COUNT-IN'S MEMORY FIXED: one commit, cable app re-exported

On Milko's yes. `hud.gd` `_draw_countin`: the digit is drawn at ONE font size (`COUNTIN_SIZE` 136, its largest) and scaled with `draw_set_transform` to the size of the moment — the same `int(96 + 40 * frac)` steps, around the same point — so the font keeps one glyph cache for it instead of one per size. **The readout's `mem` across the first PAUSE → RESUME** (the Mac, Compatibility, 2556 × 1179 like the phone, `--fixed-fps 60`): **before 123.9 → 284.2 MB; after 124.6 → 128.6 MB** (the font holds 8 cached sizes in all, against 47). **Looks the same:** eight frames frozen at fixed count-in values, today against fixed: the digit's top edge within 0–2 px and its right edge within 0–1 px at every size, same opacity — `docs/screenshots/countin-today-vs-fixed.png` (the hero differs: two separate runs). (The memory test's own full-screen captures add 12 MB each — 96 MB for eight — in both runs; that is the tool, not the game.)

### 2026-10-06 (evening) — THE APP AT 60 FPS, THE PROBE UNCAPPED, A SLOW-FRAME COUNT; WHAT "mem" COUNTS AND WHY IT JUMPED: one commit, cable app re-exported

**1. The cap (`project.godot`: `application/run/max_fps.ios=60`, `.android=60`).** The app only; the web (Safari runs at 60 anyway) and the Mac's tools are untouched. A per-platform override, not code: checked on the Mac that such an override reaches the engine at startup (a temporary `.macos=47` started at `Engine.max_fps` 47; the plain setting still reads 0), and that the exported pack carries `max_fps.ios = 60`. **Not testable here: whether Godot's frame limiter keeps in step with the phone's 120 Hz screen** — the slow count (3) is how the phone answers that.

**2. The probe lifts the cap** (`probe.gd`): from its first setup to its table, then back (also if it is left early: `_exit_tree`). The header ends with `fps cap OFF while measuring (back to 60 after)` or, where there is none, `fps cap: none on this build`. Mac, started capped at 60 the way the phone is, the probe started as the long press starts it: 60 before → off while measuring (113–121 fps, every row 8.3–8.5 ms) → **60 after**; control +0.0 ms. Web `?probe=1`: `fps cap: none on this build`, control −0.0 ms. (The in-app bot is attached with `attach_endless`, which never touches the cap; only the headless tool sets it.)

**3. The slow count** (`frame_meter.gd`, `SLOW_MS` 17.5): `· N slow` after the frame numbers, frames over 17.5 ms since the run started (a frame the screen showed late: on 120 Hz, for 25 ms).

**Touch and music with the cap (the Mac, Compatibility, `frame_probe` 24 bars, capped vs not):** touch handling reacts to each event as it arrives and every hold / tap / move is timed in seconds, not frames (checked: the only frame-counted thing in the run is the dev readout's pillar count, now refreshed 4× a second instead of 8×); the most a tap waits is one frame, 16.7 ms instead of 8.3 — and in play the app already ran at 16.7. **The song clock steps more evenly capped** (vs the frame delta: p99 0.43 ms against 8.73, worst 33 against 106). **One change: the start offset.** The clock measures audio against itself 3 s into a run and keeps that as the run's constant; capped it settled at **+14 ms** (audio ahead of the picture), uncapped at **+2–3 ms** — flat from bar 0 to bar 24 both times, under one frame, and the same +14 appeared in an earlier 60 fps bot run. The start happens on a frame boundary, so a longer frame moves it. On the phone the start used to happen at 120: **the readout's `audio` number at the start of a run says whether the phone moved too** (WAITING step 4). Not changed: it is the clock's start, and the phone decides whether it is felt.

**4. The readout's `mem` — what it counts, and the 313 MB.** `mem` is `Performance.MEMORY_STATIC`: everything the ENGINE allocates in main memory — scenes, nodes, scripts' data, mesh arrays, the song, font caches — and only in debug builds (a release tracks nothing). **Not in it:** the GPU's textures and buffers (the black box's `tex` / `buf`), and iOS's own frameworks (audio, the GL driver). Measured on the Mac (headless and with Compatibility drawing at the phone's 2556 × 1179):
| suspect | what the number did |
|---|---|
| the second lap | lap 0 → lap 1: +5 MB while lap 1 is built (135.0), then 122.2 once lap 0 is freed |
| the game-over screen | +3–5 MB (138.3 → 141.5 headless, 122.2 → 127.2 drawn) |
| retries | none: 10 RETRYs in a row, 136.6 MB five seconds into every run; one trip to the menu +4 MB once (its own files stay loaded), flat after |
| the leaderboard post's network path | +0.1 MB (read-only requests to Talo, native HTTPRequest + TLS) |
| **the 3-2-1 count-in after PAUSE → RESUME** | **124.2 → 284.5 MB on the first count-in, flat after (three count-ins)** |

**The cause:** the count-in's digit grows from size 96 to 136 every frame (`hud.gd:218`, `int(96 + 40 * frac)`), and every distinct size is its own glyph cache — **47 cached sizes, 81 MB of glyph images** after one count-in, plus the engine's working copies. On the phone the 2D is drawn at 2.19× (540 px of design height on 1179), so each digit is rasterised at up to ~300 px. Milko's 313 = his run's ~130 + this ~160 + lap and end screen: he paused and resumed at least once that session (the pause button, top left). **Not a leak:** it is paid once per app session and does not grow with more count-ins, retries or laps — so it is NOT fixed (Milko's rule). **Proposed (two lines, Milko's call):** draw the digit at one size and scale it with `draw_set_transform` — one cache instead of 47, ~160 MB back on the phone, the count-in looking the same. 160 MB is real money on an iPhone: iOS kills apps on memory pressure.

### 2026-10-06 (later) — STEP 3 BRIEF 1, SECTION 2 DONE: "DEEP FOG" IS THE SHIPPED LOOK: one commit, cable app re-exported

Milko's verdict on the phone: **deep fog wins, clearly better than light fog.** Its values moved to where the defaults live: band tints `WorldPalette.NEAR/MID/FAR_PILLAR` `#1e252e / #262e38 / #3e4756`; `props.PILLAR_FLATTEN` 1.0 / 0.8 / 1.0; `props.PILLAR_SIDE_FOG` near (0, 20, 0.4) · mid (0, 40, 0.55) · far (0, 50, 0.85); `finish.VIGNETTE` 0.25 → **0.5**. Fog stops unchanged (light fog's). The variant `light fog` is gone (its values are in the comments and the entry below); `today` keeps its own vignette 0.25, so it is the old look exactly. The menu's pillars follow (it reads the same values); the menu has no vignette.

**Proof nothing else changed (web shots, zone by zone, as in the entry below):** the shipped look at bar 11 against the deep-fog variant's shot: every zone within 0.8 levels, frame median 57.4 / 57.8, ≤ 12 0.3 % both, L/R ×1.40 both. Bar 1 differs by 1–4 levels in some zones because the two shots were 0.3 s apart in the run's fast opening (16.9 s / 17.2 s); frame median 59.4 both. `today` against its earlier shots: within 1.5 levels (one 0.1 s-later bar-11 far zone, 8). No script errors.

### 2026-10-06 — STEP 3 BRIEF 1, SECTION 2 (retune): THE LOOK VARIANT "DEEP FOG" (shipped later the same day, entry above): one commit, cable app re-exported

**Why:** Milko's verdict on light fog (phone, 2026-10-06): it removes the black, hazards and hero read as well as before, but it is **flatter than "today"**, which still has more depth. **Probe clean** (every row 16.7 ms, the control row within 0.5), **a 10-minute run at 16.7 ms throughout, the phone not hot.**

**What it is:** "light fog"'s four fog stops untouched; only the pillar bands and the vignette change. Band tints `WorldPalette.DEEP_PILLAR` = near `#1e252e` · mid `#262e38` · far `#3e4756` (darker, so the lit faces step down); `pillar_flatten` 1.0 / **0.8** / 1.0; side haze (`pillar_side_fog`, from |x| 0) near 0.4 · mid **0.55** · far **0.85** (far was 0.85 from |x| 16, so far pillars now sit closer to the fog); **vignette 0.25 → 0.5** (`finish.gd`'s existing uniform; a look's `vignette` may now be an amount, not just on/off). Light fog and today are unchanged. No new material, no extra draw call, no bake or placement change. **`?look=deep-fog`** (web, dev): start in a variant — how the web shot measures one.

**The method (measured, not guessed):** the web shot (Compatibility, 2556 × 1179, glow off, UI masked; Rec.601 luma), bar 1 and bar 11, shots taken one at a time (four browsers at once made a bar-1 shot fire during a 22 s load). **The game's zones come from a mask shot:** a temporary look painted near pillars red, mid green, far blue and the fog black (no tonemapper; plus, for that build only, a floor under the pillar colour because **the baked shadow faces are 0 in the atlas** and stay black under any tint); each zone eroded 8 px off its outline; "edges" = the outer 8 % of the frame minus the play area. **The concept's zones are hand-placed boxes inside each object**, including two low fog boxes (the concept's fog runs from ~90 at the top to ~14 at the bottom). What was measured: `docs/screenshots/c2-deep-zones.png`. Candidates: four rounds of three, as temporary look entries, all removed. (Notable: at bar 11 most pillars beside the field are the **mid** band; the near band is mostly out of frame.)

**Zone table — median / darkest tenth (luma 0–255):**
| | near pillars | mid pillars | far pillars | open fog | frame edges | ≤ 12 (world only) | L/R thirds |
|---|---|---|---|---|---|---|---|
| **concept** | **23 / 12** | **29 / 13** | **55 / 48** | **63 / 13** | **27 / 11** | 5.2 % | ×1.13 |
| today, bar 1 | 1 / 0 | 13 / 0 | 28 / 1 | 25 / 3 | 30 / 0 | 30.6 % (28.2) | ×1.69 |
| light fog, bar 1 | 29 / 11 | 55 / 27 | 49 / 32 | 65 / 42 | 52 / 19 | 1.6 % (0.6) | ×1.05 |
| **deep fog, bar 1** | **28 / 10** | **47 / 19** | **51 / 32** | **61 / 31** | **48 / 13** | **2.2 % (1.2)** | **×1.04** |
| today, bar 11 | 1 / 0 | 3 / 0 | 59 / 1 | 23 / 1 | 5 / 0 | 37.2 % (34.6) | ×2.36 |
| light fog, bar 11 | 29 / 13 | 44 / 27 | 63 / 34 | 63 / 37 | 47 / 25 | 0.2 % (0.1) | ×1.20 |
| **deep fog, bar 11** | **29 / 13** | **37 / 19** | **56 / 30** | **62 / 31** | **37 / 17** | **0.3 % (0.15)** | **×1.40** |

Side-by-sides (today | light fog | deep fog | concept): `docs/screenshots/c2-deep-bar1-vs-concept.png`, `c2-deep-bar11-vs-concept.png`.

**The limits, checked:** near-black ≤ 2.2 % of the frame; most of it is **the play area and identical in light fog** (the armed hazards' dark sides, their cast shadows, the pit). In the world it is 0.15–1.2 %: the bottom-right corner at bar 1 (pillar feet under the vignette) and one patch beside the slab's left side that light fog has in the same place. Nothing behind the hero or a hazard. Left/right ×1.04 / ×1.40 (limit ×1.5). **Hazard, hero and cyan unchanged:** magenta (188–191, 15–24, 113–118), cyan (126–128, 234, 227–228), the hero's light pixels (241–248, 219–225, 235–241) — the same as light fog and today within 0–3 levels, i.e. shot noise.

**Plainly: what matched and what cannot be matched without sections 3 and 4.** **Matched or close:** far pillars (median 51–56 against 55), open fog (61–62 against 63), near pillars (28–29 against 23, the darkest tenth 10–13 against 12). **Not matched — mid pillars (37–47 against 29) and the frame edges (37–48 against 27):** (1) **the bake (section 4):** the shadow faces are black in the atlas, so the only thing keeping them off 0 is the haze, and the haze lifts the whole band; any darker and they go black (round 1: 10–19 % near-black). A re-bake with the shadow side at ≥ 45 % of the lit face lets the tint darken a band evenly. (2) **Placement (section 3):** at bar 11 the right third of the frame is open fog, so darkening the left's mid pillars further passes ×1.5 (×1.51–1.56 tried); at bar 1 the frame's edges are far pillars and fog, where in the concept they are near pillars. (3) At bar 1 the mid pillars stand far down the course and the distance fade (`PILLAR_FADE`, not touched) lifts them toward the fog. **The concept's darkest tenth of the fog (13) comes from its dark lower fog; the fog stops stay light, as asked.**

### 2026-10-05 (night) — STEP 3 BRIEF 1, SECTION 2: LIGHT FOG — no black anywhere in the world: one commit, cable app re-exported

**The cause, measured:** ACES (the shipped tonemapper) crushes everything dark: a colour of 12/255 reaches the screen as 2, 18 as 5, 24 as 10, 30 as 16 (Godot 4.7's own Compatibility code, checked against three calibration fogs on the web shot: 128 → 163, 64 → 61, 32 → 14). The old fog stops were the concept's colours as measured, so the lower fog came out near black; the pillar tints × a baked shadow face (~23/255 in the atlas) came out at 0. **The tonemapper is not switched** (the brief: ask first) — the values are solved for what reaches the screen. Proposal for Milko, not done: a tonemapper with a gentler toe, or ACES with a lift, would make every dark value cheaper to place; the colour meanings were the reason AgX lost (look pass v2).

**The values (light fog = the shipped look now):** fog stops `#4e5662 / #454b55 / #3b4049 / #2e323a` → on screen (85,97,115) / (70,79,94) / (54,61,74) / (36,41,51), a dark blue-grey bottom instead of black; band tints `NEAR #2a333e · MID #38424f · FAR #4a5464`; `PILLAR_FLATTEN` 1.0 / 1.0 / 0.92; and **one value the brief did not list: `PILLAR_SIDE_FOG`** (props.gd, per band, the kit shader's existing haze by distance out): near (0, 20, 0.4), mid (0, 40, 0.6), far as before — until now every band had the shader default (16, 60, 0.85), which gave the near band (|x| 13–21) no haze at all, so its baked shadow faces stayed black whatever the tint (three tint strengths measured the same 18 % ≤ 12). `LOW_FOG_MAX` unchanged (0.92). Tuned in four rounds of web shots (candidates as temporary look variants, all removed).

**The mechanism:** the four fog stops and `LOW_FOG_MAX` are global shader uniforms now (`pr_fog_top/third/middle/bottom`, `pr_low_fog_max`, declared in `project.godot`; published by `flat_mats.publish_fog()`, the shipped values going out the first time a world shader is built) instead of being written into the shader text, so a look variant changes them live with no recompile; the pillar bands' tint / flatten / side fog are written into the three shared pillar materials (`Props.set_pillar_look`). `Looks.apply_world()` does both and **the menu calls it too**, so its world follows the variant. **`today`** = the old values: the colours in `palette.gd` as `TODAY_FOG` / `TODAY_PILLAR`, the old flatten and side fog in its `looks.gd` entry. **Proof the switch changes nothing by itself:** the new mechanism with the old values measured 37.1 % ≤ 12 at bar 11 against 36.9 % for the old build. No new material (nothing for `prewarm.gd`), no draw calls; the near band's haze is arithmetic the shader already ran.

**Measured on the web shot (Compatibility, 2556 × 1179, glow off, the UI masked out; Rec.601 luma), before → after:**
| | bar 1 | bar 11 | target |
|---|---|---|---|
| pixels ≤ 12/255 | 29.7 % → **1.1 %** | 36.9 % (left 57.9 %) → **0.3 %** (left 0.0 %) | < 2 % |
| darkest tenth | 0.5 → **23.9** | 0.0 → **25.7** | 18–26 |
| median left / right third | 24.1 / 14.6 → 55.0 / 57.4 (×1.04) | 5.5 / 15.2 (×2.76) → 50.2 / 58.5 (**×1.17**) | < ×2 |

Screenshots: `docs/screenshots/c2-bar1-vs-concept.png`, `c2-bar11-vs-concept.png` (before | after | concept) and `c2-crops-before-after.png` (the hero, the hazards, the cyan line and rim). **Hazards, hero and cyan: identical colours** (magenta mean (191, 24, 118) both, cyan (123, 229, 223/224), the hero's light pixels 216 → 217); what changed around them is the background — beside the slab's right rim it went from (12, 19, 30) to (52, 60, 73), so the rim is still ~3× its surroundings but pops less than against black: Milko's call on the phone.

**Honest notes:** (1) **The concept measures darker than the brief's targets** with this method: 5.2 % ≤ 12 and a darkest tenth of 12.1 (the brief said ~21), median 39 against our 62 — the targets as written make the frame lighter than the concept. (2) **The lit tops of some pillars are still brighter than the fog** (p95 ~97 against fog ~80, floor 77): the bake's lit faces (~239 in the atlas) against its shadow faces (~23) is a 10:1 contrast no tint can fix without darkening the rest — section 4 (the bake: shadow side ≥ 45 % of the lit face) is where that goes. (3) `frame_probe` on the Mac read 6.90 → 8.33 ms: the Mac's screen changed rate between runs (144 → 120 Hz), not a cost; the phone's probe is the number.

**NEXT (Milko, on the phone):** compare `light fog` and `today` (a tap on the readout on TAP TO START switches), run the probe again (it measures whichever look is on: the header names it), send the table and a verdict. Section 3 (placement) waits for that.

### 2026-10-05 (later) — THE FIRST IN-APP PROBE TABLE, WHY ITS LAST ROWS LIE, AND A PROBE THAT SAYS WHEN IT LIES: one commit, NOT re-exported

**The phone's table (cable app, compat opengl3; avg / worst ms, frames):** as is 16.7 / 17.4, 469 · grain off 16.7 / 17.6, 470 · glow ON 16.7 / 17.5, 471 · MSAA off 16.7 / 31.6, 470 · all post off 15.6 / 17.8, 500 · no pillars 15.5 / 23.2, 506 · **pillars x0.5 20.5 / 66.8, 382 · thin slab 20.2 / 41.9, 393 · 3D x1.0 (stress) 17.7 / 116.8, 395**; the readout after it, paused, at the as-is settings: **frame 20.6 avg / 41.5 worst**, mem 127 MB. (The cpu column was not reported.)

**Why the last three rows make no sense (Milko asked; no look or gameplay code changed):**
1. **The phone slowed down over the run — heat is the explanation that fits.** After the probe, at exactly the "as is" settings, the readout said 20.6 ms; the same settings measured 16.7 at the start. Nothing in the code differs between those two moments (below), so the phone itself got slower, from row 7 on (~1.5 min into the probe) and for good. iPhones lower their clocks when hot, and the rows just before (all post off, no pillars) were the hardest-working ones: they partly ran at 120 fps. **Godot cannot read the phone's temperature state** (checked: no API on this engine), so the probe cannot print it; the control row is the detector.
2. **Why the stress row came out faster than x0.5:** at 120 Hz a frame lasts a whole number of screen refreshes — 8.3, 16.7 or 25 ms. A phone whose real cost sits near 16.7 flips frames between 16.7 and 25 on tiny changes (a throttle step), so near the edge a row's average jumps by several ms, not in proportion to its cost. With the phone hot, rows 7–9 all sat on that edge; their order says nothing.
3. **Nothing was left switched on** (the Mac, Compatibility): every row starts from the shipped look and re-applies all of it; a frozen frame at bar 9 draws the pillars as 7 draw calls / ~21,800 of the frame's ~45,600 triangles, and after every rebuild (1 → 0 → 0.5 → 1 → 0 → 1) the lap holds the same 63 pillar nodes and draws the same 7.5 pillar meshes per frame; the control row matched the first "as is" to 0.0–0.1 ms on two runs.
4. **The rebuild is a real hitch, but it was not the cause:** switching to x0.5 rebuilds every pillar strip — 56–94 ms on the Mac, likely a few hundred on the phone — in one frame. It was mostly left out already, but the 0.7 s settle was counted in game time, which that long frame itself ate. Single 60–120 ms frames move an 8-second average by ~0.1 ms; they explain the "worst" column, not +4 ms.
5. **Background work did overlap the first rows on the phone:** while playing, the bot validates its own path through laps 0 and 1 at 6 ms a frame (on the Mac ~430–500 frames, done inside the warm-up; on the phone's slower CPU it ran on into "as is" and the next rows). It may have made the first rows look heavier than they are.

**The probe now (`prototype/probe.gd`, `tools/autoplay.gd` `paths_ready()`):** waits for the background work before the warm-up (ceiling 60 s, then carries on and says so; Mac: 5 s) and counts measured frames that still had some (**bg**, should be 0); the settle is 0.7 s of wall time after the switch; the **switch** column gives each setup change's own time in ms; the **last row is "as is (control)"** and the table ends with **`WARNING: … NOT reliable`** when it differs from the first "as is" by more than 0.5 ms (or a "control: … can be compared" line); the header ends with **the screen's refresh rate** (`DisplayServer.screen_get_refresh_rate()`). Checked on the Mac: two clean runs (control +0.1 / −0.0 ms), and one in which the Mac's own screen jumped from 120 to 144 Hz mid-run — **the warning fired** (−1.4 ms). An engine draw-call column was tried and dropped: on the Mac it froze when the screen changed rate.

**60 or 120 Hz on the app: 120 (ProMotion).** The exported `TheLastGame-Info.plist` has `CADisableMinimumFrameDurationOnPhone = true` (Godot's iOS template sets it), and "all post off" made 500 frames in 7.8 s = 64 fps, impossible on a 60 Hz screen. The next table's header prints the rate to confirm. **What it means for 16.7:** it is NOT "60 fps with time to spare". It means each frame needs MORE than 8.3 ms, so every frame is shown for two refreshes: the real cost is anywhere between 8.4 and 16.7 ms, and the rows at 16.7 cannot be told apart by their average (use the cpu and worst columns). Above 16.7 (20.6) some frames need more than 16.7 and are shown for three refreshes (25 ms): real stutter below 60. Also: wherever the frame is cheap (menu, TAP TO START, light scenes) the app runs at 120 fps — twice the work and heat for what Milko then sees in the run. **Proposal, not done (a project setting, Milko's call):** cap the app at 60 (`Engine.max_fps = 60` or turn the ProMotion key off), which makes the probe's rows comparable and the phone cooler; to be checked on the phone that it caps.

**NEXT:** Milko says when to re-export; then the probe again on the phone, ideally starting cool (the phone off the charger, the app freshly opened), and the whole table including cpu, switch, bg and the control line.

### 2026-10-05 — STEP 3 BRIEF 1, SECTION 1: the probe and a look switch inside the app: one commit, cable app re-exported, STOP

Milko said to start brief 1 now (step 2 waits only on Apple). Section 1 only.

1. **The probe from inside the app (debug builds only).** On TAP TO START, **hold a finger on the frame readout (the small grey line, top right) for 0.7 s** → the bot plays bars 9-12 of lap 0 once per setup (~2 minutes, sound on), the table is drawn on screen and **written to `blackbox.log`** (Files app), then **a tap goes back to the menu** with the lives override and saving put back (the bot's distance is never recorded as a best). The press area is the readout's box from the screen's top edge to 40 px below it (`FrameMeter.hot_rect`). Gated on `OS.is_debug_build()` as well as the readout, so a release with `UNLOCK_ALL` on still never has it — which also means **the web build (exported release) does not have the gesture; it keeps `?probe=1`.** While a bot plays, the invisible pause button no longer pauses (it could stall the probe).
2. **The look switch: `prototype/looks.gd`.** A variant is a small set of overrides (`tonemap/glow/vignette/grain/msaa`, `scale`, `pillars`, `slab`) on the shipped look; ONE function, `Looks.apply(scene, extra)`, applies shipped → the current variant → `extra` (a probe setup, or the web's URL switches, which now go through it too). The probe measures on top of the current variant and names it in its header. **A short tap on the readout on TAP TO START = the next variant**; the readout shows `look: <name>`. One entry for now, `today`; sections 2, 3 and 5 add theirs. The choice lasts until the app is closed.
3. **The probe's rows now:** `as is · grain off · glow ON · MSAA off · all post off · no pillars · pillars x0.5 · thin slab (2) · 3D x1.0 (stress)`, columns `avg ms · worst · cpu · frames · deaths`. **`pillars x0.5` is a real half now** (601 → 275 pillars, 17+12 → 8+7 in view at the start): every band and side keeps that share, decided after each pillar's random draws so the kept ones stand where they always stand, and every built strip is rebuilt (43 ms for all of them on the Mac; outside the measured frames). The old "half the pillars" only dropped the far band. New laps keep the density (`Field.pillar_density`).
4. **Two additions beyond the brief, and why:** the phone caps at 60 fps, so a phone with time to spare reads ~16.7 on EVERY row and the table cannot say how much is spare — the question section 1 exists to answer. So: a **cpu** column (the readout's uncapped cpu: scripts + frame setup), and a **stress row, `3D x1.0`**: the 3D at full resolution, 1.78× the pixels of the app's 0.75. If it still holds ~16.7, the GPU has at least ~44 % to spare; if not, its excess over 16.7 says roughly what the pixels cost. (`scale` is a look key; `?scale=X` goes through it.)
5. **Checked on the Mac** (Compatibility, a scratch test driving real touch events: a tap, then a 0.9 s hold, then the tap after the table): the tap left the run on TAP TO START and logged `look today`; the hold attached the bot and the probe; 9 rows, 0 deaths, the table in the black box; the tap went to the menu with `LIVES_OVERRIDE` −1 and saving back as it was. 0 script errors. The Mac's own rows mean nothing (its display caps it at 8.3 / 6.9 ms). **`frame_probe endless=1 bars=13`: 6.90 ms avg before, 6.90 after** (worst 11.7 → 13.3, noise). No side-by-side for this section: no pixel of the world changed; the baseline is the scouting shot (`docs/screenshots/b-bar11-vs-concept.png`, 36 % ≤ 12/255).
6. **Re-exported** the cable app to `../the-last-game-build/ios/` (pck 17.4 MB; `project.pbxproj` identical to the one on disk, so nothing of Milko's Xcode setup was lost); `xcodebuild … CODE_SIGNING_ALLOWED=NO build` → BUILD SUCCEEDED.

**STOP (the brief's).** Milko: ▶ Run from Xcode with the phone on the cable, hold the readout on TAP TO START, screenshot the table, send it to Cowork. The numbers decide how much sections 3–5 may spend. Section 2 waits for that.

### 2026-10-04 (late) — STEP 3 SCOUTED, BRIEF 1 WRITTEN, NOT STARTED: no code changed

**The scouting report (read-only, Code, 2026-10-04):** the monoliths read flat and dark for four measured reasons, the models being the smallest. (1) **The camera cannot see tall things:** pitch 54°, FOV 55° — even the frame's top corners look 18° below the horizon, so nothing above eye height (~21 units over the field) is ever on screen; the far band's tops (up to +48) are always cut off, and ~62 % of the near band (`BANDS`, `monoliths.gd:32`, feet at −22) top out below the floor. (2) **Too dark:** a fresh Compatibility web shot (the 09-29 build = today's look on Compatibility, headless Chromium on the M3's GPU, 2556 × 1179, bar 11, glow off) has **36 % of the frame at 12/255 or darker, 61 % on the left**; the concept's darkest tenth is ~21. Near-black band tints (`palette.gd:51-53`) × the bake, plus the height fog toward `BG_BOTTOM`. (3) **Carvings on the +x and −z faces only, light baked from +x** (`tools/blender/pillars.py:126,139,172`): screen-left pillars show a blank shadow side — median 5/255 against 42 on the right. (4) One 2048 atlas for seven pieces, stretched up to ~9×, then flattened on purpose (`PILLAR_FLATTEN`). Frame-time headroom on the app is **unknown**: 60 fps caps it, and `?probe=1` is web-only.

**`STEP_3_BRIEF_1_WORLD.md` (repo root, written 2026-10-04 by Cowork from that report) — NOT STARTED.** It replaces the look plan's "stage C" (which lived only in Cowork's `claude/LOOK_PLAN.md`, never in the repo). Five sections, one commit each, cheapest first: (1) the probe and a look switch inside the app, debug only; (2) values — no black in the world; (3) placement — upright, fewer, tops in the frame; (4) the bake — every face carved, no black shadow side, no 9× stretch; (5) a camera TEST, not a decision. No gameplay change, no glow, no full-screen see-through layer, no extra draw calls; `frame_probe` before/after and `c<section>-bar1/bar11-vs-concept.png` per section. **Roadmap order:** step 3 starts when step 2's "done when" is met (TestFlight + a full run at 60 fps) — unless Milko says to start brief 1 earlier.

### ASKED FOR BUT NOT DONE (2026-10-06, the current list)

- **Step 2, TestFlight — waiting on Apple's approval of the paid team.** Then: the paid team's Team ID into the iOS preset; the Release signing fix (2026-10-04 entry below); **confirm the final bundle ID with Milko before the first upload (hard rule 8)**; Archive → upload → install from TestFlight → a full run at 60 fps = step 2 done.
- **Free signing on the cable app expires 2026-10-10:** ▶ Run again from Xcode if TestFlight is not there by then.
- **Step 3, brief 1 (the world):** `STEP_3_BRIEF_1_WORLD.md` — sections 1 and 2 done (**"deep fog" shipped**, `b335823`; "today" reachable until section 3 is judged). **Section 3 built 2026-10-21 (`4a350b9`), waiting for the phone; section 4 rewritten as `STEP_3_BRIEF_1_SECTION_4_KIT.md`.** The 60 fps cap + the probe uncapped + the slow count built (`eb40a7d`), **waiting for the phone** (START HERE). Next: section 3, 4, 5. At its end: the brief moves to `docs/briefs/done/` and a paragraph goes into `docs/ROADMAP.md` step 3 (the brief's "At the end").
- **The count-in's memory:** fixed (`9b7ab55`), waiting for the phone's `mem` reading (START HERE step 5).
- **Milko's own uncommitted edit to `CLAUDE.md`** (the repo map: `fuffens_endless.ogg` → `.wav`) is still in the working tree, not committed by Code (it is his).
- **Step 3, brief 2 (the character: model v2, one tail, the walk): not written.** Open for Milko: where the model comes from (Higgsfield image-to-3D + Blender cleanup, or built in Blender by script); what exactly is wrong with the walk on the phone; whether v2 keeps today's footprint (`PLAYER_HALF_W` 0.83, `rules.gd:252` — changing it changes the hit box, the validator and the verdicts). Code's recommendation: keep the procedural legs (the no-slide step cycle) and replace the body. Brief 5 §6, the tail sway, waits for this model (today's has two prongs).
- **The menu's old buildings** (`menu.gd:107`, the image-to-3D `building_*_hi`, a different stone from the run's kit): roadmap step 4, per brief 1.
- **The UI pass backlog** (further down, 2026-09-22): roadmap step 4.
- Older open calls stay where they are: "Open, Milko's calls" and "Not to be started without him saying so", further down.

### 2026-10-04 (later) — THE CABLE APP'S ON-PHONE CHECKS: Milko's test, no code changed: one commit (this README)

Milko's test of the native app (cable build `se.karrot.thelastgame.dev`, Compatibility renderer):

1. **Frame time during an actual run: 16.7 ms** — 60 fps in play, not just at TAP TO START (16.5 there). This is the "60 fps" half of step 2's "done when", on the cable build; it still has to be seen on the TestFlight install.
2. **Leaderboard (Talo, native): works.** The first real test of `HTTPRequest` (`_transport_native` in `autoload/talo.gd`) since the 2D game — passed.
3. **Vibration: works.**
4. **Both landscape sides: fine.**
5. **Dynamic Island: nothing hidden, on both landscape sides** (Milko's follow-up check, same day). Nothing in the code reads the safe area, and none is needed for now: no UI sits under the Island on this phone. No fix.
6. **`blackbox.log`: visible in the Files app** (On My iPhone → The Last Game). The preset's `user_data/accessible_from_files_app` does its job; nothing to fix.

### 2026-10-04 (night) — THE FIRST NATIVE RUN, AND THE APP MOVED TO COMPATIBILITY: four commits, re-exported, PHONE ACCEPTED

**What the phone showed (Mobile renderer on Metal, the project's default, never tuned):** first launch: load 85.1 s, of which prewarm 76.9 s (51 items, 93 frames), the phone hot; in the run frame 46.8 ms avg / 63.4 worst but cpu 7.6 / 11.1, so GPU-bound at ~21 fps; sound lagging with the frames; mem 137 MB; 3D 0.75 of 2556 × 1179; the grain heavy static over everything, the loading screen too. Second launch from the home screen (no cable): prewarm 1.2 s (51 items, 76 frames), 16.7 ms at TAP TO START, 25.1 avg / 150 worst in the run, the grain still there. Milko: otherwise the game seems fine.

1. **Compatibility on the app (`8b9fb80`):** Godot 4.7 supports it on iOS — the setting offers `gl_compatibility/driver.ios = opengl3`, and the iOS engine library contains `RasterizerGLES3` and the `EAGLContext` path (OpenGL ES 3.0: deprecated by Apple since iOS 12, still shipped, accepted by the App Store — a long-term risk, not a blocker). `project.godot`: `renderer/rendering_method.mobile="gl_compatibility"` — iOS and, later, Android. Desktop (the Mac's tools) keeps Mobile; the web was already Compatibility through its `.web` override. No code branches on the renderer.
2. **The grain (`e479ad4`):** cause measured on the Mac (black screen + the finishing layer): **Mobile with `hdr_2d` blends 2D in LINEAR light; Compatibility ignores `hdr_2d` and blends in screen brightness.** A 128 grey reads 55 on Mobile, 126 on Compatibility; the brightest grain speck is ~38 of 255 on screen on Mobile and 5 on Compatibility — 7× brighter on dark areas. `finish.gd`: the grain is drawn only where 2D blends the way it was tuned (Compatibility, or `hdr_2d` off); measured after: 0 on Mobile, 5 on Compatibility (unchanged). The vignette blends the same way, so it reads a little weaker on Mobile — irrelevant now the app is Compatibility.
3. **Why the prewarm took 76.9 s (no code change):** prewarm draws one material per frame; 93 frames in 76.9 s is ~0.8 s a frame. On Mobile/Metal, the first draw of a material compiles its shader all the way to Metal GPU pipelines (several variants each), and on a first launch nothing is cached; the CPU compiling flat out for 77 s is the heat. Godot keeps the compiled shaders on disk, so the second launch's prewarm was 1.2 s: **first-launch only** (again after a build that changes a shader, or after deleting the app). On Compatibility the phone's OpenGL driver compiles each shader at first draw, as on the web (the web's load was 2.2 s); not measured on the app yet.
4. **The renderer in every reading (`fd9857d`):** `BlackBox.renderer_name()` — `compat opengl3` or `mobile metal` — ends the frame meter's yellow load line and every session's first black box line (web and native). It lives in `blackbox.gd` because `BeatClock` preloads the black box and a call into `FrameMeter` would make a loop. Checked on the Mac under both renderers; a 4-bar `frame_probe` run on Compatibility: 0 script errors, deaths 0.

**Re-exported** from `fd9857d` to `../the-last-game-build/ios/` (pck 17.4 MB; `rendering_method.mobile` is in it). Before overwriting, Milko's Xcode project was compared with a fresh export: the same 64 build settings (two differ only in Xcode's formatting), so nothing was lost. `xcodebuild … CODE_SIGNING_ALLOWED=NO build` → **BUILD SUCCEEDED**. Team and bundle ID come from the preset.

**Milko's verdict on the look (2026-10-04):** "still not happy with the graphics overall, it needs a lot of update; you get tired of the graphics pretty quick." That is roadmap **step 3 (Look, round 3)**, which waits for step 2's "done when" (TestFlight + a full run at 60 fps). The screenshots were the Mobile renderer — greyer and blockier than the tuned build — so the look is judged again on the Compatibility app first.

**The phone, on Compatibility (Milko, 01:24; `docs/` has no copy of the screenshot, the numbers are from it):** the load line ends **`compat opengl3`**. At TAP TO START: **frame 16.5 avg / 23.8 worst, cpu 0.8 / 4.9**, mem 103 MB (137 on Mobile), tex etc2 astc; page 0.5 s, tap 0.03 s, **load 1.2 s** [validate 0.0 (lap 0 shipped), **prewarm 1.0 (51 items, 69 frames)**]; 3D 0.75 of 2556 × 1179. **The grain is gone.** Milko: "everything looks great, all the numbers are back to normal and the game starts right away." Against the Mobile run: load 85.1 → 1.2 s, frame 46.8 → 16.5 ms. Whether that 1.2 s was a first launch after the reinstall is not reported; Compatibility keeps no shader cache of its own, so a cold launch should be close.

**NEXT:**
- **When Apple approves the paid team (Milko):** the TestFlight step — the paid team's Team ID into the preset (check whether Apple kept `36S75NUDV8`), the Release signing fix (2026-10-04 entry below), **confirm the final bundle ID with Milko before the first upload (hard rule 8; weigh the Personal Team profile for `se.karrot.thelastgame`, same entry)**, then Product → Archive → upload → install from TestFlight → a full run at 60 fps = step 2 done.
- ✓ **The on-phone checks, reported 2026-10-04** (the entry just below): a run at 16.7 ms ✓, the leaderboard (native Talo) ✓, vibration ✓, both landscape sides ✓, `blackbox.log` in the Files app ✓, the Dynamic Island hides nothing on either landscape side ✓. **All the cable app's checks are done.**
- **Free signing expires 2026-10-10:** ▶ Run again from Xcode to renew it, if TestFlight is not there by then.
- **Step 3 (look):** waits for step 2. Milko writes down what tires him about the look on the Compatibility app, for the brief.

### 2026-10-04 — THE APP RUNS ON THE iPHONE: KARROT bundle IDs, the Team ID in the preset: one commit

1. **Milko did the Xcode clicks A–F; the app runs on his iPhone** (signed by the free Personal Team, profile valid to 2026-10-10 — after that, ▶ Run again). The on-phone checks below are not reported yet.
2. **KARROT (`0e365cc`):** Milko changed the bundle ID in Xcode to **`se.karrot.thelastgame.dev`** (cable builds); the planned final ID is **`se.karrot.thelastgame`** (the studio KARROT replaces `se.badingo`). The iOS preset, hard rule 8 in `CLAUDE.md`, the roadmap rule and the release checklist all say so now.
3. **Team ID `36S75NUDV8` is in the preset** (read from the exported project's `DEVELOPMENT_TEAM`). It is the **free Personal Team**: its signing certificate's OU and all its profiles carry it, and the profiles expire after 7 days (a paid team's last a year). **Proved: a fresh export to a scratch folder comes out with this team and `se.karrot.thelastgame.dev` — a re-export needs no clicks.** (It replaces the Xcode project, so nothing done by hand in Xcode survives one.) The paid team may get a different ID: check it on approval.
4. **Fact to weigh before the first upload (hard rule 8):** the Mac holds a Personal Team profile for **`se.karrot.thelastgame` — the final ID, not `.dev`** — created 2026-10-04 at about 00:30, so the ID was briefly set without `.dev` in Xcode. That is the registration the `.dev` ID was meant to avoid (a free team holding the final ID). Whether it gets in the paid team's way is not known; if App Store Connect refuses the ID at the TestFlight step, that is why.

**FIX AT THE TESTFLIGHT STEP — the Release config's signing conflict (not fixed, on purpose):** Xcode shows "conflicting provisioning settings" on the Release config. Cause: Release has `CODE_SIGN_STYLE = Automatic` but `CODE_SIGN_IDENTITY = "Apple Distribution"` set manually (`project.pbxproj`, the target's and the project's Release blocks). **It comes from Godot's iOS export template, not from Milko's clicks** — the scratch export has it too, and the 4.7 preset has no option for it — so every re-export brings it back. Debug (the cable builds) is unaffected. A Personal Team cannot hold a distribution certificate anyway, so it only matters with the paid team. The likely fix: Release's identity → `Apple Development` (automatic signing picks the distribution certificate itself when archiving), applied after every export (a line in the export step), then Product → Archive with the paid team.

**NEXT:**
- **Milko, on the phone (the app):** a normal run (the frame readout vs 16.7), the leaderboard (native Talo — the first real test of `HTTPRequest` since the 2D game), sound and haptics, both landscape sides, whether the Dynamic Island covers any UI (nothing in the code reads the safe area), and `blackbox.log` in the Files app (On My iPhone → The Last Game). Xcode's console shows the `BB` lines on the cable (⇧⌘C).
- **On approval:** the paid team's ID into the preset, the Release signing fix above, confirm the final bundle ID with Milko (hard rule 8, and item 4 above), then TestFlight.

### 2026-09-29 (afternoon) — ROADMAP STEP 2 BEGINS: the iOS preset, the native audit, the Xcode project: three commits, exported, WAITING FOR MILKO'S CLICKS

1. **What this Mac has (read-only):** Xcode 26.6 (17F113), command line tools pointing at it (`xcode-select -p` = `/Applications/Xcode.app/Contents/Developer`), first-launch setup done, iOS 26.5 SDK; Godot 4.7.1's `ios.zip` template; 568 GB free. **Nothing missing.** No signing identity yet (`security find-identity`: 0) — it appears when Milko signs into Xcode.
2. **The iOS preset (`6ec4bf9`):** `export_presets.cfg` preset.1 "iOS": Xcode project only, the web preset's filters, **bundle ID `se.badingo.thelastgame.dev`** (Milko's call: a free personal team that registers an ID can block the paid team from it; the final `se.badingo.thelastgame` stays clean — one line to change on approval), **Team ID `PICKINXCODE`** (a placeholder: Godot refuses to export without one; Milko picks his team in Xcode, and his real ID goes into the preset after), `user://` visible in the Files app. Project-wide: `config/name` "The Last Game" (the home-screen name; the web page title follows; the Mac's user folder is the same on a case-insensitive disk), orientation sensor landscape (both sides). Icon: Godot's logo (a placeholder).
3. **The native audit (`38e7753`):** every `JavaScriptBridge` call is behind `OS.has_feature("web")` — the dev URL switches (none on native: the app opens into the menu), the page clock, `window.pr_*`, the heap readout, the probe's table, Talo's fetch (native uses `HTTPRequest`, `_transport_native`: **the leaderboard on the app is the first real test of that path since the 2D game**). The `head_include` tricks and `package_web.sh`'s index.js patch are web-shell only: absent from the app, nothing to replace (iOS hides the status bar and the home indicator by default; native audio has no per-seek buffer copy). **The one thing that did nothing on iOS was the black box: it now writes `user://blackbox.log`** (Files app → On My iPhone → The Last Game) and prints every line as `BB …` to the console (Xcode shows it on the cable); a session marker cleared when iOS pauses the app reports a foreground death on the next start, as on the web. Checked natively on the Mac: the file is written. Render scale on the app: 0.75 (the `mobile` feature), as on the web. **The renderer differs:** the web ran Compatibility (WebGL2); the app runs the project's own `mobile` renderer on Metal — the same one the Mac's screenshot tools use, so expect the Mac-screenshot look (e.g. carved monoliths) rather than Safari's.
4. **The Xcode project:** `../the-last-game-build/ios/TheLastGame.xcodeproj` (`godot --headless --path . --export-debug "iOS" ../the-last-game-build/ios/TheLastGame.ipa`; pck 17.4 MB). **Checked: `xcodebuild … -sdk iphoneos CODE_SIGNING_ALLOWED=NO build` → BUILD SUCCEEDED**, the app 115 MB (debug). Info.plist: landscape left/right, display name The Last Game, 0.8.0, iOS 15.0+.

**NEXT (done 2026-10-04 — the app runs; see above):**
- **Milko:** the click-by-click steps below: sign into Xcode, personal team, cable, Developer Mode, Run.
  - **A. Sign in:** Xcode → menu bar **Xcode → Settings… → Accounts** → **+** (bottom left) → **Apple Account** → Continue → sign in. A team "Milko Vasquez (Personal Team)" appears.
  - **B. Open the project:** `! open ../the-last-game-build/ios/TheLastGame.xcodeproj`
  - **C. Team:** left sidebar, the blue **TheLastGame** icon at the top → under TARGETS **TheLastGame** → tab **Signing & Capabilities** → tick **Automatically manage signing** → **Team: Milko Vasquez (Personal Team)**. Bundle Identifier must read `se.badingo.thelastgame.dev`; a red error there → copy its text to Claude.
  - **D. Cable:** plug in, unlock, "Trust This Computer?" → **Trust** + passcode.
  - **E. Developer Mode** (appears only after the phone has met Xcode): iPhone **Settings → Privacy & Security → Developer Mode** → on → **Restart** → unlock → **Turn On** + passcode.
  - **F. Run:** Xcode's top bar, the device next to **TheLastGame** → your iPhone (first time: "Preparing iPhone…", wait) → **▶ Run** (⌘R). First launch fails "Untrusted Developer": iPhone **Settings → General → VPN & Device Management → Developer App → your Apple ID → Trust → Trust**, then **▶ Run** again. Console for the `BB` lines: **View → Debug Area → Activate Console** (⇧⌘C). Free-team signing lasts 7 days; Run again to renew.
  - If a step fails: the exact error text, and which step. Then on the phone: a normal run (the frame readout on the app vs 16.7), the leaderboard (native Talo), sound and haptics, both landscape sides, whether the Dynamic Island covers any UI (nothing in the code reads the safe area; the web build had the same exposure), and `blackbox.log` in the Files app.
- **Then here:** put Milko's real Team ID into the preset (Xcode writes it into the exported project's `DEVELOPMENT_TEAM` once he picks his team), so a re-export needs no clicks.
- **On approval:** bundle ID → `se.badingo.thelastgame`, the paid team's ID, TestFlight.

### 2026-09-29 — ROADMAP STEP 1 CLOSED: the storm fixed, the load cut, the defaults set: six commits, exported, served

**Round 1 (three commits, then the phone):**
1. **The death storm (`2154b2f`).** With no tap (`?autoplay=1`, `?probe=1`) iOS never runs Godot's audio mix, so `AudioServer.get_time_to_next_mix()` is minus the page time; added into `_time_delay` at every start/seek it put the clock ~10 s past every rewind. `_time_delay` is clamped at ≥ 0 (`BeatClock._output_delay()`); the black box writes `delay d (raw r)`. Reproduced on the Mac first: headless Chrome with no tap shows raw −7.8 / −30.5 / −53.3 s, and with the clamp every rewind lands (`0.5s after seek: clock 8.50`). Headless: validator lap 0 deaths=0, the 3-death rewind test and hashes 1–3 identical before/after.
2. **The MP3s out of the pack (`8ffa2cf`).** `*.mp3` in the preset's `exclude_filter`, the `?level=N` switch removed (the only thing in the game that played them), the run scene's default stream gone. On disk they stay: the headless tools' `level=N` and `make_endless_audio.py` (it cuts the WAV from the MP3). `index.pck` 27.75 → 17.43 MB.
3. **gzip in `tools/serve.py` (`861d8b9`)** for `.wasm` / `.pck` / `.js`, made once per file version in memory; `no-store` stays. wasm 39.5 → 10.1 MB, pck 17.4 → 13.7 MB. (No brotli: not in Python's standard library.)

**What the phone said (three sessions over the hotspot, `blackbox.log` from line 1836; every one ended with a clean `pagehide`, no context loss):**
- **The storm is gone.** The 20-death link: 16 deaths (Milko closed the tab), one every 22.8 s at bar 7 — the kill test standing still — and every rewind landed (`seek to 8.0` → `0.5s after: clock 8.49`). The first start read `raw -9.80`, exactly the suspect. The probe: 1 death in 11 seeks.
- **Load, page time, 09-24 → 09-29:** download done 8.5–12.6 s → **0.6–1.8 s** (22.7 MB over the wire instead of 64); first frame 7.3–13.5 → **2.3–4.2 s**; menu up 14.2 → **4.1 s**; run ready (probe) 9.6 → **5.9 s**. One outlier: the kill link's prewarm took 7.3 s (the other two 1.8 and 2.1) — the first load of a fresh build; watch whether it repeats.
- **The probe table (Milko's phone, avg / worst / frames):** all on 19.5 / 23 / 402 · grain off 19.6 / 22 / 400 · glow off 16.9 / 23 / 467 · MSAA off 16.9 / 49 / 459 · all post off 16.7 / 20 / 469 · half the pillars 17.4 / 22 / 450 · thin slab 19.7 / 23 / 399. Honest read: MSAA off and half the pillars saved about as much as glow off, and the last row (all on but the slab) was back at 19.7, so part of the spread may be the phone's own state.
- The normal run from the menu (glow still on then): 16.7 ms in its first heartbeats, 18.0–18.4 later.

**Round 2 (three commits):**
4. **Glow off by default (`6c81f6a`)**, Milko's call from the table; `?glow=1` turns it back on. `FINISH_DEFAULT` in `track_test.gd` is the shipped look; the probe measures against it, so its rows are now `shipped · grain off · glow ON · MSAA off · all post off · half the pillars · thin slab`.
5. **The leaderboard is readable (`90610ef`).** The menu's Overlay is added after the leaderboard screen, so its 60 % dim was drawn OVER every row. The menu draws nothing while the leaderboard is up; the screen dims the world itself, behind its rows; every text is solid (rank and country step back by colour, not transparency). `docs/screenshots/lb-before-dim.png` / `lb-after-solid.png`.
6. **"audio -68241 (-1)" was display only (`9200624`)** — the no-tap mix stall again (the song position + 81 s since the last mix, wrapped around the 144 s loop); the drift follower ignored it (1 ms corrected). The readout now says `audio: no mix (no tap yet)` when the last mix is over 1 s old.

**NEXT:**
- **Milko, on the phone:** `https://172.20.10.2:8443/` — a normal run from the menu (the first frame-time reading with glow off: does it hold ~16.7?), and the leaderboard. If it does not hold, `?probe=1` again: its "shipped" row is now the real default.
- **Step 2:** the Apple Developer Program sign-up (Milko), then Godot iOS export → Xcode → TestFlight.

**The game is ONE ENDLESS RUN** (`PHASE_E_BRIEF_1_ENDLESS.md`): how far can you get. **Stage 1 (the run) is built and accepted. Stage 2 is DONE: the menu passed on the phone, the leaderboard is live-checked against the real Talo API end to end.** 2026-09-23, morning: the foot bug found and fixed, brief 6 sections 1 + 2 built — **phone verdict: feet, shadows and 16.7 ms ACCEPTED.** Afternoon (the second brief, below): the cold-start tap offset, the monolith gap (measured, not reproduced), the pit loophole, brief 6 §3 (fog, Milko's corrected version) and §4 (the stone floor and the thick slab). Exported and served. Everything below is newest first; this section is the whole state, the rest is the detail behind it.

### 2026-09-24 (late) — THE BLACK BOX PHONES HOME, and the boot line: two commits, exported, served, WAITING FOR THE PHONE

**Milko's report that started it:** with the `2cdf3eb` build, `?autoplay=1&kill_bar=6&kill_count=20` and `?probe=1` (private tab) did NOT kill the tab: no reload, no "a problem repeatedly occurred", no red LAST SESSION lines after a reload. Instead they "glitch": the screen jumps all over the place, the character is invisible, the music keeps playing. A normal run from the menu with 6–8 deaths (RETRY, MENU → Start Game, every button) was fine. **Open question: is the glitch the 20 forced rewinds working as designed (a rewind every death, the creature GONE until each respawn), or Mac WebKit's death storm (context lost, the song no longer following seeks, a death every 0.28 s at the respawn point)?** The two builds below exist to answer that from phone data.

**1. The black box phones home (`f667816`).** `tools/serve.py` has `POST /bb?s=<session>`: every line the game's black box records is now ALSO sent with `navigator.sendBeacon` (a beacon is queued by the browser and delivered even while the page is going away) and appended to **`../the-last-game-build/blackbox.log`** with the Mac's clock and a session id — `tail -f ../the-last-game-build/blackbox.log` while the phone plays. localStorage stays as before. New in the record: **`webglcontextlost` / `webglcontextrestored`** on the canvas, uncaught JS errors, the tab going hidden/visible, `pagehide` (a clean exit — its absence after a session is the kill); **every death carries the clock against the song** (`clock 26.32 (local 26.32) heard 25.10 drift -1219 ms (base -837)`: `heard` is where the song really is, `BeatClock.heard_time()`), every preroll and seek too, and **0.5 s and 2 s after every seek** a line from `_process` says whether the song followed (`0.5s after seek: clock 8.42 heard 7.67`, `2.0s after seek: clock 9.92 heard 8.94` — Chrome on the Mac: the reported position lags ~1 s after a seek, then moves); the heartbeat carries the drift and **the window size**, and a `resize WxH` line is written whenever it changes (the rotation question). Every line's time is page time (seconds since the page was opened). Nothing inside a frame callback. **Proof:** headless bot `kill_bar=4 kill_count=3` — three deaths, three rewinds, no script error; layout hash level 1 unchanged (`4db8f95b…`); headless Chrome against the served build: every line reached the log, pagehide included (`/private/tmp/.../scratchpad/bb_test.py`, a 20-line Playwright script: open the link, wait for the deaths, close the page).

**2. The boot line (`db5683e`).** One `boot` line per session from the browser's own clock: the HTML's arrival, `index.js` / `index.wasm` / `index.pck` start–end with bytes over the wire (Resource Timing), the wasm instantiate span (`window.pr_wasm`, a wrapper in the preset's `head_include` around `WebAssembly.instantiate` and `instantiateStreaming` — the shell streams, so download and compile overlap; the compile tail is its end minus the wasm's end), and when Godot's main started; then `first frame painted`, `load music/validate/nodes/prewarm` on the same clock. **The Mac, Chrome, localhost: html 0.04 s · wasm 37.7 MB 0.1–0.3 s · pck 26.5 MB 0.1–0.3 s · instantiate 0.1–0.3 s · engine main 0.4 s · first frame 1.5 s · prewarm 1.6 s.** The phone's line is what section 2's table is built from; **no cut is made yet.** (One thing to know before reading it: the phone is on the Mac's hotspot link, `172.20.10.x`, and the server sends the 37.7 MB wasm and the 26.5 MB pck uncompressed.)

**3. The rotation question, what the code says (the phone's `win` will settle it):** `FrameMeter.load_info` ("3D 0.75 of 1179 x 2085") is a string built ONCE, in `_apply_render_scale()` at the run's load, from `DisplayServer.window_get_size()` at that moment. 1179 × 2085 is the phone in portrait with Safari's bars (1179 × 2556 minus 471 px). The canvas itself follows the browser window (`canvas_resize_policy=2`, adaptive, plus the resize kick in `head_include`), and `scaling_3d_scale` is a fraction of whatever the viewport is — so after a rotation the 3D renders at the new size and only the label is stale. What the number says is that **the run loaded while Safari reported portrait** (the phone was in portrait at that moment, or iOS had not yet reported the rotation). The heartbeat's `win WxH` and the `resize` lines now show the live size every 2 s; a run that keeps `win 1179x2085` while the phone is in landscape would be a real bug, a `resize 2556x1179` line after rotation is the label being stale and nothing else.

**4. WHAT THE PHONE SAID (22:30–22:34, three sessions in `../the-last-game-build/blackbox.log`, all three ended with a clean `pagehide` — no kill, no context lost, no JS error):**

- **The glitch is the death storm, not the rewinds working as designed.** `?autoplay=1&kill_bar=6&kill_count=20`: the first death (a gate, bar 1) at page 20.5 s, then **198 deaths in 55 s, one every 0.28 s, all `back_edge` at the respawn point** (`z 10.2`). Every rewind's `seek to 8.0` is followed on the same frame by a death line saying `clock 17.83`, then `18.11`, `18.40`…: **the clock never goes back** — it lands `target + (page time − ~11 s)` — so the window's back edge is 10 s of song past the respawn point and the bot dies where it lands, forever. The song itself DID seek (from the `heard` values: 7.8 after the preroll to 7.75, 96.9 after the one to 96.83). `?probe=1` (267 deaths): identical, from its very first `seek to 30.9 (restart)` → `clock 35.10` on the same frame.
- **The run from the menu is CORRECT:** `seek to 8.0` → `0.5s after: clock 8.45, heard 7.59` → `2.0s after: clock 9.94, heard 8.97`; five real deaths (fall ×4, orbiter), every rewind landed. Its drift base is −900 ms (the phone's known constant); the two broken runs show **+42 ms** — a different audio clock from the start.
- **So the offset is in the clock, per start/seek, only in runs that open straight into the run with no tap** (`?autoplay=1`, `?probe=1`). The suspect: `_time_delay = get_time_to_next_mix() + get_output_latency()`, added at every `start()`/`seek()` — if the audio server's mix never ran (iOS keeps the AudioContext suspended until a gesture; the samples play, the mix loop does not), `get_time_to_next_mix()` is a large NEGATIVE number that grows with page time, and that is exactly the shape measured. **`ce9884b` writes those raw numbers on every clock line** (`mix -a/+b lat c delay d pos e`) and a `start at` line; the 20-death link once more on the phone proves or disproves it. **The fix candidate, not made:** clamp `_time_delay` to ≥ 0 (a negative latency is nonsense by construction) — one line in `beat_clock.gd`; the normal run's delay is sane, so it changes nothing there.
- **And the original tab kill fits:** before `452253c` every seek copied the 58 MB song buffer; the storm seeks 3.5 times a second; 200 MB/s of transient buffers is the memory kill "at the first rewind", in exactly the two links that storm and never in a run from the menu. The shared buffer removed the kill; the storm remained; now it is measured.
- **Rotation: answered.** The page loaded in portrait (`inner 393x695`, window `1179x2085`); at 16.7 s a `resize 2556x849` line — the render follows the rotation, only the label was stale. 849 (not 1179) = Safari's bars stay visible in landscape in the browser; the home-screen app (`standalone`) runs at 2556x1179.

**5. Loading, the phone's own numbers (section 2 of the brief; three sessions, hotspot link):**

| Step | 20-death run | probe | menu run (home-screen app) |
|---|---|---|---|
| HTML | 0.07 s | 0.04 s | 0.07 s |
| `index.wasm` 37.7 MB (raw) | 0.4–10.6 s | 0.3–6.3 s | 0.3–12.6 s |
| `index.pck` 26.5 MB (raw), in parallel | 0.4–8.5 s | 0.3–5.7 s | 0.3–12.0 s |
| wasm compile (streamed) | ends with the download | same | same |
| engine main | 10.7 s | ~6.4 s | ~12.7 s |
| first frame painted | 11.7 s | 7.3 s | 13.5 s |
| menu built | – | – | 1.0 s |
| tap → scene + music + validate | – | – | 0.2 s |
| nodes | 0.3 s | 0.3 s | 0.3 s |
| prewarm (51 items, textures + shaders) | 1.9 s | 1.9 s | 1.8 s |
| **run ready** | **14.0 s** | **9.6 s** | **18.7 s** (menu at 14.2) |

The Mac, same files from localhost: everything before "first frame" is 1.5 s. **The download is 6–12 s of the 10–15** (64 MB at 5–10 MB/s on the hotspot; the server sends both files raw and `no-store`); everything after it is a steady 3.3 s (engine 1.0 + nodes 0.3 + prewarm 1.9), plus the menu's 1.0 s. Song decode does not appear as a step: the song ships as QOA (`compress/mode=2`, ~6 MB) and becomes the 58 MB Web Audio buffer inside the shell at first play. **Suggested cuts, NOT made:** (1) serve compressed — `index.wasm` gzip 9.6 MB / brotli 7.5 MB (from 37.7), `index.pck` 22.7 MB (barely: its content is already compressed) → the wasm's 10 s becomes ~2 s; any real host (itch, a CDN) does this by default, so this is mostly a dev-loop cost; (2) drop the three tempo MP3s from the pack (10.3 MB of the 26.5; only `?level=N` uses them) → the pck's 8 s becomes ~5 s; (3) let the browser cache the wasm in production (`no-store` is the dev rule); (4) the after-download 3.3 s is the real floor — prewarm 1.9 s could overlap the menu, later.

**Milko, on the phone, next (the served build is `ce9884b`, exported 22:45): `https://172.20.10.2:8443/?autoplay=1&kill_bar=6&kill_count=20` once more, close the tab after the storm; the `start at` line and the first death's `delay` number decide it.** The earlier three links, for the record:
- `https://172.20.10.2:8443/?autoplay=1&kill_bar=6&kill_count=20` — let it glitch (or die), then close the tab.
- `https://172.20.10.2:8443/?probe=1` — the same.
- A normal run from the menu with a few deaths, for the comparison — `https://172.20.10.2:8443/`.
Then the next session reads `../the-last-game-build/blackbox.log` (each phone session is a block under `--- session from 172.20.10.1`) and answers: the glitch's nature (death cadence and causes; `heard` after each seek; any `WEBGL CONTEXT LOST`), the loading table (section 2), the rotation (`win`).

### 2026-09-23 (evening) — two engineering jobs, no visual change

**1. The 2D game is out of the way** (tag `archive/2d-game` on `b5c54dd` holds it). `run/main_scene` is `prototype/menu.tscn` for every start; the `.phase_r` override is gone. A dependency scan (roots: `menu.tscn`, the autoloads, `tools/`, the export preset; followed by `res://` path and by `class_name`, plus a hand check of the paths built at runtime — the lod models, the tempo MP3s, the model sources the decimator reads) found 124 reachable files and these not: `entities/` (22 files), `main.gd/.tscn`, `levels.json`, four 2D textures, `tools/check_levels.py`, `autoload/iso.gd` — all deleted, with the `Iso` autoload line, the dead `move_dir()` in `ui/ui.gd` that was its last caller, and the 2D `"Web"` export preset (`"Web (Phase R)"` is now `preset.0` and `tools/package_web.sh`'s default; its `levels.json` freshness branch is gone). `autoload/profile.gd` STAYS: the menu's nickname is `Profile`. The finished briefs moved to `docs/briefs/done/` (PHASE_R + addenda, PHASE_A 1–5); `CLAUDE.md` follows. **Proof:** `index.pck` 22 853 544 → **20 243 864 bytes**, no 2D path left in it; layout hashes 1–6 identical to the morning baseline; `tools/talo_check.gd` **13 of 13 PASS** (the deleted entry showed gone after 585 s — Talo's 600 s listing cache). One thing the check caught on the way: last night's guest-profile guard returned from `_sync_profile` before `Progress.unpost_best()`, so a tool's sign-out left the best marked posted (step 12 FAIL); the guard now covers the profile NAME only — its own commit.

**2. The bots jump pits** (`tools/autoplay.gd`, `_jump_if_pit`). Both bots look ahead along their own velocity for the next `Field.floor_at` gap, and when a one-tile pit lies there they launch the player's real `jump()` timed from the real constants (airtime 2·JUMP_VELOCITY/GRAVITY = 0.674 s × the bot's speed = a 5.8-unit reach at band 1), so the pit sits centred in the jump. Only pits: the trigger is the floor, never a hazard; the look-ahead stops at the field's side and the built course, which are not pits. A pit the jump cannot clear with 0.3 units to spare on both sides is reported as a LAYOUT PROBLEM, not worked around. **Acceptance: level 1 `deaths=0` (1 jump), endless laps 0–2 `deaths=0` (5 jumps); narrowest landing margin 1.90 units, narrowest take-off 1.00.** No LAYOUT PROBLEM anywhere in laps 0–2: every pit the bots met was one tile and clearable. (The first version reported five, all "gap ∞": its look-ahead stopped one jump from the player, so a pit first seen 5 units out had no far edge inside the scan. It now looks a further jump past a near edge; the reports went, the numbers did not move.)

### 2026-09-23 (night) — LOOK PASS v2, from "2005" toward the concept: seven commits, exported, served

Every look screenshot now comes from **`tools/web_shot.py`**: the SERVED web build in headless Chromium at the iPhone's size (852×393 CSS px at 3× = 2556×1179), the real run driven by `?autoplay=1`, a PNG at a given bar (the game publishes `window.pr_bar` four times a second in dev builds). Renderer: ANGLE Metal on the M3 — a real GPU, not software. **Honest limit:** it renders like the Mac's own renderer (carved monoliths where the phone showed flat slabs); Playwright's WebKit loses its WebGL context headless (black). The phone stays the judge.

1. **Monoliths on the web** (`8be42b3`) — reasoned, not reproduced: a uniformly grey slab means the derivative-based facet normal and the world-position noise collapsed to constants, and NaN normals are what makes one vanish; both happen when the fragment stage runs an unqualified varying at half precision (0.5 units coarse at z 700+), which iOS does and the M3 never. Every world varying is `highp` now and the facet normal comes from a camera-relative position. `?detail=0` / `?detail=2` for the phone to rule the mesh swap in or out. (Then section 3 replaced the carved monoliths in the run anyway.)
2. **The background like the concept** (`a7ac3a9`): `monoliths.gd` rewritten — three bands per side per 64-unit strip, each band ONE MultiMesh of the measured 108-triangle hull of the tall model (no carvings; a silhouette cannot show one), near ones dark (`NEAR_PILLAR #141a20`, gap 2–9), mid (`#222a34`), far (`#2f3744`, gap 24–46, a skyline with its own long fade). The far huge ones and the rig's silhouette boxes are gone. In view 25/28 where it was 8/7. **Bar 11: triangles 107 888 → 62 936, draw calls 382 → 369.**
3. **Brightness order and the floor** (`6483d87`): seams thinner and softer (no more graph paper), ±9 % per-tile value with a slight hue shift, the bevel a highlight toward the light and 40 % of that as shade away from it, sheen 0.09. Fog lightest, floor brightest in the play area, near pillars darkest.
4. **Hazards as matte clay** (`a9001b2`, brief 6 §6): live wash 75 → 45 %, armed 55 → 35 %, roughness 0.95 / specular 0.12 on the clay, 0.5 / 0.4 on the orbs; the live rim 1.0 → 1.3 so live still reads first.
5. **The finishing layer** (`2e2132b`, brief 6 §7–8): ACES tonemapping (AgX greyed the magenta and cyan — picked with web shots), glow only on emissives (threshold 0.82), a 25 % vignette, 2 % grain, MSAA 2x — `prototype/finish.gd` + `apply_finish()` in the run scene. **Switches for the phone: `?tonemap=0|aces|agx`, `?glow=0`, `?vignette=0`, `?grain=0`, `?msaa=0`.** If over 16.7 ms on the phone the cut order is grain → glow → MSAA. The menu scene has none of this yet (its own environment).

**Hand-off:** `docs/screenshots/w-bar1-vs-concept.png`, `w-bar11-vs-concept.png` (web build, real run), the singles `w-bar1.png` / `w-bar11.png`. Exported and served on 8443; `index.pck` 20 248 232 bytes.

**What still does not match the concept:** the pillars are boxy hulls, not carved stone (a bake from our own models is the next brief); the hero has no warm rim (§5); the floor's stone grain is noise, not relief; the far fog is one gradient, no volume.

### 2026-09-24 — PART 1 (back to 16.7) and STAGE B (baked stone with Blender): nine commits, exported, served

**Part 1a, `?probe=1` (`0236868`):** the on-phone benchmark. The bot plays bars 9–12 of lap 0, the clock seeks back, the same bars play with the next setup — all on · grain off · glow off · MSAA off · all post off · half the pillars · thin slab — and a table of avg / worst / frames / deaths per setup ends it on screen. On the Mac every row is vsync-capped at 16.7; **the phone's table is what sets the defaults** (waiting on it).

**Part 1b, the death spike (`578945b`):** found in the shipped shell. With `thread_support=false` Godot plays every stream as a Web Audio sample, and `Sample.getAudioBuffer()` returns `_duplicateAudioBuffer()` — every start (play, seek, unpause) copies the whole 165-s buffer, 35–60 ms here, 75 on the phone, whatever the codec (proved with Vorbis, 100 ms Ogg pages, QOA, a spare player). So `BeatClock.preroll()` at death seeks the muted song to the rewind time minus the freeze, in the freeze's first frame where nothing moves, and the rewind only unmutes: **rewind frame 68–104 ms → 10 ms.** A quarter-second of silence at death is the audible change. The track is a QOA-compressed WAV now (sample-exact loop; +3.2 MB).

**Stage B — baked stone, everything under `tools/blender/` (headless, `bake_all.sh` regenerates it all; Blender 5.2.2 on the M3's Metal):**
1. **The pillar kit (`f1877ac`):** six variants (panels, the circle motif, stacked blocks with joints, carved symbols, a slab, a capped one) and a lintel, each a low mesh (26–130 triangles) and a high mesh with the recesses cut in; a node stone material (grain, weathering, edge wear, grime) lit by OUR light plus a soft sky, baked high → low into one 2048 atlas, the light in the colour. Carvings face the lens; nothing is ever turned or tilted in the game. `monoliths.gd` merges kit variants into ONE mesh per band per strip, a pillar pair with the bridge every fifth bar. Fewer per bar and wider gaps than before: air between the towers.
2. **The floor (`0a6658f`):** eight slate tiles with relief, bevelled edges, grain and seam occlusion, baked into a 2048×1024 atlas; the tile shader samples a variant per tile on the top face, armed / live magenta and the cyan rim stay in the shader; sides and pit walls stay procedural.
3. **Hazards (`cfd6c06`):** AO baked into the clay's vertex colours (75 %), recesses get depth with no shader change; `LETHAL_LIVE` #ff2d95 → **#d8267f**, deeper and muted like the concept's walls, live still reads through the rim under ACES and glow.
4. **Tuning (`fabd88b`):** the far band a little lighter and more fog; no leaning pillars.
5. **Texture format:** the project imports ETC2/ASTC, the web preset ships ETC2/ASTC only (the phone's format; desktop Chrome decodes it through ANGLE), the atlases VRAM-compressed with mipmaps. **Pack: 23 496 556 → 27 741 728 bytes (+4.2 MB for the two atlases; the +3.2 MB audio of Part 1b is on top of that), under the +8 MB limit.** Whether iOS WebGL2 takes the ETC2 textures is the phone's to confirm — nothing here can.
6. **Hand-off:** `docs/screenshots/b-bar1-vs-concept.png`, `b-bar11-vs-concept.png` (web build, real run). Bar 1: 62 266 triangles / 350 draw calls; bar 11: 65 622 / 370 (the Mac renderer's counts; before Stage B: 62 936 / 369 at bar 11 — the kit costs no triangles over the hulls).

**What still does not match the concept:** the pillar carvings are shallow reliefs in a bake, not the concept's deep architectural cuts; the floor tiles' relief is soft; no warm rim on the hero; the fog is one gradient. And the phone's frame time with all of this on is unmeasured until the probe table arrives.

### 2026-09-24 (night) — THE CRASH HUNT: the black box, what Mac WebKit showed, four commits, exported, served

**The crash is NOT solved.** Milko's report: with the shared-song-buffer build (`5ae1b75`) iOS Safari still kills the tab on `?probe=1` and on `?autoplay=1&kill_bar=6&kill_count=20`, at the first rewind (about 66 m), also in a private tab. What was done tonight, in order:

**1. The black box (`0bd170f`, `prototype/blackbox.gd`).** The last 30 events go to the browser's localStorage as they happen: the loading steps, every preroll and seek, every death with its cause, the probe's setups, and a heartbeat every 2 s (bar · frame ms · deaths · seeks · texture and buffer memory · object count). A session marks itself open at start and closed on `pagehide`; if the next load finds the mark still open, the readout shows the previous session's last lines in red under **LAST SESSION ENDED AT:** (also printed as `BLACK BOX, last session:`). Web only. **This is on the served build now: reproduce the crash on the phone, reload, read the red lines.**

**2. What Mac WebKit showed — and what it is not.** Playwright's headed WebKit build on the Mac (real WebGL, ANGLE Metal — not the headless one, which has no WebGL) reproduced *a* crash: the WebKit GPU process segfaults in ANGLE's buffer bookkeeping (`gl::Buffer::getMemorySize` ← `RemoteGraphicsContextGL::updateMemoryCost`; five macOS crash reports in `~/Library/Logs/DiagnosticReports/`), at 280–400 MB — **not a memory kill.** On the Mac the GPU process restarts and the page limps on ("object does not belong to this context" warnings, and the song stops following seeks, so the bot dies every 0.28 s at the respawn point: that "death storm" is a symptom, not a cause). **But it did NOT crash where the phone does:** a plain bot with no death at all crashed 5.7–7.9 s after page load (bar 0–1, before any rewind), in every variant tried (finishing layer off, pillars off, light off, half render scale); the 20-death link crashed at 11 s once and at 78–84 s (after three rewinds) twice; the menu alone survived. So this is Playwright's WebKit, and it is not proven to be the phone's crash — Milko's call, 2026-09-24: **no more Playwright WebKit; real Safari with the Web Inspector is the next measurement,** and it needs one thing from him first (see NEXT).

**3. What the hunt found anyway, and fixed — real churn, worth removing, not proven to be the phone's crash:**
- **`90b7506` The touch controls and the HUD stopped rebuilding their shapes every frame.** Counted from inside the page: about **2,800 WebGL buffer deletes and 1,850 vertex-array deletes a second** during plain play with nobody dying — every `draw_circle` / `draw_arc` of `ui/ui.gd` (24 a frame) and `hud.gd` is a polygon, a GPU buffer built for the frame and deleted the next. The same shapes and numbers are now painted once into four child layers, moved and faded (`modulate.a`) each frame; the JUMP layer repaints only during its flash, the HUD only when a value changed. Native before/after screenshots at bar 1: the corners are the same picture. **After this, steady play deletes 0 buffers per 5 s** (a jump's flash still repaints for a quarter second: ~225 per jump).
- **`dfce8b0` The footfall dust:** two emitters of fixed size instead of one whose `amount` was set per puff (setting it reallocates the GPU buffer, every step).
- **`4f76ae3` One mesh per size** (`Mats.box`, `Mats.sphere` in `flat_mats.gd`): tiles, slabs, checkpoints, notes, gate posts and hazard bars shared their geometry — about 16,500 WebGL buffers created while a run loaded, and a lap's worth deleted in one frame each time a lap was passed. Layout hash level 1 unchanged, the bot unchanged. This build has run in no WebKit at all (Milko stopped that); the headless bot and the hash are its proof.

**4. Not changed, on record:** `BeatClock` prerolls at death and the rewind only unmutes (the death spike fix, `578945b`); the song is one shared buffer (`452253c`); the prewarm rack is still freed after loading (a handful of buffers, not the thousands it was).

### 2026-09-24 (later) — the iOS tab kill, the probe's warm-up, a polish round: five commits

**1. The crash (`452253c`).** Safari reloaded the page at `?probe=1`'s first seek, twice, then "a problem repeatedly occurred": a memory kill. The cause was on record: the shell's `Sample.getAudioBuffer()` returns `_duplicateAudioBuffer()` — every start of the song copies 58 MB. The probe seeks right after loading, at the memory peak; a run's deaths come later, after the transients are collected (why 6–8 deaths did not kill it). **`tools/package_web.sh` patches the exported `index.js`** so the sample hands out the one buffer it decoded (Web Audio allows any number of source nodes on one buffer); the pattern must match exactly once or the script refuses. Measured on the Mac in Chrome: the probe's eight seeks, **JS heap 109 MB → 49 MB**; twenty deaths in a row, 53 MB at the end — no growth. The rest of the budget, measured or reasoned: the atlases ship ETC2/ASTC only and the readout now prints which formats the GPU took (`tex etc2 astc s3tc` on the Mac; **if the phone shows no `etc2`, it is unpacking them to RGBA: 21 + 10 MB instead of 2.8 + 1.4**); the merged pillar strips are ~40 KB each and 9 exist at a time; the prewarm rack is freed after loading. Peak estimate on the phone, before: wasm heap ~250 MB + the decoded song 58 MB + one duplicate per start 58 MB (two or three alive before Safari's GC ran) + the 3D buffers ~20 MB ≈ 450–500 MB at a seek burst; after: ~330 MB, and flat across seeks. `?kill_bar=N&kill_count=20` makes the bot die twenty times for the check; **the 20-death run and the full probe on the phone are Milko's to confirm.**

**2. The probe's warm-up (`ff0a226`):** a thrown-away first pass, so compiles land nowhere in the table. The readout's memory line is the JS heap on the web (Chrome; Safari shows n/a — a release template tracks no engine allocations).

**3. Polish (`4ebec4d`):** live plates muted (LETHAL_LIVE darkened 30 % on the slate, the SEAM bright and pulsing carries "live", the floor capped so it never blooms, glow threshold 0.9 / intensity 0.35); the hero's warm rim (`HERO_RIM #ffb9a0`, 0.5, tight, away from the light); pillar carvings cut three times deeper in the bake with more grime, the near band a step lighter. Pack 27 742 992 bytes.

### NEXT, in this order (2026-09-24, night)

0. **RUN THE THREE LINKS ABOVE ON THE PHONE**, then read `../the-last-game-build/blackbox.log` — the glitch's nature, the loading table (section 2 of the brief of 2026-09-24 late: report as a table with suggested cuts, don't make them), the rotation. Nothing below in this item is needed if the log answers it.

0. **THE iOS CRASH, first.** (a) Milko, on the phone, with the served build: open `https://172.20.10.2:8443/?autoplay=1&kill_bar=6&kill_count=20`, let it crash, reload the same link and read the red **LAST SESSION ENDED AT** lines (or `?probe=1` the same way; a normal run from the menu too, if it dies) — the last heartbeat's bar, frame ms, `tex`/`buf` MB and `objs`, and whether the last line is a `preroll`, a `seek`, a `death` or a `probe` setup, is what the next session works from. (b) **Real Safari on the Mac with the Web Inspector** (the one exception to rule 4) against the same two links, memory timeline and console; `safaridriver` is already enabled on this Mac (checked: it answers `ready`), so a script can drive REAL Safari through WebDriver; the one hurdle is the self-signed certificate's warning page, which no script may click through — Milko opens `https://172.20.10.2:8443` once in Safari on the Mac and accepts it (or trusts the certificate in Keychain), and the next session measures in real Safari from there. (c) The candidates still open: the decoded song buffer (stream it through an `<audio>` element if the shell allows), textures unpacked to RGBA on iOS (the `tex` word on the readout: no `etc2` = unpacked), the wasm heap size, and anything else that allocates per death or seek. Until (a) or (b) says otherwise, nothing above is proven to be the phone's crash.

0. **Milko, on the phone:** (a) `?probe=1` all the way to the table — send it; (b) a normal run with 20 deaths in a row; (c) the `tex` and `heap` words on the readout; (d) the polish against the concept. Then the defaults get set from the table.

0. **Milko: run `?probe=1` on the phone and send the table**; then the defaults get set so the phone holds 16.7 with as much of the look as possible. Then the look against the concept (`b-*-vs-concept.png`), and whether the ETC2 textures show on iOS.

0. **Phone test of the look pass** at `?level=1` bar 11 and in the real run: the look against the concept, the frame time with everything on, then `?grain=0`, `?glow=0`, `?msaa=0` one at a time if it is over 16.7; `?tonemap=agx` for a second opinion on the tonemapper; and whether the pillars now draw properly on the phone (they are the same shader family as the monoliths were, with the highp fix).

**Phone verdict on the afternoon build (Milko, 2026-09-23 evening):** taps on a cold start FIXED, every button works from the first tap · `mono L/R` read 8/7 and 6/7 while the screen showed one or two big, flat, uncarved grey slabs and empty background — so the monoliths are built and counted and **the web renderer does not draw them properly** (that is section 2 of the look pass below) · pits kill, jumping works · frame time in the real run 16.6–16.7 avg, 17–21 worst.

1. **LOOK PASS v2** (the brief of 2026-09-23 night, from "2005" toward the concept), one commit per section: (1) `tools/web_shot.py` — every look screenshot comes from the served WEB build in headless Chromium from now on; (2) the monoliths on the web; (3) the background like the concept, slim pillars at graduated distances; (4) the brightness order and the floor; (5) hazards, brief 6 §6; (6) the finishing layer, brief 6 §7–8 with URL switches; (7) hand-off. Rules: colour meaning stays, the world stays stone/clay/fog, 16.7 ms average at bar 11 in the real run.
2. **The next brief after that: baking in Blender** (`/Applications/Blender.app/Contents/MacOS/Blender`, always headless `-b`) from our own models — the texture rule changed today, see `CLAUDE.md`. Nothing is baked yet.
3. **Brief 6 §5** (the hero rim) if the look pass does not fold it in.
4. **The UI pass** — the backlog below, with the references in `docs/concept/UI/`.

### 2026-09-23 (afternoon) — the second brief, five sections, five commits

**1. Taps land one button too high on a cold start (blocker).** Read in the shipped web shell (`index.js`), not guessed: the canvas size is re-read from the window EVERY FRAME (`godot_js_display_size_update` → `updateSize`) and every touch is mapped as `(clientY − rect.y) × canvas.height / rect.height` with a live `getBoundingClientRect()`. So a stale canvas size cannot do this; the one term that can is `clientY − rect.y`, and those two disagree by the status-bar height exactly when iOS's visual viewport sits scrolled off the layout viewport — which a standalone (home-screen) cold start does until a gesture settles it. 47 pt is 65 canvas units; the menu's button pitch is 66; RETRY/MENU and PAUSE/none fit the same offset. **Fix, in the page head** (`export_presets.cfg` → `head_include`): pin the visual viewport — `scrollTo(0,0)` + a synthetic `resize` at load (again at 250 ms, 1 s, 2.5 s), on `pageshow`, after an orientation change, and on every `visualViewport` scroll or resize. **`?taps=1`** draws a dot and a cross where the game received each tap and prints Godot's window size next to the browser's own numbers (inner size, canvas rect, visual-viewport offset, dpr), once a second — the phone confirms the cause with it. Not a menu-skipping switch. **Untested here by construction** (iOS only); the shell facts are.

**2. Monoliths through the whole run — measured, NOT reproduced.** `tools/autoplay.gd` now samples every frame how many monoliths are in the fade-visible range on each side (`Monoliths.in_view`, visible nodes only) and reports the longest stretch with none: level 1 headless **196 m, gap 0.0** either side; endless laps 0–2 headless **1 784 m, gap 0.0**; endless lap 0 RENDERED through the real LOADING path **617 m, gap 0.1 m**; 5–10 in view per side throughout. The strips, the per-lap queue, the seed, the detail swap and the `_hi` meshes in the pack all check out. The 50 m period equals `FAR_EVERY` (one huge far monolith per 6 bars = 48 units), i.e. the phone shows only the far ones — and nothing on this Mac says why, so nothing was changed blind. The count is on the phone's readout (`mono L/R`); that reading decides the next step.

**3. The pit loophole.** `Rules.LAND_GRACE_Y := −0.3`: a player deeper than that below the floor can no longer land on it by walking sideways — the pit keeps them (a 1.18-unit fall was measured surviving that way yesterday, and the validator bot relied on it without knowing). A landing that CROSSES the floor from above (a jump coming down) is exempt whatever its overshoot: touchdown is 11.9 units/s, 0.2 units per 60 fps frame, 0.4 at 30 fps, more on a hitch — a fixed −0.3 alone would have killed a normal landing on a long frame. `LAYOUT_VERSION` 1 → 2, verdicts regenerated (`levels/verdicts.json`, laps 0–9 all FAIR). **Validator deaths, level 1 / laps 0–2: before 0 / 0 → after 9 in 200 s / 30 in the time it got — and BOTH runs are the SAME death, forever: level 1 bar 6, `killer=fall` at x −6, z 95.6, the one-tile pit between z 92.5 and 94.5. The plan steps from (−6, 91.4) to (−6, 95.5) straight through it.** **Why, before anything else is changed:** the validator (`fairness.gd`) never TARGETS a pit tile, but it does not check the straight line between two waypoints, and a one-tile pit is jumpable by design (`PIT_MAX_Z` 3.0: a jump covers 3.9 units), so the path crosses it on purpose; the bots never jump (they only set `move_dir`), and until today the loophole carried a non-jumping walk across — yesterday's trace showed exactly that fall and snap at this pit. So the bot is wrong, not the level: a human jumps here. The remedy is in the BOT (`tools/autoplay.gd`: jump when the next step crosses a pit), not in the rules — and it is not made yet, on Milko's instruction to report first. Until it is, the validator bot cannot clear level 1 or lap 0, so every bot acceptance is blocked on that call.

**4. Brief 6 §3, the fog — Milko's corrected version.** The backdrop is four stops measured from the concept (`BG_TOP #556173`, `BG_THIRD #38404e`, `BG_MIDDLE #1b2029`, `BG_BOTTOM #0c1016`: light at the top, near-black below), painted by ONE function, `fog_colour(screen height)`, that every world material also fades toward — at the pixel's own screen height (`fog_sy`, the vertex's clip y). So a far floor and a far hazard LIGHTEN into the fog; nothing goes black. Height fog (`low_fog`): below the slab's underside everything sinks toward `BG_BOTTOM` with depth (2 → 24 units, 92 %), which dissolves the monoliths' feet. Far monoliths lose contrast before colour (`far_flatten`). The far silhouettes behind everything are now the fog at their height × 0.93. The `background` uniform is gone from every material. Two things found with screenshots: the clip-space y is DOWN in this renderer (the first version was upside down), and a vertex above the frame must be clamped (it extrapolated past the top stop to white). Screenshots: `docs/screenshots/l-fog-vs-concept.png` (bar 11) — taken with §4 in as well. Cost: no draw calls; a handful of ALU per pixel. Magenta / cyan / amber: unchanged inside the window (the fade starts 14 units ahead, beyond where a player reacts); a far plate lightens toward blue-grey, never toward another meaning colour.

**5. Brief 6 §4, the floor becomes stone — plus the slab body.** `TILE` → `#243141` (the concept's blue slate), per-tile variation ±8 %, seams 35 % darker, a 0.08-unit **bevel** band inside every tile edge shaded by the light (the two edges facing it lighter, the two facing away darker), a faint sheen toward the light (one `pow(dot)`), and a live plate keeps its grain and bevel — stone under the magenta. **The slab is a thick block**: `Field.THICK` 2 → 6, its front face, outer sides and pit walls the concept's dark stone (`SLAB_SIDE #0c151c`) in the light's tones, sinking into the height fog; the cyan rim stays on the top edge. Same boxes, same triangles, but the taller boxes pass frustum culling more often: **draw calls 366 at bar 1 (was 328), 382 at bar 11 (was 343)** — the one cost in this brief; the fallback is a two-box skirt per bar. Frame time at bar 11 in the endless run on this Mac: **6.9 ms average** (`tools/frame_probe.gd endless=1 bars=13`); the phone's number is the acceptance. Screenshot: `docs/screenshots/l-floor-vs-concept.png` (bar 1) — taken with §3 in as well.

**Acceptance, this brief:** layout hashes levels 1–6 — `rules.gd` changed on purpose (section 3), so `LAYOUT_VERSION` was bumped and the verdicts regenerated; every shader compiles (checked by the headless bot's dummy renderer); every changed script parse-checked; validator numbers in section 3.

### 2026-09-23 — THE FOOT BUG, found: it was never the fall

**The README's hypothesis is dead.** The two prints ran (`player3d.gd`'s snap logging the depth, `creature.gd`'s leash logging the frame the raw distance peaks): the worst frame of the run (3.21 units) WAS the snap frame (a 1.18-unit snap up out of a pit) — but the snap was only a trigger, and the same 2.1-unit spike happened at frame 1206 of the same run with **no fall at all**, at a sharp turn. A 30-frame ring-buffer trace around every spike then showed the mechanism, and it is three lines, all in `creature.gd`:

1. **Every reset that puts the feet home — landing (a jump or a fall), a sharp turn (`_plant_swinging_foot`), a teleport, a respawn — sets `_last_lp = [0.0, 0.5]`, which parks foot 1 EXACTLY on the swing boundary.** The swing-entry test was `was < 0.5`, which is false at 0.5, so foot 1's first swing after any reset never refreshed `_foot_from`: it lerped from wherever it last lifted, a stride ago, 2–3 units behind the hip, and swam forward over five frames to catch up. **That is the dragged foot.** Fix: a PLANTED foot found in the swing half is starting its swing now (`was < 0.5 or _down[i]`); `_feet_home()` now also marks the feet planted and resets their from/to; a sharp turn refreshes the other foot's origin. **3.21 → 1.90.**
2. **The tidy-up step home (`_settle_feet`) kept its target fixed where the hip was when the step began** — only the leash's flick re-aimed — and the creature can start walking again inside the step's 0.18 s. Measured outrun by 1.9 units. Fix: it re-aims at the hip every frame, like the flick. **1.90 → 1.66.**
3. **A corrective step could steal the other foot's running step** (`_step_now` overwrote `_settling`), leaving that foot standing in mid-air, "planted" 0.4 units up, dragged at the leash limit until its swing came round; and the leash's step trigger tested `_down`, which the leash itself clears on the foot it pulls in, so the foot never stepped. Fix: no step starts while one is under way, and "planted" for the trigger is the cycle's word (stance half) not `_down`'s. **1.66 → 1.04 — below the leash (1.116): the clamp was never reached in that run.**

**Numbers, `tools/autoplay.gd` level 1, 60 fps, 20 bars, unclamped worst:** before 1.80–3.22 (README), after **1.04 / 1.16 / 1.26** over three clean runs, and **1.28 over endless laps 0–2** (456 s, deaths 0). The bot is real time, so runs differ; the clamp still catches a frame now and then by ≤ 0.16 units — drawn as a leg at full stretch for a frame, not a foot left behind. Validator: level 1 `deaths=0`, laps 0–2 `deaths=0`. **Judge it on the phone**: the bot never jumps, and the jump landing is reset case 1.

**The second bug (`_place_legs` skipping the draw on a teleport frame) is fixed in the same commit:** only the measurement skips a ported frame now; the leg is always drawn. The diagnostic prints and the trace are NOT in the commit.

### 2026-09-23 — BRIEF 6 sections 1 + 2: the light, and things sit on the floor

Screenshots (web renderer, 2400×1080, level 1): `docs/screenshots/l-before-after-bar1.png` and `l-before-after-bar11.png` (`light=0` against the new look), `l-bar1-vs-concept.png`, and the four singles `l-bar1.png` / `l-bar1-light0.png` / `l-bar11.png` / `l-bar11-light0.png`. **`tools/shot.gd` is as flaky as documented** — half its captures are the LOADING frame; the pairs above are the ones that carried a real draw-call count, and the bar-1 pair is about two seconds apart (the tool's clock is not the run's).

**Section 1 — one light, one direction, everywhere** (`palette.gd`, `flat_mats.gd`, `props/props.gd`, `camera_rig.gd`, `project.godot`, `frame_meter.gd`, `track_test.gd`, `menu.gd`, `tools/shot.gd`).
- The scene's `CreatureLight` IS the light. `CameraRig.publish_light(light)` publishes its direction (toward the light, the node's +z: `(0.36, 0.80, −0.48)` — from the viewer's upper left, 53° up, which is what the brief asked for and what the creature was already lit by) as the global uniform `pr_light_dir`, once, from both scenes. The rig also keeps it in `CameraRig.light_dir` for the shadows. `project.godot` carries the same value as the default.
- `lit_tone()` in the shared shader head (`Mats.fade_head()` — the palette's numbers are written into the shader text there, the one place they meet): three tones by the face's normal, **top / lit side / shadow side = 1.00 / 0.74 / 0.46** (`WorldPalette.LIGHT_TOP/SIDE/SHADE`), the shadow side pulled 15 % toward `SHADE_TINT #0f1a26`. Hard steps with a hair of smoothstep so a facet on the boundary does not shimmer. The TILE shader (tiles, slab sides, pit walls, `stone()` = the checkpoint markers and pillars) and the BUILDING shader (monoliths) use it. **The tile's `side` colour is gone**: a slab's sides and a pit's walls are the FACE colour in the side tones, so `WorldPalette.TILE_SIDE` was deleted. The building shader's own light direction, its smooth 0.45→1.3 ramp and "top 12 % lighter" are replaced.
- **`BUILDING_STONE` / `_FAR` start 30 % lighter** (`#5c6272` / `#4f5664`): the tones top out at 1.0 where the old ramp lit a facet to 1.3, so without this every monolith simply went darker (seen in the first screenshot). Milko's numbers, from the screenshots.
- The lit shaders (creature, clay, gloss) already use the real light; they agree by construction — same node.
- **`?light=0`** (a dev URL switch; `tools/shot.gd light=0`) is the old look, exact: the tones are mixed out by `pr_light_on`, the building shader keeps its old ramp under that switch at the old colour scale, and the shadows fade to nothing. `set_light()` in `track_test.gd`.
- Cost: no draw calls, a few ALU ops per world pixel. Triangles/draw calls at bar 1 / bar 11 with the light on and off at the same moment: **328 / 343 draw calls both ways** (see below for the flakiness caveat).
- **Honest note:** a live plate's SIDE face (only visible on the slab edge or a pit wall) in the shadow tone is `#661640`-ish, close to `LETHAL_ARMED` — the plate's state is read from its top, which is untouched, but it is a colour that now exists on screen. Colour meaning on top faces is unchanged: magenta / cyan / amber are never re-hued.

**Section 2 — drop shadows** (`prototype/shadows.gd` NEW, `creature.gd`, `hazard3d.gd` + the five hazards, `prewarm.gd`, `track_test.gd`, `menu.gd`).
- **One `MultiMeshInstance3D`, one draw call, every shadow in the world**: the creature's body and both feet, each gate / sweeper train (one rounded bar per side, from the gap's edge to the last shown segment), slammers, orbiter pillars and orbs, volley orbs, notes. **It replaced the creature's blob (`_ring`, deleted), so the net is zero draw calls** — measured the same count with the light on and off, 328 at bar 1, 343 at bar 11.
- Each caster calls `cast_round()` / `cast_bar()` on it every frame after posing (the node runs at `process_priority 100`); nothing is allocated per frame, CAP 160 instances. The shape is a signed distance in the quad's UV (round, or a rounded bar), a darker core under the contact point, a soft edge, and the world's distance fade so a shadow never outlives its floor.
- **They obey the light**: offset along `pr_light_dir` on the floor by the height above the floor × tan(light angle) — 0.75 per unit here — growing (`GROW` 0.35 / unit) and fading (`SHADOW_MAX_ALPHA` 0.55 at contact → 0.15 at the 2.0-unit jump apex). A slammer's shadow tightens as it drops; a volley orb's runs along the floor under it.
- **The thing the brief did not say, found with the quads painted red:** a shadow the exact size of the footprint is INVISIBLE — the caster stands on it and covers it, and the creature draws on top of everything. So a shadow spreads `SPREAD` 0.55 beyond the footprint, and leans along the light by `SELF_OFFSET` 0.2 of the caster's own height. That is what makes them read at all, and what makes a pillar read as lit from one side.
- **No floor, no shadow** (`Field.floor_at` at the shadow's own centre): nothing hangs over a pit. Hazard shadows follow the posed nodes (hazard_math for the song time), so they hold in hit-stop and rewind with the song.
- `prewarm.gd` draws one instance of the MultiMesh with the real material before the run (a MultiMesh is its own pipeline variant); the menu gives it its own build frame (`_build_shadows`, step 4).
- `light=0` has NO creature blob any more — the blob is gone for good; the A/B for section 2 is shadows against none.

**Acceptance, this slice:** layout hashes levels 1–6 identical (`tools/plan_stats.gd`, before/after); validator bot level 1 `deaths=0` and endless laps 0–2 `deaths=0`; **`rules.gd` untouched**; every changed script parse-checked; every shader compiles (the first version did not — `tint` collided with the clay shader's uniform, caught by the headless bot's dummy renderer). **The phone reading is still to do** (NEXT 1). Draw-call numbers come from `tools/shot.gd`, whose paired captures vary run to run (286–328 at "bar 1" because it does not always shoot the same frame); the on/off pairs quoted are same-frame pairs.

**What still does not match the concept:** the fog is one grey (section 3), the floor is still a dark sheet (section 4), no rim on the hero (5), hazards still read as pink cones at the wash strength they have (6), no glow (7).

### UI PASS BACKLOG (written down 2026-09-22, not built)

- **Leaderboard rows are far too transparent to read** — the row list sits on a 0.5 fill over a dimmed live world and the names and metres drown. The rows need a solid card, not a tint.
- **The whole UI wants the design pass** with `docs/concept/UI/`: the menu (title block, PLAY, the chip), the leaderboard (tabs, rows, JOIN), the end screen (distance, rank line, RETRY / MENU / JOIN), the consent + account panel (still the 2D game's 560-wide card; its heading overflows it; its X sits under the dev readout), the pause panel. Button layers and states per the references — pressed / disabled states do not exist anywhere yet.
- **Shared drawing code is spread over four files** (`Hud.glass_pill` / `Hud.centre_text` in `hud.gd`, `_glass_pill` in `level_select.gd`, `_glow_rect` in both `account_panel.gd` and `leaderboard_screen.gd`, `centre_text` in `ui.gd`). The pass should leave ONE.
- The account panel's `_draw_consent` centres lines by hand at 18 px pitch; a proper paragraph layout is part of the pass.
- The frame readout (dev) collides with anything placed top-right; the pass should reserve that corner in dev builds.

### 2026-09-22 (night) — consent copy, PAUSE, and a profile fix

- **Consent copy** (`ui/account_panel.gd`): Milko's text word for word — JOIN THE LEADERBOARD, five short lines, CREATE ACCOUNT · NOT NOW; "What exactly is stored?" swaps in the old long text unchanged, on the same screen. `Consent.VERSION` 1 → 2, so anyone who agreed to the old wording is asked once more. `docs/screenshots/e-consent.png`.
- **PAUSE** (`hud.gd`, `track_test.gd`, `ui.gd`): a glass pill top-left of the run (88 units in — clear of the notch; 66 units — 48 pt; hidden while a bot drives) → a near-opaque panel with RESUME · RESTART · HOME. **No new clock code:** pause = `BeatClock.pause()` (the death freeze's own call: clock and audio stream stop in the same frame); resume = `BeatClock.seek(song_time)` (the rewind's own call) at the exact time they stopped, after a 3-2-1 count-in with the world visible. Nothing samples time in PAUSED / COUNTIN, so distance, lives and the fairness numbers cannot move; paused wall time is kept out of `run_seconds`. `ui.gd` gained `dead_zone`: the touch controls ignore the pill's own tap. **The proof, one line:** `tools/shot.gd pause=1` — the clock read **21.236 s before the pause, during it, and after resume (moved 0.0 ms)**, the audio-vs-clock gap was **+14.5 ms before and +14.5 ms after** (this Mac's constant output offset), distance 35 → 35, lives 3 → 3. `docs/screenshots/e-pause.png`.
- **A tool's sign-in renamed the guest profile** — found because the menu's chip suddenly read `lastgame-check-112016`. The live check signs in as its throwaway account and `Talo._sync_profile` claimed the name into `profile.save` on this Mac. Gated on `Progress.save_enabled` now (the switch every tool already flips); the file was put back by hand.
- Validator bot `level=1 fps=60` → `deaths=0` after all of it. Exported; serving.


### 2026-09-22 (late) — section 8 ACCEPTED against the real API

Milko created the `distance` board. `tools/talo_check.gd` then ran the whole brief-8 acceptance for real — register → post → on GLOBAL → on MY COUNTRY → delete → gone:

| step | result |
|---|---|
| register a throwaway account | PASS |
| post the best, the way the run does it | PASS — `#1 GLOBAL   ·   #1 SE` (the rank line the end screen shows) |
| posted flag set; a second post is a no-op | PASS, PASS |
| row on GLOBAL, score = the metres, all seven props on the entry | PASS ×3 (`season, country, laps, run_seconds, deaths, build, layout`) |
| row on MY COUNTRY (SE); country rank found | PASS, PASS |
| delete the account; signed out; best un-posted | PASS ×3 |
| entry gone after the delete | **PASS — after Talo's 10-minute listing cache expired** (see below) |

**Screenshots:** `docs/screenshots/e-leaderboard-global.png`, `e-leaderboard-country.png` (a real row, `#1 lastgame-check-112016 · 1 234 m · SE`, live world behind), `e-end-screen.png` (guest, JOIN). All four of section 8's shots are in.

**The finding — Talo caches every board listing for 600 s, and it is in their source, not a guess.** The first run of the check failed its last step: the deleted account's row was still listed. `identify` already said "Player not found"; Talo's docs promise entries go with the alias. Their public backend (TaloDev/backend) settles it: the delete route removes the alias inside the request's own transaction and `leaderboard_entry.playerAlias` cascades — erasure is immediate — but `routes/protected/leaderboard/entries.ts` wraps every listing in `withResponseCache({ ttl: 600 })`, no sliding window. A page anyone read shortly before a delete (or a post) stays as it was for up to ten minutes, for everyone, and the game cannot bust it. Measured: the row was gone at the first read after the window. Consequences, all written into `docs/TALO_GOTCHAS.md` (item 5) and `docs/TALO_SETUP.md`: the end screen's GLOBAL rank comes from the POST's own `position` (live); the country rank re-reads a page and can miss a fresh entry on a warm cache, in which case the end screen shows only `#N GLOBAL` (the check reports that as a NOTE, not a failure); the check polls up to 11 minutes for a delete to show and prints the measured time.

**Nothing in the game changed for this** — tool and docs only. The served build is the one exported before the check.

### 2026-09-22 (night) — Stage 2 section 8: THE LEADERBOARD, built, waiting on the dashboard

**What it is.** One board, `distance` (`Talo.DISTANCE_BOARD`): descending, unique — one entry per player, replaced only by a better run, which is Talo's own rule for unique boards. The season is a PROP on the entry, not part of the name, along with `country`, `laps`, `run_seconds` (wall time of the run — a rewind cannot shrink it), `deaths`, `build` (`application/config/version`, now `0.8.0`) and `layout` (`LapGen.LAYOUT_VERSION`): the facts a later cheat check needs, there from day one because prizes are planned.

**Reused, not rewritten.** `autoload/talo.gd` gained three things: `post_best_distance(season)` (posts the player's best ONCE — a `posted` flag in `Progress.best_run` that a new best clears — and returns the rank line), `country_rank()` (the row's index among the country-filtered pages, 1-based), and `_sync_profile()` (the claim/unclaim of the guest name on sign-in/out, which used to be `main.gd`'s job and is now the signal's own, since the menu and the run both need it). `ui/leaderboard_screen.gd` gained a **distance mode** (`open_distance()`): no difficulty tabs, no PROGRESS/FINISHERS, only GLOBAL / MY COUNTRY; a row is rank, name, country, metres; 66-unit tap targets; it paints no opaque background so the menu's live world stays behind it. `ui/account_panel.gd` untouched, opened from three places now (SETTINGS, JOIN on the board, JOIN on the end screen).

**Where it shows.** The menu's LEADERBOARD is lit (amber) when the build has a key and opens the board; dim with "not set up in this build" when it has none. The end screen shows `#12 GLOBAL   ·   #3 SE` under BEST for a signed-in player (the run posts on game over; the country code, not the name — the screen shows codes too), or JOIN TO POST YOUR DISTANCE for a guest, which opens the account panel right there and posts the moment they are signed in (the 2D game's "register on the results screen, score still counts" flow). A best that was never posted goes up the next time the menu opens signed in.

**The key verdict — safe as scoped, nothing to change in the dashboard.** Full reasoning in `docs/TALO_SETUP.md` ("The access key"). In one line: the key identifies the game not a person; with `read/write:players` + `read/write:leaderboards` a stranger can read boards, look up names, register, and post **as themselves** — not as anyone else, because Talo demands that player's session token for any action on a Talo-registered alias; no delete, no emails, no dashboard. A key holder can always post a made-up distance from outside the game; that is every client-submitted leaderboard, and why the props exist.

**`talo.cfg` ships now** — both presets name it in `include_filter`. That means REGISTER · LOG IN works on the phone from this build on (it did not before: the panel said "accounts are not set up in this build").

**Talo's refresh interval — exists, reported, not used.** A board can reset daily / weekly / monthly / yearly; the old entries are archived, readable with `withDeleted` / `include_archived`. The brief said report it and not build seasons on it: the `distance` board is created with NO refresh interval and the season stays a prop.

**Proof so far, against the real API (`tools/talo_check.gd`, new):** `register` PASS with a throwaway account; `post` stops with **"Leaderboard not found"** — the expected stop, the board does not exist yet — and the account is deleted again. The rest of the check (on GLOBAL, on MY COUNTRY, country rank, delete removes the entry, the posted flag) runs the moment the board exists: `godot --headless --path . -s tools/talo_check.gd -- metres=1234 country=SE`. **Regression:** validator bot `level=1 fps=60` `deaths=0` after the run-scene changes; the menu and the board hold `16.7 avg`.

**Screenshots** (`docs/screenshots/`): `e-end-screen.png` (guest, JOIN) is in; `e-leaderboard-global.png` / `e-leaderboard-country.png` wait for rows to exist.

**Tooling found out the hard way:** `tools/shot_scene.gd` used to read the picture from `_process`, which is the PREVIOUS frame's — with a 2D screen that opened this frame it was a picture of the wrong screen, and it looked exactly like "the tap did nothing". It now reads in a one-shot `frame_post_draw` callback. `tools/shot.gd end=1` shoots the end screen (it always could).

~~MILKO'S TURN: create the `distance` board.~~ **Done 2026-09-22 — checked live, see the report above.**


### 2026-09-22 (evening) — the menu's creature GREETS you

Milko accepted the menu and asked for one change first: the creature was standing in profile doing very little. It now faces the lens, looks around, and hops. Screenshots: `docs/screenshots/e-menu.png` (facing, the moment the menu opens), `e-menu-idle-look.png` (looking away), `e-menu-idle-hop.png` (mid-hop), `e-menu-frametime.png` (the frame readout after a hop and a look-around).

- **THE BUG THAT MADE IT STAND IN PROFILE, and it is worth knowing about.** `creature.gd` measures the angle to its look target in **world** space and then applies it as a yaw in **its own** frame. In the run those are the same frame — `player3d` never rotates — so it is exactly right there. The menu's creature IS rotated (it is turned to face the camera), so a world-space target came back as a yaw off by that whole rotation: the body pointed at the lens and the head turned 35° off it, which is the profile. Fixed in `menu.gd` (`_look_point()`): the target is rotated into the stand's frame before it is handed over, and the creature then does the same sum it does in the run. **`creature.gd` is untouched.** The same trap is waiting for anything else that rotates the creature — `play_glance()` / `_toward_camera()` have it too, which is why the menu does not call them.
- **The greeting is creature.gd's own code, driven from the menu.** The body turn is the stand's yaw; the head and eye are `set_look_target()`; the hop is `on_jump()` over `player3d.gd`'s own jump constants at `HOP_SCALE` 0.8 (apex 1.2 units, 0.54 s in the air, so the one full turn still lands on the ground); the landing squash, the footfall and the dust puff are `creature.gd` noticing `on_ground` come back. **No second animation system, no new tween, no AnimationPlayer.** Breathing and the beat squash are untouched.
- **The script is written out, not rolled at random** (`Menu.IDLE`): 18 seconds round, three hops — one about every six. Two hops in twenty seconds read as asleep; a hop every two reads as a fidget. Written out also means a screenshot lands on the same frame twice.
- **The dust puff is prewarmed.** The landing's dust has a material of its own and the web renderer compiles a material the first time something using it is DRAWN — the standing rule at the top of `prewarm.gd`. Without it the FIRST hop's landing would be a hitch on the phone. `prewarm.gd` gained `warm_bursts()` (the burst half of `prepare()`, split out and called by it, so there is one copy) and the menu warms the dust as its fourth build step. Measured: the four build frames spike (418 / 125 / 523 / 113 ms on a cold cache) and **nothing spikes afterwards — no hitch at the first hop.**
- **THE ANSWER TO MILKO'S QUESTION — does facing the camera show the melted underside or the tail prongs? No, and it is better than before.** Square to the lens the tail is BEHIND the body and hidden; the old three-quarter pose was what stuck it out to the side. Through the hop the spin is about the vertical axis plus a 32° tilt AWAY from the camera, so the belly never turns toward the lens: the frames across the whole airborne window show the back and the two rear flipper stubs, which is exactly the silhouette the game already shows on every jump. Checked frame by frame at 2400x1080 across take-off, apex and landing.
- **Frame time: unchanged.** `frame 16.7 avg · 17.4 worst · cpu 0.2 avg · 0.5 worst` at 13 s, after a hop and a look-around (`e-menu-frametime.png`). The run still loads at `load 2.2 s [validate 0.0 (lap 0 shipped) · prewarm 1.9 (55 items, 70 frames)]` — 55 items, the same count as before the prewarm split, which is the proof that refactor changed nothing.
- **`tools/shot_scene.gd` grew a burst** (`frames=N step=S`, one run instead of N) — that is how the hop was found. **Pass `--fixed-fps 60`**, the standing rule from `shot_walk.gd`: without it a frame's delta is however long that frame really took (a cold shader compile is half a second, saving a 2400x1080 PNG another tenth), so `at=` lands somewhere different every run and a moving thing cannot be aimed at. `e-menu-idle-hop.png` was taken that way, so **the frame-time readout in that one image is not a measurement** — `e-menu-frametime.png` is.

### 2026-09-22 (evening) — Stage 2 section 7: THE MAIN MENU

**The game no longer opens into the run. It opens into `prototype/menu.tscn`** (`run/main_scene.phase_r`), and the run is what PLAY loads. Screenshots: `docs/screenshots/e-menu.png`, `e-menu-settings.png`.

- **It is the game's own world, live** — not a picture of it. A five-column strip of the real field (the same tile size and the same `Mats.tile()` material as `field.gd`), two carved buildings behind it dissolving into the fog, the creature standing on the strip facing the camera with its breathing, its beat squash and an idle that looks at the lens, away, and back. The camera is `camera_rig.gd` itself — the game's yaw, pitch and lens, only closer (distance 12.5 -> 17, solved from the window depth the rig is handed, not hardcoded).
- **No new anything.** Glass buttons are `Hud.glass_pill` — the very pill the end screen draws, now a static so both use one copy. Colours are `WorldPalette` and `Palette`. The title is drawn letter by letter to carry real tracking; that is the only new drawing idea in the file.
- **PLAY -> LEADERBOARD -> SETTINGS**, bottom left; the player's name is a chip top right. SETTINGS holds sound on/off, the nickname (RANDOM / EDIT, `Profile`), and **the existing account panel** — `ui/account_panel.gd`, opened unchanged: consent -> register / log in -> manage / delete. **No second account flow was written.** LEADERBOARD is deliberately dim and labelled `next` until section 8.
- **Every tap target is at least 48 pt, worked out rather than eyeballed.** The 2D canvas is 540 units tall whatever the screen is, and the test iPhone gives 1179 device pixels at 3 per point — so one canvas unit is 0.73 pt and the brief's 48 pt is **66 units** (`Menu.TAP_MIN`). The first pass had 48-unit buttons, which is 35 pt. The left margin is 88 units (64 pt) to clear the landscape notch, and the bottom row stops 30 units (22 pt) above the home indicator.
- **Sound on/off is new and saved** (`Progress.sound_on`, `AudioServer.set_bus_mute(0, ...)`). It MUTES, never stops: `BeatClock` reads the song's playback position every frame and a stopped stream has no position.
- **The level select is now a dev tool only**, reached from the menu's DEV pill while `Progress.UNLOCK_ALL`. Tapping "N" there starts an endless run **at lap N-1** (the lap that uses band N), which is the brief's way to look at a band without playing up to it. Nothing there plays an old stand-alone level any more.
- **The dev URL switches still work.** They used to be read by the run scene, which was the first scene; it is not any more. The query is now parsed once in `frame_meter.gd` (`FrameMeter.url_param`, `any_url_switch`), and **a page opened with `?level=N`, `?autoplay=1`, `?live=1`, `?grad=1` or `?scale=X` skips the menu and goes straight to the run** — `?level=1` is still the fixed spot for a frame-time reading and the bot still needs to arrive without a tap.
- **Two rules obeyed on purpose:** the LOADING label is painted before PLAY's blocking scene change, with `FrameMeter.LABEL_TIMEOUT_MS` as the ceiling (copied from `level_select.gd`); and the world is built **one kind per frame** — tiles, then buildings, then the creature — so no single frame carries more than one first shader compile.
- **`Hud.metres()` moved** from `track_test.gd` to `hud.gd` (the menu shows BEST in the same "1 240 m" form). Same function, same output.
- **New tool: `tools/shot_scene.gd`** — opens any scene file, optionally taps it, saves a PNG. `tools/shot.gd` shoots a run and `tools/shot_walk.gd` shoots the walk rig; neither can be pointed at a screen. Section 8's four screenshots will come from this.

**Numbers, Mac, 2400x1080, gl_compatibility:** menu **frame 16.7 avg / 17.6-20.6 worst, cpu 0.1-0.3** — the same 60 fps as the run, which is the brief's acceptance for this screen. The menu's own build costs `[menu 0.9-1.2]` on a COLD shader cache (four frames, one compile each) and that work is not repeated: PLAY still reports `load 2.1 s [validate 0.1 (lap 0 shipped) · prewarm 1.9]`, unchanged from the phone's 2.1 s. **Regression checks:** validator bot `level=1 fps=60` -> `deaths=0`; no layout source was touched, so `LAYOUT_VERSION` did not move.

**Known, left alone:** the account panel's consent heading is a little wider than its 560-unit card — a pre-existing 2D-game layout quirk, not caused by the menu. Worth a one-line fix when section 8 touches those screens.

**WAITING ON MILKO:** the phone test of the menu. Section 8 (the leaderboard) does not start before that.

### Where the work stands

| | |
|---|---|
| Performance | **DONE and closed.** The phone holds 60 fps. |
| Phase A brief 5 (the walk) | **Sections 1-5 done**, accepted by Milko "for now" on 2026-09-21. Pushed: `25a2445`, `fe2e784`, `8ff427b`, `f460f67`. |
| Brief 5 section 6 (the tail) | **SKIPPED on purpose.** This model has no tail, it has two rear flippers, so the brief's z-range sway would swing both together. Milko: handle it when the model is regenerated. |
| Code health check | **DONE 2026-09-22.** Read-only pass, then six commits of housekeeping. See below. |
| Brief 6 (light) | **Sections 1+2 built 2026-09-23**, local commits, not exported. Sections 3–8 next. |

### 2026-09-22 — the housekeeping session (no gameplay or art changed)

A read-only health check first, then the fixes Milko approved. **No game code was touched**: not `creature.gd`, not `rules.gd`, not `placement.gd`, nothing under `prototype/` except this file. Layout hashes and the verdict fingerprint are untouched by construction — re-checked anyway, `LAP READY lap 0 shipped` and the validator bot still clears level 1 with `deaths=0`.

- **The build was shipping the documentation.** Godot imports every PNG under `res://`, so 41 screenshots and 10 concept images were being converted to compressed textures and packed into `index.pck` — 21.5 MB, downloaded by the phone on every fresh load. `docs/` is now in the Phase R preset's `exclude_filter`. **`index.pck` 43 MB -> 22.8 MB, 358 packed files -> 176.**
- **Builds now export OUTSIDE the project**, to `../the-last-game-build/`. A build folder inside `res://` is scanned by Godot, which is why each export was packing the *previous* export's icons into itself. `build/` and `game test 1/` are deleted; `tools/package_web.sh` needed no change (it reads the path from the preset) and `tools/serve.py` defaults to the new location. The one hand-made file in there, the original 2026-08-08 itch.io zip, was kept at `../the-last-game-build/archive/`.
- **The Godot MCP plugin is OFF.** Three dev bridges were starting with the game on the phone; two checked the filesystem for a command file on *every frame* and one injected synthetic input if it found one. Deleting the autoload lines does not work — `plugin.gd` re-injects them and saves `project.godot` every time it starts — so the *plugin* is disabled, which makes its own `_exit_tree()` remove them. `addons/*` is now excluded too. To get it back: enable `godot_mcp` in the editor's Plugins tab, and remember to turn it off again.
- **Three hooks now enforce the rules that used to be prose** (`.claude/settings.json`, scripts in `.claude/hooks/`): a push gate that raises a permission prompt carrying the staged diff and the outgoing commits; a guard that speaks up when a layout source is edited without a `LapGen.LAYOUT_VERSION` bump; and a 0.95 s GDScript parse check on every `.gd` write, which filters the false "Identifier not found" that `--check-only` reports for the seven autoloads.
- **This file lost 60 KB.** The closed-phase reports moved to `docs/PHASE_LOG.md`; "Where we are", the current phase and the reference sections stayed. 100 KB -> 40 KB.
- **`CLAUDE.md` was rewritten.** It still described the pre-pivot synthwave maze game. It now describes the endless run, the current art direction, and Milko's hard rules as rules.

**Later the same day, after Milko's phone test passed** (page 1.9 s, load 2.1 s, frame 16.7 avg / 18-20 worst at bar 12):

- **RETRY on the end screen is fixed.** It was changing scene correctly, but the retried run came up on TAP TO START and sat there, because the tap that pressed RETRY was spent on the scene change and the new scene never saw one. It now starts by itself, which is what the 4 s run-up is for. RETRY also uses `change_scene_to_file` now, the same call MENU makes — `reload_current_scene()` was the only thing the broken button did differently from the working one. Reproduced and fixed against a mirror of the project with the headless shortcut disabled, so the real LOADING path ran: before, run 2 ended at `state=WAIT`; after, `state=RUN` with the clock running.
- **The push gate is a DENY, not an ask.** Milko's session runs in an auto-approve mode that satisfied the tool call before an "ask" could become a prompt — the first real test on 2026-09-22 went straight through. `deny` is not overridden that way, and it is now proven: an attempt was blocked with the message. **Milko's own escape hatch is measured too:** he pushed `ba2e2ee` with `! git push origin phase-r-prototype` and the gate never fired — a command typed with `!` runs in his shell, not as a tool call, so no hook sees it. That was reasoning before; it is a measurement now. The matcher also had to learn to fire only on a command position and to ignore heredoc bodies — the first version denied merely *writing about* the command, in a doc or a commit message.

**Known warnings, deliberately left** (full list in the session's report): two real footguns in the legacy 2D files — a parameter named `scale` in `entities/board.gd:160` and a local named `tr` in `ui/account_panel.gd:447`, both shadowing Godot built-ins. Not biting anything today. The ~30 "return value discarded" warnings are Godot noise. The integer divisions in `beat_clock.gd` and `rules.gd` were each checked and are all deliberate floor divisions.

### (FIXED 2026-09-23, see above — kept as the record of the hunt) KNOWN ISSUE — a foot can still be dragged in the real game

The leash (brief 5A) guarantees `distance(foot, hip) <= LEG_H * LEG_STRETCH_MAX` on the hip and foot the capsule is actually drawn between, so **a foot can never be drawn detached from the body again**. In the walk rig the gait never even reaches the clamp.

**But in the real game the clamp is active**, and it is worse than the 2.5 units recorded earlier: **the unclamped worst reproduces at 3.22** (`tools/autoplay.gd -- level=1 fps=60`, `deaths=0`). It varies run to run — 1.80 at three bars, 3.22 at six, 2.79 at twelve, 2.10 for the human bot — so it is a repeating *spike*, not something cumulative.

**Ruled out on 2026-09-22, with measurements — do not re-check these:**
- **The jump.** The bots never jump. They only set `move_dir`; `_on_jump()` is reachable only from a real tap. The spike happens in runs with zero jumps.
- **The gait, even at the real game's speed.** The rig was re-run at 5.9 units/s, turning, and jumping — a case the old table never covered. Worst readings: forward 0.7982, forward+jump 0.8290, turn 0.9140, **turn+jump at game speed 1.0875**, against a clamp of 1.1160. The rig never once reaches it.
- Earlier, and still true: the plant itself (feet land 0.66-0.76 from the hip), the pose order, and the start-of-run teleport.

**The top hypothesis, and the two prints that settle it.** The rig has a flat infinite floor and its stand-in player can never drop below `y = 0`. The real one can, and two things line up:

1. `prototype/creature.gd:460` — the teleport guard measures only sideways:
   `var moved := Vector3(here.x - _ground.x, 0.0, here.z - _ground.z)`
   That middle `0.0` throws away vertical movement, so `TELEPORT_UNITS` **cannot see the creature move up or down, however far**.
2. `prototype/player3d.gd:70` — `if y <= 0.0 and floor_here: y = 0.0` snaps the player up from whatever depth it had fallen to, in one frame. `Rules.FALL_DEATH_Y` is **-3.0**, so that snap can be just under 3 units, it is not a death, and it happens freely inside a "death-free" run. **The worst measured is 3.2165.**

**Next session starts here:** one `print` at that snap logging the height it snapped from, one in `_leash()` logging the frame the raw distance peaks. Same frame = proven. Cheap cross-check: run `autoplay` on a level with no pits and see whether the spike disappears.

**A second, separate bug found on the way** — worth fixing whichever way the first one lands. In `_place_legs`, `prototype/creature.gd:906`, `if _ported: continue` skips the rest of the loop body — which includes `leg.global_transform = ...`, **the line that actually draws the leg**. So on any frame flagged as a teleport the legs are not repositioned at all: they hold last frame's pose while the body moves on. The measurement and the drawing are being skipped by the same flag, which means the legs go wrong on exactly the frames nobody is measuring. This alone could be the drag Milko sees. It changes how the creature looks, so it gets flagged before it is changed.

**How to measure it:** `tools/autoplay.gd -- level=1 fps=60` prints a `LEASH` line over a clean, death-free run (max as drawn, planted, and the unclamped worst). `tools/shot_walk.gd -- slide=1 dir=forward|turn|strafe [jump=1] [speed=1.5]` is the rig version and is the reliable instrument; `tools/shot.gd` prints `LEASH` too but its captures are flaky (see below). Note the rig's `slide=1` report prints the clamped numbers only — it never prints the unclamped worst, which is why the rig looked clean for so long.

### (superseded by the NEXT list at the top) the earlier NEXT list

1. **Section 8's phone test** — the served build has the key: SETTINGS → REGISTER, play, die, see `#N GLOBAL` on the end screen, see the row on LEADERBOARD (up to 10 min late, that is Talo's cache), delete the account in SETTINGS → ACCOUNT. Then Stage 2 is closed.
   - **It reuses the 2D game's code, which is exactly why that code MUST STAY IN THE EXPORT**: `autoload/talo.gd` (the only file that talks to the internet), `autoload/consent.gd` (GDPR consent + the self-declared country), `ui/leaderboard_screen.gd` and `ui/account_panel.gd`. Do not "clean up" the 2D files or their autoloads — `Talo` and `Consent` ARE Stage 2's backend. `docs/TALO_GOTCHAS.md` and `docs/TALO_SETUP.md` become live reading again.
   - The backend is already live and verified end to end against the real Talo API (2026-09-02): register, play, submit, rank, delete. `talo.cfg` is gitignored and must exist locally per `docs/TALO_SETUP.md`; with no key the whole feature hides itself.
   - ~~One export detail to fix when Stage 2 lands: the "Web (Phase R)" preset has an empty `include_filter`, so it does NOT ship `talo.cfg`.~~ **Done 2026-09-22.**
   - **On web, HTTP goes through `JavaScriptBridge`, never `HTTPRequest`** — see `docs/TALO_GOTCHAS.md`. That is a branch nothing on this Mac has ever tested.
2. **The foot bug — the two prints, first.** `prototype/creature.gd` has roughly doubled over briefs 5 and 5A/B and carries five interacting clocks (the stride phase, the settle clock, the leash's recovery step, the jump tuck, the mode timer), which is where this is hiding. Do not split the file until the bug is found; splitting it now just moves the bug house.
3. **Brief 6 sections 1 + 2 as ONE slice** (`PHASE_A_BRIEF_6_LIGHT.md`): one light direction published as a global uniform, then drop shadows, **creature first** (body + both feet), hazards after. Taking section 1 with it avoids hardcoding a light direction and then reworking it.
   - **Cost: zero net draw calls.** All shadows go in one `MultiMeshInstance3D` -- one call however many casters -- and it REPLACES the blob the creature already draws under itself (`_ring` in `creature.gd`). The real cost is fill rate (transparent quads), a fraction of a percent of the frame at bar 11.
   - **Why it is not more leg tuning:** "it floats" is a contact problem. At game distance the whole creature is about 105 px tall and a leg is ten of them, so no amount of thickening solves what a shadow solves directly.

### Today's numbers, from Milko's iPhone (2026-09-21, build `5648f06`)

| | reading |
|---|---|
| Load (landscape) | **2.2 s** `[validate 0.0 (lap 0 shipped), prewarm 2.0 (54 items, 71 frames)]` |
| Start screen | 17.1 avg / 49 worst |
| **Play, lap 0 bar 17** | **16.7 avg / 22.0 worst, cpu 1.1 / 2.0** · audio -1372 (+0) |
| Portrait | LOADING shows under ROTATE YOUR PHONE |
| Faceted pillars | "not noticeable, keep them" |

16.7 ms is 60 fps, the target exactly. The road there: 28.7 avg -> 21.9 (the 0.75 render scale) -> **16.7** (the cheap pillars). The load: 6.5 s -> **2.2 s**; `validate 0.0 (lap 0 shipped)` is the verdict fingerprint working on a real device and is the phrase to look for if it ever regresses. `audio -1372 (+0)` is the expected read-out: the device's constant offset, correctly ignored.

**The walk has NOT been measured on the phone for frame time.** Brief 5 adds two leg capsules and a dust emitter: 8 more draw calls at bar 2 of level 1, and slightly fewer triangles. Worth one reading at `?level=1`, bar 11.

### Asked for but not done
- **Brief 5 section 6 (tail)** -- skipped, see above. Milko's call, deferred to the model regeneration.
- **Step 1c, the monolith shader** -- parked for good unless brief 6 needs it. Monoliths are now the biggest item in frame (69 880 triangles), so if lights and shadows cost too much, that is where the headroom is: fewer noise octaves, or the baked 512 px noise tile from the brief 2b report.
- **`tools/shot.gd` is flaky** and it is not worth trusting for a paired screenshot: its clock disagrees with the run's after a fast load (it can report `bar=11` while the run is at bar 0) and it sometimes saves a black LOADING frame. It now refuses to save unless the world is up, which stops the black frames. **Use `tools/shot_walk.gd` (deterministic, `--fixed-fps 60`, `cam=game` gives the game camera's own angle and lens) for anything that has to be the same moment twice.**

### Rules that bit me -- keep them
- **Nothing that can raise, and no `JavaScriptBridge`, inside a `RenderingServer.frame_post_draw` callback.** They increment an int and nothing else.
- **Every loading gate needs a ceiling** (`FrameMeter.LABEL_TIMEOUT_MS`, 2 s, then carry on and mark the line `TIMED OUT`).
- **A branch behind `OS.has_feature("web")`, or anything that reads a file the exporter transforms, has been tested by nothing on this Mac.** The verdict fingerprint was the second instance in two days.
- **Bump `LapGen.LAYOUT_VERSION`** whenever placement / rules / hazard_math / fairness change what a lap looks like, then re-run `godot --headless --path . -s tools/lap_stats.gd -- laps=0-9 write=1`. Forgetting is caught: where the sources are readable, `stored_verdict()` compares the scripts and refuses the file.
- **An acceptance number must measure the thing that can break.** "Zero drift during stance" was true and useless -- nothing in it said how far a planted foot could be from its hip.
- Run every Godot tool through a kill switch: a script error makes a `-s` tool spin for ever and there is no `timeout` on this Mac.

### Open, Milko's calls
`SHIELD_COST` 30 · lap 7 still clears 5 bars at 24 passes · the audio encoder -- **conditional permission already given: ONLY if he says the ogg sounds worse than the mp3 may I `brew install ffmpeg` for libvorbis and re-cut the same file at quality 6** · the human bot's blind spots at run bars 63 / 77 · whether rotation resizes the canvas (still unmeasured).

### Not to be started without him saying so
Anything past section 8 (the share / roast screen, skins, prizes) · brief 5 section 6 · anything in brief 6 beyond sections 1+2 · any Stage-1 tuning beyond what he asks for.

**ON HOLD / superseded:** level-1 orbiter tuning (he called the pace right), the level-6 verdict cache (replaced by `levels/verdicts.json`).

**Models in `assets/models/`:** unchanged (creature; five hazard props with vertex colours from the bake; two buildings + their `_hi` copies, geometry only).

### Reference: the phone build and its dev switches (`https://172.20.10.2:8443`, reload fully)
The build opens into the MAIN MENU; PLAY loads the run. A dev switch in the URL skips the menu. `?level=N` goes to one old level instead (the fixed spot for frame numbers), `?scale=X` overrides the render scale, `?autoplay=1&live=1` lets the bot play with every lap generated live, `?grad=1` plays as a graduated player. All dev-only, behind the same switch as the readout.
- A first run as a new player: lap 0 is level 1 as he knows it (no lives). Crossing into lap 1 (`STAGE 2`, ~2.5 min) graduates him: 3 lives from then on, and lap 0 stops teaching.
- **The seam by ear** at ~2:29 of music (bar 73 -> bar 1). If it clicks, `LOOP_END_BAR` moves to another 8-bar boundary and `tools/make_endless_audio.py <bar>` re-cuts the file.
- Notes charge the ring right of the distance; full = a cyan bubble that absorbs one hit. `SHIELD_COST` 30.
- Three deaths as a graduated player: the end screen, RETRY (4 s run-up), MENU (= the dev level select).
- Readout: `frame ... cpu ... audio +-N (+-M)`; under it the gold load line `page - tap - load [steps]`.

### Screenshots worth knowing about
`docs/screenshots/m-body-front|side|below.png` (the melt), `m-walk-cycle.png` (eight stills across one stride), `m-walk-game.png`, `m-jump-tuck.png`, `m-idle-feet.png`, `m-legs-before-after.png` (brief 5B, the same instant of the same stride at the game camera's angle).


### Brief 5A + 5B, after Milko's phone test rejected the walk (2026-09-21)

**He was right about the bug and about the test.** "Zero drift during stance" was true and measured the wrong thing: nothing said how far a planted foot could be from its hip, so a foot could be perfectly still and still be nowhere near the leg drawn to it.

**A -- the leash.** The invariant is now `distance(foot, hip) <= LEG_H * LEG_STRETCH_MAX`, checked on the hip and foot the capsule is actually drawn between. A planted foot that reaches LEASH_STEP of it takes its step NOW; anything left over is pulled in, and a foot that has to be pulled in stops being called planted, so the no-slide claim is not quietly bent. Landing re-plants both feet under the body.

**Three real bugs were behind what he saw**, none of which the old test could have caught:
1. The old "stranded" check allowed `LEG_H * 2.0` = 1.04 units against a leg that could span 0.75, measured only horizontally, and TELEPORTED the foot instead of stepping it.
2. **A corrective step froze the other foot.** The settle returned out of the whole cycle, so while one foot stepped home the other stayed nailed to the world while the body walked away from it. Over a clean bot run that reached 9.9 units.
3. `TELEPORT_UNITS` was 2.0. The creature really travels 5.9 units a second, which is 0.10 a frame -- so a yank of a whole unit sailed under the threshold and was walked off as if it were a step.

Plus a self-inflicted one: the first leash trigger sat INSIDE the normal gait (a foot plants 0.63 from its hip; the trigger was 0.62), so every plant re-triggered a step and the stance count tripled, 45 -> 104 in 8 s.

**And the bob turned out to cost leg.** The hip rides on the body, so `BODY_BOB * HEIGHT` = 0.20 units is 0.20 of leg spent on height before the foot can reach forward at all -- and 5B makes the bob bigger on purpose. `LEG_STRETCH_MAX` went 1.45 -> 1.8 to pay for it, and the stride is now capped per frame by how much leg is left after the CURRENT hip height.

| measured at 60 fps, on the hip and foot as drawn | drift in stance | foot-to-hip | reach |
|---|---|---|---|
| walk rig, 3.9 u/s | 0.000000 | 0.7982 | 1.1160 |
| walk rig, 5.9 u/s (the real game's speed) | 0.000000 | 0.8288 | 1.1160 |
| walk rig, turning at 5.9 u/s | 0.000000 | 0.9140 | 1.1160 |
| validator bot, level 1, no deaths | - | **1.1160 (clamped)** | 1.1160 |

**Honest about the last row.** In the rig the gait never needs the clamp. In the real game it does: the unclamped worst is about 2.5 units, so something there still throws a foot further than the walk does, and the clamp is what keeps it attached. I chased it a long way and did not isolate it -- what I ruled out: the plant itself (feet land a healthy 0.66-0.76 from the hip, measured at the moment of planting), the pose order (running the cycle after the pose changed nothing), and the start-of-run teleport (excluded from the measurement; it was the 9.9). **What this means in practice: a foot can never be drawn detached, but at speed it may be dragged into place rather than stepping cleanly.** Milko's eyes on the phone decide whether that reads.

**B -- readability from the game camera.** Legs thicker (0.34 -> 0.50 wide), set wider apart (HIP_WIDTH 0.46 -> 0.60) so they clear the body's silhouette instead of hiding under it, darker (8 % -> 22 % below the body's median), bob 0.05 -> 0.085 of HEIGHT and the footfall squash 0.04 -> 0.065. "Longer" is not free: the visible part of a leg is the gap between the belly and the floor, so the section-1 cap was raised from -0.620 to -0.575 (0.390 -> 0.445 above the floor, 14 % more leg). Re-checked: 2 556 vertices lifted, every one still inside the stub box.

`docs/screenshots/m-legs-before-after.png` is the pair, the same instant of the same stride (t=2.42, phase 0.123, same foot down) at the game camera's own angle, lens and distance.

**And an honest verdict on it: the improvement is modest.** At game distance the whole creature is about 105 pixels tall and a leg is ten of them, so thickening it 50 % moves it from nearly invisible to barely visible. What will actually sell contact is the thing Milko already suspected -- a shadow under the feet (brief 6 section 2), scoped below.

### Phase A brief 5, sections 2-5 -- the creature walks (2026-09-21)

`rules.gd` and `player3d.gd` are untouched, and so are `fairness.gd`, `placement.gd`, `hazard_math.gd`, `lap_gen.gd` and every level file. The only game file besides `creature.gd` is one line in `track_test.gd` adding the dust emitter to the prewarm list. **Section 6 (the tail) is NOT done -- it needs Milko's call, see below.**

**The no-slide number: MAX FOOT DRIFT DURING STANCE = 0.000000 units**, walking straight, turning and strafing (`tools/shot_walk.gd -- slide=1`, 45 stances each). Not "small": zero, and zero by construction -- nothing in the stance branch writes the foot's position at all.

Screenshots: `docs/screenshots/m-walk-cycle.png` (eight stills across one stride, sampled by PHASE so it really is one stride end to end), `m-walk-game.png` (the game camera), `m-jump-tuck.png`, `m-idle-feet.png`.

**How it works.** The cycle is driven by DISTANCE TRAVELLED, never by a timer. A planted foot does not move while it is planted, and standing still cannot run the cycle because standing still covers no distance. Two consequences fall out for free: the hit-stop needs no special case (a frozen world moves the player nowhere, so the legs hold by themselves), and the creature can never moonwalk.

**Measured, then sized to fit.** The brief's starting numbers do not close on this model, and the rig says why:

| | brief | built | why |
|---|---|---|---|
| ground speed at full input | assumed | **3.9 units/s** | measured in the real game |
| stride at full speed | 1.8 | **1.4** | gives 2.8 cycles/s = **5.6 footfalls/s**, the "fast scurry" asked for |
| plant point | half a stride ahead of the hip | **a quarter** | a foot is planted for half the cycle and the body covers half a stride in that time, so a quarter ahead is what sits it symmetrically about its hip. Half would put the foot always in front and never behind |
| leg / hip height | 0.42 / at the belly | **0.52 / 0.52** | at full speed the foot ends 0.44 from its hip; a 0.42 leg from a 0.44 hip has to span 0.68 = 1.6 rest lengths, and the capsule visibly comes off the body |
| stretch clamp | 1.3 | **1.45** | a safety net now, not a working limit: the gait needs 1.31 and never reaches it |

**Two bugs the rig caught, both from the cycle being distance-driven:**
- **A corrective step could never finish.** Stopping is when the feet tidy up under the hips -- but the step that takes them there was driven by distance, and a stopped creature has none. The foot hung in mid-air for ever. The settle now runs on its own 0.18 s clock.
- **The parked cycle fought the settle.** With the phase frozen, the stride loop kept dragging the swinging foot back onto its arc and undid the corrective step the moment it finished. Standing still now PARKS the cycle instead of merely stalling it.

**Acceptance:** layout hashes of levels 1-6 **identical** (`4db8f95b…`, `55a53537…`, `ac320116…`, `5701d3f6…`, `70ba1a40…`, `489da92b…`) · **validator bot deaths=0** both on level 1 (`level=1 fps=60`) and across laps 0-2 of the endless run (`endless=1 laps=3 fps=60`, min_fps 59) · at bar 2 of level 1 the frame carries **8 more draw calls** than before the brief (two legs and the dust emitter) and slightly fewer triangles.

**Section 6, the tail -- Milko's call, not started.** The brief wants tail vertices pushed sideways by a damped spring. This model has no tail: it has **two rear flippers** (the same surprise as section 1, where the "arms above the equator" turned out to be four flippers below it). A z-range sway would swing both flippers together, which is a different idea from the one the brief describes and worth deciding rather than improvising.

### Phase A brief 5, section 1 -- the baked legs are melted (2026-09-21)

Screenshots: `docs/screenshots/m-body-front.png` / `-side.png` / `-below.png`, made by `tools/shot_creature.gd` (`melt=0` renders the same three with it off, for the A/B). **Section 2 (the legs) is NOT started.**

**No scar from the game camera.** From directly underneath there is a faint ghost of the two old soles -- two soft circles and a slightly ragged arc on one of them -- but the game camera looks DOWN at the creature from behind (pitch ~54 degrees) and the belly is never in view, not even mid-jump with the spin: checked on a real frame (`bar=2 level=1 jump=1`). Front and side are clean: a round one-eyed body, four flippers, a smooth underside, nothing hanging down.

**The brief's method could not work on this model, and the measurements say why.** It asked for a body ellipsoid, with everything below the equator and outside it projected back onto it. Three things the model does not do:
- **The belly IS the stubs.** Excluding them, the body has NO surface at all below y -0.547 inside a horizontal radius of 0.6. There is nothing underneath to melt onto. Any ellipsoid large enough to cover the stubs either sits above the body's real underside -- tried it, it shredded the flippers, the tearing is what a hard per-vertex rule does at its own boundary -- or passes below the stubs and shortens them by 17 %, which is invisible.
- **The model has SIX limbs**, not two: two front flippers, two rear flippers, two leg stubs.
- **The flippers hang BELOW the equator** (y -0.475..-0.031; the fitted equator is y 0.027), so the brief's "the arms sit above the equator, exclude the tail by its z range" does not hold: a plain below-the-equator rule reaches every limb the creature has.

**What was built instead** (same idea, different surface): a **cap** is closed over the stubs -- a dome that meets the body's real underside exactly where the stubs end, so there is no boundary to tear, and domes gently down from there. Solved from three measurements, not chosen:

| measured | |
|---|---|
| the stubs live inside horizontal radius | **0.62** of (x 0.0, z 0.065) |
| the body's real underside at that radius | **y -0.517** |
| the new belly bottoms out at | **y -0.620** (the stubs reached -0.938) |
| -> cap ellipsoid | centre y **-0.340**, y radius **0.280**, horizontal radius **0.800** |

A vertex inside that radius and below the cap is lifted onto it, and its normal is set to the dome's, so the shading has no seam either. Checked against all 26 769 vertices of the mesh: **2 510 are lifted (median 0.150, max 0.373 units) and every one of them is inside the stub box** -- not one body or flipper vertex moves. That is what makes it seamless, and it is a property that can be re-checked rather than eyeballed.

The GLB is untouched, as the brief requires; `MELT_ON := false` in `creature.gd` turns the whole thing off. **Milko's call still stands open**: if he wants the ghost on the underside gone rather than merely unseen, the brief's fallback is a regenerated body-only model.

### What those four commits were (2026-09-21, all now confirmed on the phone)

1. **The verdict fingerprint an export can match** (`4d7e9f4`). `LapGen.source_hash()` no longer md5s the layout SCRIPTS -- an export ships them compiled (`placement.gdc`), so that hash could never match the one `lap_stats.gd` stamped from the readable sources, and every device rejected `levels/verdicts.json` and validated every lap live. It is now `LAYOUT_VERSION` + `Fairness.VERSION` + the two JSON data files (the only things shipped byte for byte). **Bump `LapGen.LAYOUT_VERSION` whenever placement / rules / hazard_math / fairness change what a lap looks like, then re-run `tools/lap_stats.gd -- laps=0-9 write=1`** -- and forgetting is caught, not trusted to memory: where the sources are readable (the editor and every tool, i.e. everywhere a verdict is made) `stored_verdict()` also compares the scripts and refuses the file if they moved without a bump. Verified both ways: `FROM shipped` on every lap tested and `validate 0.0 (cached)` on the load line; tampering the recorded script hash makes it refuse and fall back to live. The regenerated file is byte-identical except the fingerprint.
2. **LOADING is said under the rotate prompt** (`bd79823`). `ui.gd` gained one optional line (`portrait_note`) drawn below ROTATE YOUR PHONE; `track_test` sets and clears it. **The glass controls cannot be touched by this**: the portrait branch of `_draw()` returns before the HUD and the controls are drawn at all.
3. **The drift gate measures the change, not the raw gap** (`115eef3`). `DRIFT_IGNORE_S` tested the absolute number, so the phone's constant -1374 ms tripped it every frame and the correction was off on the only device it is for. Now gated against the settled baseline, as its own comment always claimed.
4. **GPU step 1b: cheap pillar copies** (see below).

### GPU step 1b -- measured, before / after at level 1 bar 11

| | before | after |
|---|---|---|
| gate pillars | 37 meshes, **148 000** triangles | 37 meshes, **42 916** |
| in the frame | 130 660 triangles, 331 draw calls | **87 958 triangles, 171 draw calls** |

Only `i == 0` -- the pillar forming the edge of the opening, the one whose inner face IS the gap -- keeps the full model. Everything further out is wall and gets a cheap copy: **108 triangles instead of about 4 000**, and the draw calls roughly halve as a bonus.

The copy is not modelled or guessed, it is **measured from the real mesh at load** (`Props.low_mesh`): for each of 7 heights it takes the model's own vertices near that height and asks how far the shape reaches in each of 8 directions, then intersects those to get one convex ring that hugs the real cross-section. Stacking the rings gives the real silhouette, faceted. Vertex colours come from the same vertices, so it keeps the bake's colouring and needs **no new material -- nothing to add to `prewarm.gd`**. If the art is replaced it needs no attention.

Why not Godot's own mesh LOD: `generate_lods=true` is on in the `.import`, but mesh LOD does not run in the **Compatibility** renderer, which is what the web build uses. Another "works here, does nothing on the phone" trap.

**Known, not fixed: `tools/shot.gd` is flaky now that loads are fast.** Its clock and the run's clock disagree after a cached load, so it can report `bar=11` while the run is at bar 0, and it used to save a black LOADING frame. It now refuses to save unless the world is actually up (`state == RUN`), which stops the black frames; the wrong-bar mismatch is untouched and older than today. The triangle figures above are safe from it -- they are counted by walking the scene, not read off a frame.

### The three findings from that test (all now fixed above; kept for the diagnosis)

1. **The shipped verdicts can never be trusted in an exported build.** `LapGen.source_hash()` md5s four `.gd` files; the exporter ships them COMPILED (`placement.gdc` is in the pck next to the name `placement.gd`, `script_export_mode=2`). So the hash the phone computes can never equal the hash `tools/lap_stats.gd` stamped into `levels/verdicts.json` from the readable sources -- the file is rejected on every device and every lap validates live. **That is 4.6 s of the 6.5 s load**, and the live result was identical to the shipped one (1 pass, 0 cleared). The check itself is correct and must not be weakened (a stale verdict = an unproven lap). Fix: fingerprint what survives export -- the two JSON data files (verified byte-identical in the pck) + a hand-bumped layout version, with `lap_stats.gd` failing loudly if the scripts changed without a bump. On the Mac the hash matches (`ec646cf3540a`), which is why nothing ever caught it -- another instance of the standing rule: **a path that only runs in an export has been tested by nothing here.**
2. **The LOADING word is on screen but nowhere near the eye.** Nothing covers it: `ui.gd`'s portrait branch draws only two lines of text and returns, and `Status` is a sibling label that draws after it. But ROTATE YOUR PHONE is big, cyan and centred while LOADING is small, gold and 70 px from the top edge -- and the whole 6.5 s ran in portrait (the load line recorded 1179x2379). Fix: say it under the rotate message, where the eye already is. **That edits `ui/ui.gd` = the glass-controls file, so it needs Milko's go-ahead** (one line inside the portrait branch, nothing near the controls).
3. **The drift correction is switched OFF on the phone, silently.** `audio -1374` is the device's CONSTANT reported offset and is meant to be ignored (SYNC_OFFSET_S was tuned by ear on top of whatever the device reports) -- that part is by design, and is why nothing sounded wrong. But `DRIFT_IGNORE_S` (0.25 s, "a gap this big is a glitch, not drift") tests the RAW gap, not the change since the baseline, so 1.374 s trips it on every frame and `_follow_audio` returns before correcting anything (`(+0)` confirms it). The thing it protects against -- audio slipping over a long deathless run -- is exactly what an endless run is. On the Mac the offset is 15-60 ms, so the gate never fired here. Fix: gate on `d - _drift_base`, one line.

## Earlier phases — moved out

Everything before the current phase now lives in **`docs/PHASE_LOG.md`**: the GPU and
load instrument job, the Phase E endless-run report, the frame-meter / "screen jumps"
report, Phase A briefs 1-4, and the addendum-4 overnight report. This file is the
current snapshot; that one is the history.


## What this is

A gray-box test of one idea: **each level is a song**. No art, flat colours.
Shape of play per `PHASE_R_ADDENDUM_1.md`, first two minutes per
`PHASE_R_ADDENDUM_2.md` (camera target: `docs/concept/field_monolith.png.png`,
the double extension is how the file arrived):

- **The song drives the world, not the player.** A *window* (the strip of
  field on screen, 2.5 bars deep) scrolls forward at song speed. The player
  runs freely inside it in x and z, faster than the scroll, plus jump.
  The window's back edge is drawn as a thin cyan **death line** across the
  field (`Rules.death_line`); cross behind it and the beat caught you.
- **Field is 18 wide (nine tiles).** Camera high and back from the window
  centre, `(0, 17, -10)`, FOV 50, so the whole width and two-plus bars are
  in frame on a phone in landscape.
- **Position of the window is time.** `z_back = song_time * scroll_speed`.
  One bar of music is 8 units of field, one beat is one tile-row.
- **Death rewinds the song** to the last checkpoint. Window, plates and
  hazards re-derive themselves from the new time; nothing has a timeline.
- **The 16-second intro is the run-up.** Field visible, hazards inert, move
  and jump freely. Everything arms on the first downbeat (16.6 s).
- **Colour meaning is unchanged:** magenta = will kill you, cyan = safe,
  amber = goal / checkpoint / notes.

## Level 1 is a curriculum (addendum 3: concrete before abstract)

`placement.gd` builds level 1 wave by wave (`Placement.LEVEL1`), shaped by
the level's knobs in `Rules.LEVELS` (printed at level start). Nothing can
kill you before it has shown itself:

| Bars | Wave | What |
|---|---|---|
| intro (0-16.6 s) | rehearsal | the bar-1 gate's opening moves on each bar of the extrapolated grid, warning colour, nothing lethal |
| 1-8 | doorways | a gate in bars 1, 3, 5, 7 (bar 1 = demo, `GATE`), opening 5 units, jumps once per bar; one one-tile pit in each of bars 2, 4, 6, 8; plain rows before and after every gate |
| 9-16 | breather | open floor, notes, checkpoint at 9 |
| 17-24 | thrown | bar 17 volley demo (`VOLLEY`), bar 18 slammer demo (`SLAM`), then one thrown hazard per bar |
| 25-31 | breather | checkpoint at 25 |
| 32-40 | walls | bar 32 sweeper demo (`WALL`); one sweeper per bar at most, gap 5 units, plain rows either side; one gate allowed |
| 41-48 | breather | checkpoint at 41 |
| 49-56 | orbiters | bar 49 demo (`ORBIT`); single orbiters only, gates allowed |
| 57-64 | floor | bar 57 `row` demo (`FLOOR`), bar 59 `block` demo; plates cover at most 4 tiles of a bar, warn a full bar, fire on the downbeat |
| 65-78 | outro | one already-shown hazard every other bar, breather density, ends on the goal |

Hard rules the generator enforces (push_error on violation): never two
hazard types in one bar, plates never before the floor wave, no
beat-rate patterns (`checker`, `spiral`, `column_wave`) in level 1, and
nothing lethal before its demo bar, per type AND per plate pattern.

**Hazard rate.** Hazards act once per PERIOD (`BeatClock.period_beats`,
from the level's `hazard_rate` knob): one bar on level 1 (~2 s at 117
BPM), half a bar or one beat on later levels. The song and the scroll
never change, only how often hazards do something. A hazard warns for
one full period before it fires. Gates jump, sweepers cross, orbiters
revolve and plates fire once per period; volleys and slammers run a
two-period cycle (warn, fire).

**Knobs** (addendum 3 section 4, `Rules.LEVELS`): `hazard_rate`,
`plate_coverage`, `plate_patterns`, `gate_opening`, `sweeper_gap`,
`types_per_bar`, `orbiter_pairs`. Level 1 = bar / 0.12 / [row, block] /
5 / 5 / 1 / false. Gap and opening widths are in world units (a tile is
2 units). Levels 2-30 are meant to be rows in that table.

A demo hazard runs its full behaviour in the warning colour and never
kills; the creature's eye locks onto it and one glass word shows above the
field for that bar.

**Level 1 has no lives** (`Rules.LEVEL`, `Rules.lives_enabled()`): death =
0.25 s freeze, rewind to checkpoint, continue; no death screen, no life
counter. Lives and the share screen start at level 2 (not built).

**Progress bar** (`hud.gd`): glass bar across the top, fill = song time /
duration, amber ticks at checkpoint bars, a white "best" marker at the
furthest point reached, persisted per level in `Progress.best_song_time`.
On death the fill jumps back; the best marker stays.

## The field and its hazards

The floor is a 9 x 4 grid of 2 x 2 tiles per bar (nine columns, one row
per beat). Tiles are **pulse plates**: dark magenta = armed (fires at the
next period start), bright magenta = lethal now, cyan = safe. Level 1
plates are an explicit tile list (`row` segment, 2x2 `block`); the
beat-rate patterns `checker`, `column_wave`, `spiral` are level 3+. The
one plate rule is `Rules.plate_state()`. Plus:

- **Sweeper** — full-height wall with a gap (`sweeper_gap` units) crossing
  the field once per period (and back the next), locked to the period starts.
- **Gate** — full-width wall at the front of a bar with an opening
  (`gate_opening` units) that jumps to a new seeded x at every period
  start. The row before it and the row after it are always plain: nobody
  has attention for plates while threading a gate.
- **Orbiter** — a cyan pillar with a magenta orb circling at radius 3, one
  revolution per period. Level 2+ may use the opposite-spin pair.
- **Volley** — an orb fired from one edge along one tile-row, crossing the
  field in one period; the period before, a dark line along the row and a
  muzzle block at the edge warn you. Lethal only on contact; low enough to
  jump (radius 0.75, so the top sits under the jump apex).
- **Slammer** — one-tile bar that drops at the start of its firing period
  (every other period), bright for the whole period before; jumpable when
  down. Volleys and slammers are the "thrown" family.
- **Pits** — missing tiles. Jumpable. No side walls: off the edge you fall.
- **Notes** — amber orbs on the riskier route. +1 note each, combo x1..x4
  for consecutive notes without dying. The goal label prints notes / combo /
  deaths / score.

Density per bar comes from the beatmap's energy (gauntlet / pressure /
breather / rest); type choice is a seeded weighted pick biased by the bar's
dominant band. Checkpoints sit on the first breather bar of a section.

## Death rules, death log, validator, autoplayer

- **One place decides death:** `Rules.death_cause()` in `rules.gd`. Plates,
  hazard boxes, gate crossings (a gate is a zero-thickness plane in the
  rules: you die by crossing it outside the opening, never by "being inside"
  the wall, so the opening jumping can never catch you), the back edge and
  falling. Meshes are visual only.
- **Death log:** every death prints one `DEATH ...` line (song time, bar,
  beat, phase, player position, killer type and position, whether the rules
  call that spot lethal, the window's back edge, and any hazard between the
  camera and the player). Kept in every build; on the web build it lands in
  the browser console.
- **Fairness validator:** `fairness.gd` runs on the generated layout in
  `Field.build()`. For every beat there must be a safe tile in the window
  that a player can actually reach from a safe tile of the previous beat:
  stand, walk at player speed, wait — every sample checked against the plates
  and hazards at that exact time, with a wider-than-real player box. A bar
  that fails is re-rolled (with the bar before it). Failures go to the error
  log AND the on-screen bottom line. The verdict is cached per device
  (`user://fairness_v*.json`); bump `Fairness.VERSION` when rules change.
- **Headless autoplayers** (`tools/autoplay.gd`, real time, 30 fps cap):

  ```
  godot --headless --path . -s tools/autoplay.gd -- bars=99 mode=validator
  godot --headless --path . -s tools/autoplay.gd -- bars=99 mode=human seed=3
  godot --headless --path . -s tools/autoplay.gd -- bars=99 mode=human level=6 seed=3 maxdeaths=20
  godot --headless --path . -s tools/autoplay.gd -- bars=5 mode=naive
  ```

  `level=N` picks the level (levels/curriculum.json). Bots always play
  WITHOUT lives (`Rules.LIVES_OVERRIDE = 0`): they measure the level, so
  a run rewinds to the checkpoint on every death like level 1 does.

  `validator` follows the validator's plan and must finish with `deaths=0`;
  any death is a place where the runtime and the rules disagree.
  `human` is the addendum-2 "five deaths" bot: notices a state change
  (a plate going dark, a gate jumping) 200 ms late but tracks moving
  walls and orbs like a person would, steps to the nearest tile that is
  safe when it lands by a walk that is clear all the way, 10 % of the
  time the second-nearest, waits in front of a wall and goes through
  the moment the gap fits, never goes for notes; seeded. Set
  `HUMAN_DEBUG=1` in the environment to print every plan it makes (`2` also explains every hold). `start_bar=N` jumps in at bar N the way a
  checkpoint rewind would, so one spot can be replayed in seconds. Acceptance: over 20 seeds, median deaths
  <= 5 and 90 % reach the goal within 8 deaths. `naive` replays the first
  phone report. Add `maxdeaths=N` to stop early. The summary line carries
  `min_fps`: if it is far below 30 the results are CPU starvation, not
  play — run fewer bots at once.

## Files

| File | Role |
|---|---|
| `beat_clock.gd` | autoload `BeatClock`. Loads the beatmap, owns song time, seek/pause, beat/downbeat/section signals, `SYNC_OFFSET_S`, scroll speed. Inert in the 2D game. |
| `rules.gd` | the addendum's constants, the per-level knobs (`LEVELS`), the one plate rule and the death rules |
| `hazard_math.gd` | pure "where is it / is it lethal at time t" for every hazard type — used by the nodes and the validator alike |
| `placement.gd` | deterministic layout from per-bar energy and band |
| `fairness.gd` | the mandatory validator |
| `field.gd` | builds tiles, slabs, hazards, notes, checkpoints, the goal gate; animates the plates; floor/pit queries |
| `hazard3d.gd` + `hazard_slammer/sweeper/gate/orbiter/volley.gd` | hazard nodes (pose only; math lives in hazard_math) |
| `player3d.gd/.tscn` | white capsule with a black eye that looks at the nearest coming danger; free movement + jump |
| `camera_rig.gd` | follows the window centre from (0, 17, -10), FOV 50, punch on downbeats |
| `track_test.gd/.tscn` | the run scene: lives, deaths, notes/score, checkpoints, death/goal |
| `level_select.gd/.tscn` | the Phase R main scene: glass grid of the 30 levels, 1-6 playable, unlock = previous goal reached |
| `../levels/curriculum.json` | one entry per level 1-30: the knobs (`Rules.level()`), see its `_readme` |
| `../tools/plan_stats.gd` | generate + validate levels headlessly in seconds: `godot --headless --path . -s tools/plan_stats.gd -- levels=1,2,3` (`PLAN_BARS=1` prints every bar, `FAIR_DEBUG=1` explains a fairness failure) |
| `../tools/shot.gd` | framing screenshot: `godot --path . --resolution 2400x1080 -s tools/shot.gd -- out=docs/screenshots/x.png bar=1 level=1` (or `scene=select`) |
| `flat_mats.gd` | the handful of unlit materials |
| `frame_meter.gd` | dev-only frame-time readout + the FRAME log line (`FrameMeter.note()`) |
| `prewarm.gd` | draws every material once behind TAP TO START so no shader compiles mid-run |
| `../tools/frame_probe.gd` | measures hitches, camera steps and clock evenness with the validator bot: `godot --path . --resolution 1200x540 --rendering-method gl_compatibility -s tools/frame_probe.gd -- level=1 bars=22` |

## Tuning knobs

- `BeatClock.SYNC_OFFSET_S` — if hazards feel late, raise it (0.030 → 0.060).
- `rules.gd`: `FIELD_WIDTH` (drop to 12 if patterns are unreadable on a phone),
  `WINDOW_DEPTH`, `PLAYER_SPEED_FACTOR`, `LETHAL_BEAT_FRACTION`.
- Density thresholds, band weights, note placement: `placement.gd`.
- Camera offset / FOV: `camera_rig.gd`.

## Input to the level

`assets/audio/fuffens_beatmap.json` + `assets/audio/fuffens_instrumental_vers.mp3`.
Placement is generated from the JSON, never hand-authored. A different song's
beatmap gives a different level with no code changes.

## The intro carry (fixed 2026-09-16)

Level 1's song has ~16.6 s before bar 1 and hazards are inert until then,
but the death line used to be live from t=0: a first-time player who had
not touched the controls yet stood still, the window rolled past them,
and they died about 1.5 s in, over and over, before the first downbeat.

Now, in `rules.gd`: **during the intro the back edge does not kill**
(`Rules.death_line()` is -INF before `hazards_armed_at`) and **the window
carries the player** instead (`Rules.carry_line()`: the player is never
left behind the back edge plus one tile, applied in `player3d.gd`'s tick).
On the first downbeat the death line arms one tile behind an idle player.
`Rules.min_z()` is the lowest z the player can occupy either way; the
validator and the bots plan against it, the death check reads
`death_line()`. The cyan edge line is drawn at `Rules.back_edge()` all
along, so nothing jumps on screen when it arms.
