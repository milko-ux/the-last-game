# THE LAST GAME — DESIGN HANDOFF (brand + store art)

Written by Code 2026-12-15 for Milko to design in the Claude desktop app.
Give this file to Claude there, with the creature renders and a game
screenshot. When a piece is done, put the files in `assets/brand/` (or
anywhere, and tell Code where) — Code wires them into the game and the
builds.

## The game in one line

A one-eyed lilac clay creature runs an endless cream-limestone runway above a
sea of clouds; the song is the level. Premium, calm, deliberate — "clean and
serious" (Milko on the new interface, 2026-12-14). **No AI slop.**

## The rules every piece follows

- **No AI-generated images.** Vector / typographic design, or our own renders
  (the creature PNGs below, game screenshots). Higgsfield is for concept
  references only, never for anything that ships.
- **Type: Geist** (words) and **Geist Mono** (numbers, small caps labels) —
  SIL Open Font License, fine for a logo. The in-game title is
  **"The Last"** in Geist Bold (700) + **"Game"** in Geist Light (300), tight
  letter-spacing (about −0.05 em).
- **Colours** (the interface, direction C):
  - ink `#15131F` (type on light) · paper `#F5F3FB` (the main button)
  - smoked glass `#17142A` at ~88 % · hairline white at 20 %
  - gold `#F3C06A` — the prize only, use sparingly · sage `#8FD0A2` — "on"
  - the creature's lilac ~`#B8A6E0` (lit) to `#7E6BB0` (shade)
  - the canyon sky: lilac `#B0A4D6` (top) → warm cream `#F7E2D0` (horizon); a
    warm low sun `#FFF4E2`; shadows are lilac, **never black**
  - the game's colour meanings are fixed: magenta = kills, cyan = safe,
    amber = goal — don't use magenta as a brand colour.

## What we need

| # | Piece | Size / format | Notes |
|---|---|---|---|
| 1 | **App icon** (the master) | 1024×1024 PNG, sRGB, **no transparency**, square corners | iOS rounds the corners itself. Must read at 60 px (home screen) and 29 px (Settings): one big shape, no text, no thin lines. This one file replaces Godot's robot on iPhone, Android and web. |
| 2 | **Android adaptive icon** (optional — without it Android uses #1) | foreground 432×432 PNG with transparency + background 432×432 PNG (or one hex colour); optionally a one-colour "monochrome" 432×432 | Android crops to a circle/squircle: keep everything important inside the **centre 264 px circle**. |
| 3 | **Logotype** (the wordmark "The Last Game") | SVG + PNG 2048 px wide, transparent; one for light backgrounds (ink), one for dark (paper) | Store pages, the share image, social, the launch screen. |
| 4 | **Logo mark** (the symbol alone) | SVG + PNG 1024×1024 | Instagram / TikTok profile picture (shown as a circle — keep it centred). Can be the icon's motif. |
| 5 | **Launch screen** (what shows while the game loads; today it is Godot's logo) | one PNG (the logotype or mark, transparent, ~1200×600) + one background hex colour | Code centres it on the colour on every platform. |
| 6 | **App Store screenshots** | 2868×1320 (landscape, iPhone 6.9"), 3–10 of them, PNG/JPG, no transparency | Real game frames (Code captures them from the phone at 2800×1260) + an optional short caption in Geist on each. |
| 7 | **Google Play screenshots** | 2–8, landscape **no wider than 2:1** (e.g. 2520×1260 or 1920×1080) | The phone's frames are 2.22:1 — crop them. |
| 8 | **Google Play feature graphic** | 1024×500 PNG/JPG, no transparency | Required by Play: the banner on the store page. |
| 9 | **Google Play store icon** | 512×512 PNG | Usually #1 scaled down. |
| — | App preview video | 15–30 s | Later (step 6 store pages): from game captures. |

**Not design (Code + Milko, later):** the privacy policy text (must describe
the play stats), the store description, App Privacy / Data safety answers.

## The raw material Code supplies

- **Creature renders** from our own 3D model (Blender), 2048×2048 PNG with a
  transparent background, in `../the-last-game-build/design/`:
  `creature_peek.png` (rising from the bottom edge, looking at you),
  `creature_eye.png` (close, the eye big), `creature_full.png` (the whole
  creature with its shadow). More angles on request.
- **Game screenshots** from the Nothing Phone on request (menu, a run, the end
  screen).
