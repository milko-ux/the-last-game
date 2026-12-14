# STEP 6 BRIEF — MEASURING RETURNS ("do testers come back?")

Written by Code 2026-12-14, after Milko's go ("C measuring returns is really
important, let's get started with that asap"; the question's wording: "okey").
Roadmap step 6's "done when" is *testers keep coming back* — today nothing can
say whether they do. Build it in the sections below, one commit each.

## Why it needs a question first

Today the game only talks to Talo for players who create an account; guests
send nothing (`autoload/talo.gd`: "Guests never generate network traffic").
Most testers are guests. Counting the days someone plays is personal data under
the GDPR, and keeping an ID on the phone for it needs consent (ePrivacy), so the
player is ASKED, once, and NO is a real answer. `autoload/consent.gd` is the
single source of truth for consent; the stats answer lives there too.

## 0. This brief

## 1. The question (nothing is sent yet)

- `Consent` gains the stats answer: `stats` (`-1` not asked, `0` no, `1` yes),
  the date, the text version (`STATS_VERSION`), and `device_id` — 32 random hex
  characters made on YES, deleted on NO (a later YES is a new, unlinked ID).
- **The menu asks once**, the first time it opens with the answer unset (the
  first launch goes straight into a run, so the menu after the first game over):
  a card over the menu —
  **HELP TEST THE GAME?** · *Send anonymous play stats: the days you play, how
  many runs, your best distance. No name, no account. Change it any time in
  SETTINGS.* · **YES, SEND** (the main action) · **NO THANKS**.
- **SETTINGS** gains a row **PLAY STATS  ON / OFF** (the sheet grows to fit).

## 2. The note (what is sent, and when)

- `Talo` (still the only file that talks to the internet) gains
  `send_play_note()`: when the answer is YES and a key is configured, it
  identifies the device as a Talo player (service `device`, identifier
  `device_id` — no name) and posts ONE event, `app_open`, with props
  `build` (version), `platform` (iOS / Android), `days` (days since the first
  launch), `runs` (runs played in total), `best` (best distance this season, m).
- Sent once per app start (and right after a YES). Never blocks, never shows an
  error; a failure is one black-box line.
- **Cable / debug builds mark their events as dev builds** (`X-Talo-Dev-Build:
  1`), so Milko's own testing never counts as a tester.
- `Progress` gains `first_day` (the date of the first launch; an older save gets
  the day it first runs this build) and `runs` (counted at each run's start).
- The game's access key needs `write:events` (Milko adds it in the dashboard,
  2026-12-14). `docs/TALO_SETUP.md` is updated: the key's five scopes and why.

## 3. The answer (a tool on the Mac)

- `tools/returns.py` reads the `app_open` events back through Talo's **Admin
  API** with a SEPARATE admin key that never ships: `~/.thelastgame/talo_admin_key`
  (outside the repo). Dev-build events are left out unless `--dev`.
- It prints, per start day: how many testers started, how many came back the
  NEXT day, how many came back within the first WEEK — and one line per tester
  (first day, days played, runs, best, build).

## 4. Proof, and Where we are

- A live check: a debug build's note reaches Talo and the tool reads it back
  (with `--dev`).
- The question and the settings row on the Nothing Phone (cable build) — Milko.
- README "Where we are", ROADMAP step 6, CLAUDE.md (the repo map).

**Proof (2026-12-14):** `tools/stats_check.gd` PASS (identify + event, a
`check-` device, dev-flagged); `tools/returns.py --dev` read it back about
5 minutes later (Talo batches events). On the Nothing Phone Milko answered
YES; the black box shows "play stats sent: day 0, 0 runs, best 567 m (dev
build)" at app start and again on the next start; his note arrived in
Talo. Settings' Play stats switch turns it off and on. Shipped to testers
in 0.11.0 (TestFlight, 2026-12-14). **Done.**

## Open, later

- The privacy policy (step 6, store basics) must describe the stats: what, why,
  how long, and how to ask for deletion (by the ID, from the dashboard).
- Apple's App Privacy label / Google's Data safety: "Usage data — product
  interaction, not linked to identity, not used for tracking".
