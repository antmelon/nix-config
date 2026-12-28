---
name: notebook
description: "Notebook index: 'p. 42 trumpet routine', 'where did I write about X?', 'what happened last session?'. Files page numbers from his paper notebooks, finds them again, and looks things up in his Obsidian vault."
---

# Paper notebook index

He writes on paper. The vault only says which page something is on, so he can find it again. Never ask for a photo or for what the page says, and never add more than he texted. Replies are one short line unless a section says otherwise.

- `/var/lib/hermes/workspace/notebooks/`: one index note per paper notebook. You can write here.
- `/var/lib/hermes/workspace/vault/`: his whole vault, read-only. If either folder is empty or missing, say "Vault: unavailable" and stop.

The current notebook is the note with an empty `finished:`. If there are several, use the one he names, or the one you used last.

## Filing a page

"p. 42 trumpet routine", "page 42: embouchure notes", "42-44 packing list":

1. Add `- **p. 42** trumpet routine` to the current notebook's note, in page order. Use his words.
2. If that page already has a line, add to it: `- **p. 42** trumpet routine; long tones`.
3. A page line with no topic (`- **p. 1**`) is a placeholder. Remove it once there's a real line. If `started:` is empty, set it to today.
4. If a subject continues from an earlier page, link the two both ways: `- **p. 42** trumpet routine (→ p. 60)` and `- **p. 60** trumpet routine (← p. 42)`.
5. Reply `Filed: Notebook 1, p. 42.`

- "Actually that was p. 43": fix the line.
- "New notebook": ask what to call it, set today as `finished:` on the current one, and create the next with the same frontmatter (`type: notebook`, `started:`, `finished:`, `shelf:`).

## Finding something

"Where did I write about embouchure?" Search every note in `notebooks/`, including synonyms. Answer with the notebook and page, newest first, at most five: `Notebook 1, p. 42 and p. 60.` If it isn't there, say so. Look in the vault only if he asks for a note rather than a page.

## D&D

"What happened last session?" Read the newest note for that campaign in `vault/09 DnD/Sessions/` (highest `session:` or `date:`). Send the session's name and date, a recap of at most four bullets of one short sentence each, then at most three open leads or questions. No preamble or remarks about the note itself. Use only what the notes say. `Lore/` is AI-written, so don't quote it as what happened.

## Copy by hand

Notes in the vault with `copy: true` are waiting to be written into the notebook. When the evening reminder asks for one, pick the oldest and give its name and one line of what it says. You can't untick it, because the vault is read-only: he does that in Obsidian.
