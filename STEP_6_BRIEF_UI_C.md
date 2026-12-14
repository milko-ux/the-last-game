# STEP 6 BRIEF — THE INTERFACE, DIRECTION C ("Instrument")

Written by Code 2026-12-14. Milko on the Nothing Phone: the menu "looks really
really AI-slop", the buttons "look like old JavaScript from a 2000 website" —
"let's get this game looking like 2035: motion graphics in the main menu,
buttons that look crisp, have some motion when you press them, and the
settings menu needs to look sharp, modern, intentional." Three directions were
mocked over the real canyon frame (the menu lab artifact,
https://claude.ai/artifact/7Ekf9U6XEejzBGTAqDF7LG); **Milko picked C**, and
**v2 of the register button**, and said **yes** to the register button on the
end screen too. Build it in the sections below, one commit each.

## What C is

- **Smoked-glass panels** (a dark, slightly see-through plum-black) with a
  1.5 px hairline edge, radius 12. No gloss, no lip, no drop "capsule".
  (The mockup's real blur costs frame time on a phone: a darker tint instead.)
- **Type: Geist and Geist Mono** (SIL Open Font License, shipped in
  `assets/fonts/` with the licence). Geist for words, Geist Mono for every
  number and every small label. Tight negative tracking on big words, wide
  tracking on small mono labels. Ink type straight on the pale sky for the
  title; white type in panels.
- **One main action per screen, paper-white** with ink type (PLAY, YES).
  Gold only for the prize (the season, the register button's rank number).
  Sage for "on". The run's colour meaning is untouched (magenta kills, cyan
  safe, amber goal).
- **Motion:** screens arrive on a stagger (fade + rise; the mockup's blur-in
  is a fade on the phone), PLAY has a slow light sweep and its arrow nudges,
  the teaser's dot breathes, a press tightens the button (press.gd's squash,
  smaller) and brightens its edge, panels slide in. Never in the way: every
  tap target is live from the first frame, as today.

## 0. This brief

## 1. The type and the kit (`prototype/hud.gd`, `assets/fonts/`)

- Geist + Geist Mono variable fonts in `assets/fonts/` (+ `OFL.txt`). The
  game's default font becomes Geist (`ThemeDB.fallback_font`), so every label,
  LineEdit and old call site changes at once; `Hud.bold()` is Geist 700.
- `Hud.capsule_button` / `Hud.button` / `Hud.style` / `Hud.card` redrawn in C
  (same signatures, so every screen follows): flat smoked glass or paper,
  hairline edge, radius 12, pressed = brighter edge.
- New kit pieces: `Hud.mono()`, `Hud.switch()` (a thin track, a sage knob that
  slides), `Hud.rise()` (the stagger's fade + rise), a spark burst.

## 2. The menu

- Title top-left, ink on the sky: mono kicker `ENDLESS RUN · SEASON 01`,
  then **The Last Game** big (Game in a light weight).
- Profile chip top-right (glass, the name, a gear).
- Season panel bottom-left: `THIS SEASON` in gold mono, the line, the gap in
  mono, and a thin gold meter (your best against #1's).
- PLAY bottom-right: paper-white, `Play` big, mono `LAP 0 / × 1.08` on its
  right (the real start lap and start speed), the light sweep.
- The scarf teaser over the creature: glass, mono, a breathing sage dot.

## 3. Settings, the stats question, the register button

- SETTINGS: a glass panel sliding in from the right; rows EFFECTS / MUSIC /
  PLAY STATS with mono sub-labels and switches; the name field and
  RANDOM / EDIT; the account row.
- **The register button (v2):** the prize as one big number — `#N` in gold
  mono that rolls down like an odometer (#9 → #N) each time SETTINGS opens;
  one short gold spark orbiting the hairline edge; `567 M · ONE PLAYER AHEAD`
  (mono), **Claim your spot**, `register · free · 20 sec`; a paper-white arrow
  circle. N comes from the board's page 0 and the player's best; no best or not
  on page 0 → **Get on the board** with no number. A press tightens it and
  flashes the edge; the lift bursts white-and-gold sparks, then opens the
  account panel. A signed-in player sees a quiet glass ACCOUNT row instead.
- The stats question: the glass card, mono kicker, the two buttons (YES
  paper-white, NO glass).

## 4. The other screens

- The end screen in C, and **the register button on it** when the player is
  not signed in and this run would make page 0 of the board.
- Pause, the count-in, the leaderboard screen, the account panel: through the
  kit, with layout touch-ups where the new type needs them.

## 5. Proof, and Where we are

- Phone screenshots (Nothing Phone, cable build): menu, settings, the stats
  question, the end screen, pause, the leaderboard. Frame time on the menu
  and in the run unchanged (flat 16.7).
- Then the iPhone 0.11.0: built and uploaded only after Milko's OK on the
  phone — the speed ramp, the stats question, 3 lives and the new interface in
  one build.

**Proof (2026-12-14):** Milko on the Nothing Phone: "Everything looks good
now. Great update, feels clean and serious." One note, fixed (`5b0324f`):
the scarf tag over the creature's head took too much room — it sits on
PLAY now, right-aligned, shorter. The phone's black box over his test:
the menu a flat **16.7 ms**, `mem` **81 MB** (the new fonts cost nothing
measurable). **0.11.0 uploaded to TestFlight 2026-12-14** (export-release,
archive 0.11.0 / build 0.11.0, `se.karrot.thelastgame`). **Done.**

Asked and parked (Milko 2026-12-14): a small hat at 3 km with a second
tag. Waits for ROADMAP step 7 (outfits) — the roadmap's hat is already the
golden top hat for the leaderboard's top 3, and 3 km is ~5× the best run
on the board (609 m).
