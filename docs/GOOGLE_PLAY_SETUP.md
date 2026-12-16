# Google Play — from "Create your first app" to a closed test

Written 2026-12-16 for Milko's **personal** Play Console account. Play's menus move
around now and then: if a button below has a slightly different name, look for the
closest match in the left-hand menu.

**Why a closed test at all:** a personal account made after 13 Nov 2023 can only
publish to everyone after a **closed test with at least 12 testers who stay opted in
for 14 days in a row**. Then Play unlocks "Apply for production" on the Dashboard.
Testers who install and actually play count for more than testers who only opt in —
ask them to play a few times during the 14 days.

---

## What you have on the Mac already

| What | Where |
|---|---|
| The Play build (AAB) | `../the-last-game-build/android/TheLastGame.aab` — made by `tools/package_android.sh` |
| The upload key + its password | `~/.thelastgame/android/` (`upload.keystore`, `upload_keystore_password.txt`, `README.txt`) |
| Store icon 512×512 | `../the-last-game-build/store/play_icon_512.png` |
| Feature graphic 1024×500 (a stand-in: the launch screen on cream) | `../the-last-game-build/store/play_feature_graphic_1024x500.jpg` |

**Back up the upload key today:** copy BOTH files in `~/.thelastgame/android/` into
your password manager (as attachments) and onto one offline drive. Never into git,
Dropbox-shared folders or a chat. If it is ever lost, Play can reset it
(Test and release → App integrity → "Request upload key reset"), but that takes days.

**Still missing before the test can go out** (Play blocks "Send for review" without them):
1. **Two phone screenshots** — take them on the Nothing Phone (Power + Volume down) in a
   run and on the menu. Play wants landscape no wider than 2:1: the phone's frames are
   2.22:1, so Code crops them (send them over and say "crop for Play").
2. **A privacy policy at a public web address**, plus a **web address where a player can
   ask to delete their account** (the game lets players register, so Play requires it).
   Code can write the text; you decide where it lives (see step 6).

---

## Step 1 — Create the app

1. Open https://play.google.com/console and sign in.
2. Click **Create app**.
3. **App name:** `The Last Game`
4. **Default language:** English (United States) – en-US.
5. **App or game:** Game.
6. **Free or paid:** Free. (Free can never become paid later. Rewarded ads and
   purchases inside the game are still allowed in a free app.)
7. Tick both declarations (Developer Program Policies, US export laws).
8. Click **Create app**.

## Step 2 — Set up the app (the Dashboard checklist)

The Dashboard now shows **"Set up your app"** with a list of tasks. Do them in this
order; each opens a form, ends with **Save**, and gets a green tick.

### 2a. Privacy policy
Paste the privacy policy URL (step 6). Save. *Do this one last if the URL isn't ready.*

### 2b. App access
Choose **All functionality in my app is available without any access restrictions**
(a guest can play everything; registering is optional). Save.

### 2c. Ads
**No, my app does not contain ads.** (True today. When the rewarded video ads arrive,
come back and change it to Yes before that build is uploaded.) Save.

### 2d. Content rating
1. Click **Start questionnaire**. Email: yours. Category: **Game**.
2. Answer truthfully. What is true for The Last Game today:
   - **Violence:** a cartoon clay creature is squashed or falls; no blood, no humans, no
     weapons → answer the cartoon / fantasy violence questions honestly ("yes" only to
     the mild, unrealistic kind).
   - **Fear, sexuality, language, drugs, gambling:** No.
   - **Users can interact / user-generated content:** the leaderboard shows nicknames
     players type themselves → **Yes, users can see content other users made** (names
     only, no chat).
   - **Shares the user's location with others:** No (the country is one the player
     chooses to show, not GPS).
   - **Digital purchases:** No.
3. **Save** → **Next** → **Submit**. You get ratings per region (expect PEGI 3 or 7).

### 2e. Target audience and content
1. **Target age groups:** tick **13–15, 16–17, 18 and over**. Do **not** tick any group
   under 13: that puts the game under Play's Families policy (stricter rules for ads,
   accounts and data) — not worth it for the first release.
2. "Could your store listing unintentionally appeal to children?" → **No**.
3. Save.

### 2f. News app → **No**. Save.
### 2g. COVID-19 contact tracing → **My app is not a publicly available contact tracing or status app**. Save.
### 2h. Government app → **No**. Save.
### 2i. Financial features → **My app doesn't provide any financial features**. Save.
### 2j. Health → **My app does not have any health features**. Save.

### 2k. Data safety (the long one — answers that match what the game sends today)
**Data collection and security:**
- Does your app collect or share any required user data types? → **Yes**
- Is all of the user data encrypted in transit? → **Yes** (everything goes to Talo over HTTPS)
- Which account creation methods? → **Username and password** (the optional REGISTER)
- Delete account URL → the deletion web address from step 6
- Can users request that some or all of their data is deleted without deleting their account? → **No**

