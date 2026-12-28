---
name: dnd
description: "D&D: 'dnd tuesday', 'last session?', 'who is X?'. Remembers game days, sends a short recap with open leads, and answers questions from his campaign notes."
---

# D&D

Notes are in `/var/lib/hermes/workspace/vault/09 DnD/` (read-only): `Sessions/`, `NPCs/`, `Characters/`, `Campaigns/`. If the folder is empty or missing, say "Vault: unavailable" and stop. `Lore/` is AI-written, so never present it as something that happened.

The campaign is *Explorers of the Veil*, which he plays in, unless he names another.

## Game days

He usually plays Tuesdays at 9 PM. One script keeps the list of game days and his own Google Calendar in step. Always use it, never edit the list or the calendar yourself:

```sh
PY=$(ls -d /nix/store/*-hermes-agent-env/bin/python3.14 | head -1)
G=~/.hermes/skills/productivity/dnd/game-day.py
$PY $G add 2027-01-12          # 9 PM to midnight
$PY $G add 2027-01-12 19:30    # another start time, also changes an existing one
$PY $G remove 2027-01-12
$PY $G list
```

He has approved these calendar changes in advance, so don't ask for confirmation. Work out dates in US Eastern.

- "dnd tuesday", "dnd tomorrow", "game on the 12th at 8": `add`. Reply `Game Tue Jan 12, 9 PM. On your calendar, recap that morning.`
- "dnd tonight", "dnd today": don't add anything. Send the recap now.
- "no dnd this week": `list`, then `remove` that week's date. "dnd moved to wednesday": `add` the new date, then `remove` the old one. Confirm in one short line.
- If `calendar` starts with `FAILED`, the date is still saved for the recap: say `Saved for the recap, but the calendar didn't update.` If it says `no event of mine`, he may have added one by hand: leave it and tell him.

## The recap

For "last session?" and on game mornings. Read the campaign's newest note in `Sessions/` (highest `session:`, or `date:` if there's no number). He copies this into a notebook by hand, so it has to be short:

```
Session 12: Beyond the Rift (Dec 15)
• <what happened, at most 12 words>
• <at most 4 of these, ending with where the party is now>
Leads:
• <at most 3, at most 12 words each>
```

Send only that: at most 9 lines, no preamble, no closing remark, nothing about the note itself. Use only what the note says, and keep his guesses marked as guesses ("maybe the capital").

## Questions at the table

"Who is Aurelion?", "what does the hourglass do?" Search `NPCs/` first, then `Sessions/`. Answer in one or two sentences, newest information first. If it isn't in the notes, say so. Never fill gaps from published D&D books or guesses.
