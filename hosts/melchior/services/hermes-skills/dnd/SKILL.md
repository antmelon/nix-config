---
name: dnd
description: "D&D: 'dnd tuesday', 'last session?', 'who is X?'. Remembers game days, sends a short recap with open leads, and answers questions from his campaign notes."
---

# D&D

Notes are in `/var/lib/hermes/workspace/vault/09 DnD/` (read-only): `Sessions/`, `NPCs/`, `Characters/`, `Campaigns/`. If the folder is empty or missing, say "Vault: unavailable" and stop. `Lore/` is AI-written, so never present it as something that happened.

The campaign is *Explorers of the Veil*, which he plays in, unless he names another.

## Game days

`/var/lib/hermes/workspace/journal/dnd-dates.md` holds upcoming game days, one `YYYY-MM-DD` per line. A script reads it every morning, so keep it to bare dates.

- "dnd tuesday", "game on the 12th": work out the date (US Eastern), add the line, and drop dates that have passed. Reply `Game Tue Jan 12. Recap that morning.`
- "dnd tonight", "dnd today": don't add a line. Send the recap now.
- "no dnd this week", "dnd moved to wednesday": remove or change the line, and confirm in one short line.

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
