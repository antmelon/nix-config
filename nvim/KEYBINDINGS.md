# Keybindings Reference

Leader key: `<Space>`

Press it and wait: which-key lists what can follow in the bottom-right corner.
It does the same for `g`, `z`, `[` and `]`. `<leader>?` lists the current buffer's own keys.

## General

| Key | Action |
|-----|--------|
| `<leader>w` | Save file |
| `<leader>q` | Quit |
| `ZR` | Restart Neovim to reload the config (save first) |
| `<leader>p` (visual) | Paste without yanking replaced text |
| `<leader>d` | Delete without yanking |
| `<C-d>` / `<C-u>` | Half-page down/up (cursor stays centred) |
| `n` / `N` | Next/prev search result (cursor stays centred) |
| `J` / `K` (visual) | Move selected lines down/up |

## Copy for an agent

| Key | Action |
|-----|--------|
| `<leader>yf` | Copy `path#L42`, relative to the repo root |
| `<leader>yf` (visual) | Copy `path#L10-L20` |
| `<leader>yc` (visual) | Copy the selected lines as a code block with path and lines |

## Windows & Splits

| Key | Action |
|-----|--------|
| `<C-h/j/k/l>` | Navigate between splits |
| `<leader>sv` | Split vertically |
| `<leader>sh` | Split horizontally |
| `<leader>sc` | Close current split |

## Harpoon (file marks)

| Key | Action |
|-----|--------|
| `<leader>a` | Add current file to harpoon list |
| `<C-e>` | Open harpoon quick menu |
| `<leader>1` | Jump to harpoon file 1 |
| `<leader>2` | Jump to harpoon file 2 |
| `<leader>3` | Jump to harpoon file 3 |
| `<leader>4` | Jump to harpoon file 4 |

## Snacks Picker (fuzzy find)

| Key | Action |
|-----|--------|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep (search text across project) |
| `<leader>fb` | Find open buffers |
| `<leader>fr` | Recent files |
| `<leader>fd` | Project diagnostics |
| `<leader>ft` | Find TODOs / FIXMEs |
| `<leader>fh` | Search help tags |
| `<leader>fc` | Command history |
| `<leader>fn` | Notification history |

## LSP

| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gr` | List references |
| `gi` | Go to implementation |
| `gy` | Go to type definition |
| `K` | Hover documentation |
| `<leader>ca` | Code action |
| `<leader>rn` | Rename symbol |
| `<leader>e` | Show line diagnostics (float) |
| `[d` / `]d` | Previous / next diagnostic |

## Formatting

| Key | Action |
|-----|--------|
| `<leader>cf` | Format current file (async) |

Format on save is also enabled automatically.

## Git (Neogit / Gitsigns / CodeDiff)

| Key | Action |
|-----|--------|
| `<leader>gg` | Open lazygit in a float (`e` opens the file here) |
| `<leader>gs` | Open Neogit (git status / commit / push) |
| `<leader>gd` | Review changes in CodeDiff (`q` closes, `g?` lists its keys) |
| `<leader>gf` | File history (whole repo when no file is open) |
| `<leader>gb` | Blame current line |
| `<leader>ghs` | Stage hunk under cursor |
| `<leader>ghr` | Reset hunk under cursor |
| `]g` / `[g` | Next / prev git hunk |

## Obsidian (vault lookups)

| Key | Action |
|-----|--------|
| `<leader>oh` | Open the Desk |
| `<leader>on` | Open the current notebook's index |
| `<leader>oo` / `<leader>os` | Find a note by name / search text (without the Archive) |
| `<leader>od` / `<leader>oD` | The same, in D&D only |
| `<leader>oa` / `<leader>oA` | The same, in the Archive only |
| `<leader>ob` / `<leader>ol` | Backlinks / links in this note |
| `gf` | Follow the link under the cursor |
| `<leader>oN` | New note, in Personal |
| `<leader>or` | Rename note and update its links |
| `<leader>oe` | Insert a template |

## Terminal

| Key | Action |
|-----|--------|
| `<leader>tt` | Toggle terminal |
| `<C-/>` | Toggle terminal, also from inside it |

To exit terminal insert mode without closing: `<C-\><C-n>`