**Data types — tick these, nothing else.** A guest sends nothing (the game only reads the public board), so every type is optional:
| Data type | Why the game has it | Collected / shared | Optional? | Purposes |
|---|---|---|---|---|
| Personal info → **Name** | the player name of an account, shown on the leaderboard | Collected | **Optional** (only if they register) | App functionality, Account management |
| Personal info → **Email address** | only if a player registers and types one for password recovery | Collected | **Optional** | Account management |
| Personal info → **User IDs** | the account's Talo ID; the random device ID for play stats | Collected | **Optional** | App functionality, Analytics |
| Personal info → **Other info** | the country a player chooses to show next to their score | Collected | **Optional** | App functionality |
| App activity → **Other user-generated content** or **In-app actions** | distance scores (accounts); the play stats (runs, best, days since first launch) | Collected | **Optional** | App functionality, Analytics |

For each: **Shared with third parties → No** (Talo is our service provider, which Play
does not count as sharing), **processed ephemerally → No**.
Then **Next** → **Save**. Preview the safety section; it should read "No data shared
with third parties · Data is encrypted in transit · You can request that data be deleted".

## Step 3 — Store listing (Grow users → Store presence → Main store listing)

- **App name:** `The Last Game` (30 characters max)
- **Short description** (80 max), a suggestion:
  `One endless run. The song is the level. How far can you get?`
- **Full description** (4000 max): Code drafts it with you, or write your own; Play
  rejects keyword lists, "best game ever"-style claims and other games' names.
- **App icon:** upload `play_icon_512.png`
- **Feature graphic:** upload `play_feature_graphic_1024x500.jpg`
- **Phone screenshots:** your 2+ cropped screenshots
- Under **Store settings** (same menu): App category **Game → Arcade** (or Music),
  contact email (shown publicly — use a project address if you have one), Save.

## Step 4 — Confirm the package name, then upload the first build

**Stop and confirm:** the first upload locks the package name forever. The build uses
**`se.karrot.thelastgame`** — the same as the iPhone app. If you want that, go on.

1. Left menu: **Test and release → Testing → Closed testing**.
2. Play makes a track called **Closed testing - Alpha** — click **Manage track**
   (or **Create track** → name it `Friends`).
3. Tab **Testers**:
   - Click **Create email list** → name `Friends` → paste the testers' **Google account
     Gmail addresses**, comma-separated (at least 12; get 15–20, some always drop out) →
     **Save changes**. Tick the list.
   - **Feedback URL or email address:** your email.
   - **Save**. Copy the **"Join on Android" / opt-in link** shown at the bottom — that's
     what you send the testers.
4. Tab **Countries / regions** → **Add countries / regions** → tick the countries your
   testers are in (or all) → **Save**.
5. Back at the track: **Create new release**.
   - **Play App Signing:** click **Use Google-generated key** (Continue). Google keeps
     the real signing key; our file only proves the upload is from us.
   - **App bundles:** **Upload** → pick `../the-last-game-build/android/TheLastGame.aab`
     (in Finder: Go → Go to Folder… → `~/the-last-game-build/android`).
   - **Release name:** fills in itself (`1 (0.11.0)`).
   - **Release notes:** `First Android test build.`
   - **Next** → read the warnings (a warning about "deobfuscation file" or "native debug
     symbols" is harmless for us; errors are not — send them to Code).
   - **Save** → **Go to overview** → **Send changes for review** (Publishing overview).
6. Google reviews the first build: hours to a few days. You get an email.

## Step 5 — Testers join (for each tester)

Send each tester the opt-in link and this:
1. Open the link **on the Android phone**, signed in with the Gmail you gave me.
2. Tap **Become a tester**, then **Download it on Google Play**, and install.
3. **Stay in the test for 14 days and play a few times** — leaving resets my clock.

The 14 days count from when **12** testers are opted in. Dashboard → "Apply for
production" unlocks after that.

## Step 6 — The privacy policy and the deletion page

Play needs two public web addresses (they can be the same page with two headings):
1. **Privacy policy:** what the game collects (the table in 2k), why, that Talo
   (trytalo.com) stores it, that the play stats are opt-in and switchable in Settings,
   how to delete everything (in game: Settings → Account → DELETE ACCOUNT + MY DATA; or by email).
2. **Account deletion:** the game's name, the in-game steps, and an email address
   players can write to instead.

Where it lives is your call: a page on a site you own, a GitHub Pages page from this
repo, or a free host like Notion's public pages. **Decided 2026-12-16:** GitHub Pages, repo `milko-ux/the-last-game-privacy` → `https://milko-ux.github.io/the-last-game-privacy/` (policy) and `…/delete.html` (deletion). The pages' source lives only in that repo.

---

## Every later upload

1. Raise `version/code` in `export_presets.cfg` → `[preset.3.options]` (1 → 2 → 3 …;
   Play refuses any number it has seen), and bump `config/version` in `project.godot`.
2. `tools/package_android.sh`
3. Closed testing → **Create new release** → upload the new AAB → **Send for review**.
