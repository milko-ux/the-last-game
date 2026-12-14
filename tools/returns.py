#!/usr/bin/env python3
"""RETURNS -- do testers come back? (STEP_6_BRIEF_RETURNS.md, section 3)

Reads the play stats' "app_open" notes back from Talo's Admin API and
prints, per start day, how many testers started, how many came back the
NEXT day, and how many within the first WEEK -- then one line per tester.

    python3 tools/returns.py                 # since 2026-12-14, testers only
    python3 tools/returns.py --since 2026-12-01
    python3 tools/returns.py --dev           # include dev (cable/debug) builds

The admin key never ships and is not in the repo: it is read from
~/.thelastgame/talo_admin_key (scope read:events). A tester is one
anonymous device (Talo alias); days are the Mac's local calendar days.

Talo's Admin API (TaloDev/backend, src/routes/admin/event/): GET
/admin/v1/events?from&to&includeProps=1&limit&cursor -> {events, nextCursor},
oldest first, at most 90 days per request; dev-build events only with the
header x-talo-include-dev-data: 1.
"""
import argparse
import datetime as dt
import json
import pathlib
import sys
import urllib.error
import urllib.parse
import urllib.request

BASE = "https://api.trytalo.com"
KEY_PATH = pathlib.Path.home() / ".thelastgame" / "talo_admin_key"
EVENT = "app_open"
WINDOW_DAYS = 89          # Talo allows 90 per request
LAUNCH = "2026-12-14"     # the first build that could send a note


def fetch(key, since, until, dev):
    events = []
    start = since
    while start <= until:
        end = min(until, start + dt.timedelta(days=WINDOW_DAYS))
        cursor = None
        while True:
            q = {"from": start.isoformat(), "to": end.isoformat() + "T23:59:59.999Z",
                 "includeProps": "1", "limit": "2000"}
            if cursor:
                q["cursor"] = cursor
            req = urllib.request.Request(BASE + "/admin/v1/events?" + urllib.parse.urlencode(q))
            req.add_header("Authorization", "Bearer " + key)
            req.add_header("Accept", "application/json")
            # Talo sits behind Cloudflare, which refuses Python's default
            # User-Agent (error 1010, 2026-12-14). A plain name of our own.
            req.add_header("User-Agent", "thelastgame-returns/1.0")
            if dev:
                req.add_header("x-talo-include-dev-data", "1")
            try:
                with urllib.request.urlopen(req, timeout=30) as r:
                    page = json.load(r)
            except urllib.error.HTTPError as e:
                sys.exit("Talo said %d: %s" % (e.code, e.read().decode("utf-8", "replace")[:300]))
            except urllib.error.URLError as e:
                sys.exit("No connection to Talo: %s" % e.reason)
            events += [e for e in page.get("events", []) if e.get("name") == EVENT]
            cursor = page.get("nextCursor")
            if not cursor:
                break
        start = end + dt.timedelta(days=1)
    return events


def local_day(iso):
    t = dt.datetime.fromisoformat(iso.replace("Z", "+00:00"))
    return t.astimezone().date()


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--since", default=LAUNCH, help="first day to read (YYYY-MM-DD)")
    ap.add_argument("--dev", action="store_true", help="include dev (cable/debug) builds")
    args = ap.parse_args()
    if not KEY_PATH.exists():
        sys.exit("No admin key at %s (docs/TALO_SETUP.md, 2b)" % KEY_PATH)
    key = KEY_PATH.read_text().strip()
    today = dt.date.today()
    since = dt.date.fromisoformat(args.since)
    events = fetch(key, since, today, args.dev)

    testers = {}
    for e in events:
        t = testers.setdefault(e["playerAliasId"], {"days": set(), "last": {}, "dev": False})
        t["days"].add(local_day(e["createdAt"]))
        t["dev"] = t["dev"] or bool(e.get("devBuild"))
        t["last"] = {p["key"]: p["value"] for p in e.get("props", [])} or t["last"]

    print("RETURNS since %s: %d testers, %d notes%s" % (
        since, len(testers), len(events), " (dev builds INCLUDED)" if args.dev else " (dev builds left out)"))
    if not testers:
        return
    cohorts = {}
    for t in testers.values():
        first = min(t["days"])
        c = cohorts.setdefault(first, [0, 0, 0])
        c[0] += 1
        c[1] += (first + dt.timedelta(days=1)) in t["days"]
        c[2] += any(first < d <= first + dt.timedelta(days=7) for d in t["days"])

    def pct(n, of):
        return "%3d (%3.0f%%)" % (n, 100.0 * n / of)

    print()
    print("%-11s %8s %12s %15s" % ("start day", "testers", "next day", "within a week"))
    for first in sorted(cohorts):
        n, d1, d7 = cohorts[first]
        nd = pct(d1, n) if first + dt.timedelta(days=1) <= today else "  (tomorrow)"
        wk = pct(d7, n) + ("  open" if first + dt.timedelta(days=7) > today else "")
        print("%-11s %8d %12s %15s" % (first, n, nd, wk))

    print()
    print("%-8s %-11s %-11s %5s %5s %6s %-7s %-8s" % ("tester", "first day", "last day", "days", "runs", "best", "build", "platform"))
    for alias, t in sorted(testers.items(), key=lambda kv: (min(kv[1]["days"]), kv[0])):
        p = t["last"]
        print("%-8s %-11s %-11s %5d %5s %5sm %-7s %-8s%s" % (
            alias, min(t["days"]), max(t["days"]), len(t["days"]), p.get("runs", "?"), p.get("best", "?"),
            p.get("build", "?"), p.get("platform", "?"), "  dev" if t["dev"] else ""))


if __name__ == "__main__":
    main()
