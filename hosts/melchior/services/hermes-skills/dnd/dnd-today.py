"""Hermes cron pre-check: wake the agent only on a D&D game day.

Lives in ~/.hermes/scripts/ on melchior. The dnd skill keeps the dates.
"""
import datetime
import json
import pathlib
import re

DATES = pathlib.Path("/var/lib/hermes/workspace/journal/dnd-dates.md")

today = datetime.date.today().isoformat()
text = DATES.read_text() if DATES.exists() else ""
if today in re.findall(r"\d{4}-\d{2}-\d{2}", text):
    print(f"Game day: {today}")
else:
    print(json.dumps({"wakeAgent": False}))
