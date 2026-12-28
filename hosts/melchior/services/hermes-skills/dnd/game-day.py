"""Add, move or cancel a D&D game day: Hermes's date list and Google Calendar.

    game-day.py add 2027-01-12 [21:00]
    game-day.py remove 2027-01-12
    game-day.py list

Only deletes calendar events it created itself, by their saved id. Lives in the
dnd skill's folder on melchior and runs with the hermes-agent-env Python.
"""
import datetime as dt
import json
import pathlib
import re
import subprocess
import sys
from zoneinfo import ZoneInfo

JOURNAL = pathlib.Path("/var/lib/hermes/workspace/journal")
DATES = JOURNAL / "dnd-dates.md"  # read by dnd-today.py
EVENTS = JOURNAL / "dnd-events.json"  # date -> {"id", "time"}
GOOGLE = "/var/lib/hermes/.hermes/skills/productivity/google-workspace/scripts/google_api.py"
ZONE = ZoneInfo("America/New_York")
START = "21:00"
LENGTH = dt.timedelta(hours=3)


def calendar(*args):
    run = subprocess.run([sys.executable, GOOGLE, "calendar", *args], capture_output=True, text=True, timeout=60)
    if run.returncode:
        raise RuntimeError((run.stderr or run.stdout).strip()[-200:])
    return json.loads(run.stdout)


def create(day, time):
    start = dt.datetime.combine(day, dt.time.fromisoformat(time), ZONE)
    return calendar("create", "--summary", "D&D", "--start", start.isoformat(), "--end", (start + LENGTH).isoformat())["id"]


def main():
    action, *rest = sys.argv[1:] or ["list"]
    today = dt.datetime.now(ZONE).date()
    dates = set(re.findall(r"\d{4}-\d{2}-\d{2}", DATES.read_text())) if DATES.exists() else set()
    events = json.loads(EVENTS.read_text()) if EVENTS.exists() else {}
    dates = {d for d in dates if d >= today.isoformat()}
    events = {d: e for d, e in events.items() if d >= today.isoformat()}
    status = None

    if action in ("add", "remove"):
        day = dt.date.fromisoformat(rest[0])
        key = day.isoformat()
        old = events.get(key)
        try:
            if action == "add":
                if day < today:
                    sys.exit(f"{key} is in the past")
                time = rest[1] if len(rest) > 1 else (old or {}).get("time", START)
                dates.add(key)
                if old and old["time"] == time:
                    status = "already there"
                else:
                    events[key] = {"id": create(day, time), "time": time}
                    status = f"added at {time}"
                    if old:
                        calendar("delete", old["id"])
            else:
                dates.discard(key)
                if old:
                    calendar("delete", old["id"])
                    del events[key]
                    status = "removed"
                else:
                    status = "no event of mine on that day"
        except (RuntimeError, subprocess.TimeoutExpired, ValueError, KeyError) as err:
            status = f"FAILED: {err}"
    elif action != "list":
        sys.exit(__doc__)

    DATES.write_text("".join(f"{d}\n" for d in sorted(dates)))
    EVENTS.write_text(json.dumps(events, indent=2) + "\n")
    print(json.dumps({"game_days": sorted(dates), "calendar": status}))


main()
