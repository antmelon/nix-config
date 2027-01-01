local vault = vim.fn.expand("~") .. "/Documents/Main Vault"

-- Pick a note by name or by text, in one folder or in everything but the
-- retired Archive. Notes have no title heading, so a text search alone doesn't
-- find them by name. The Archive is left out here and not with the plugin's
-- file.ignore_filters, which makes links to archived notes look missing and
-- offers to create them.
local function pick(source, dir)
  return function()
    Snacks.picker[source]({
      cwd = dir and vault .. "/" .. dir or vault,
      exclude = not dir and { "Archive", "_Templates" } or nil,
      ft = "md",
    })
  end
end

-- Open the paper notebook index in use: the one with an empty `finished:`.
-- Asks when there's more than one.
local function notebook()
  local current = {}
  for _, path in ipairs(vim.fn.globpath(vault .. "/Notebooks", "*.md", false, true)) do
    for _, line in ipairs(vim.fn.readfile(path, "", 10)) do
      if line:match("^finished:%s*$") then table.insert(current, path) end
    end
  end
  if #current == 0 then return vim.notify("No unfinished notebook", vim.log.levels.WARN) end
  if #current == 1 then return vim.cmd.edit(vim.fn.fnameescape(current[1])) end
  vim.ui.select(current, {
    prompt = "Notebook",
    format_item = function(path) return vim.fn.fnamemodify(path, ":t:r") end,
  }, function(path)
    if path then vim.cmd.edit(vim.fn.fnameescape(path)) end
  end)
end

return {
  {
    "obsidian-nvim/obsidian.nvim",
    version = "*",
    ft = "markdown",
    cmd = "Obsidian",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      -- `:Obsidian <subcommand>` only; the `:ObsidianFoo` forms go in 4.0.
      legacy_commands = false,

      workspaces = {
        { name = "Main Vault", path = vault },
      },

      -- Same place Obsidian puts new notes.
      notes_subdir = "Personal",
      new_notes_location = "notes_subdir",

      -- Filenames mirror the title verbatim (the vault never prepends UIDs).
      note_id_func = function(title)
        if title ~= nil and title ~= "" then
          return title
        end
        return tostring(os.time())
      end,

      -- Vault uses wikilinks everywhere (see its CLAUDE.md).
      link = { style = "wiki", format = "shortest" },

      -- Frontmatter schemas vary by note type — don't auto-rewrite them.
      frontmatter = { enabled = false },

      -- Daily notes are retired. Left on, the plugin recreates their folder.
      daily_notes = { enabled = false },

      templates = {
        folder = "_Templates",
        date_format = "YYYY-MM-DD",
        time_format = "HH:mm",
      },

      attachments = { folder = "_Attachments" },

      picker = { name = "snacks.picker" },

      -- Checkboxes, bullets and link conceal in NERV colors (needs
      -- conceallevel, set for vault buffers below).
      ui = {
        enable = true,
        -- It checks before enter_note (below) has set conceallevel.
        ignore_conceal_warn = true,
        hl_groups = {
          ObsidianTodo = { bold = true, fg = "#ff6b1a" },
          ObsidianDone = { bold = true, fg = "#3ddc84" },
          ObsidianRightArrow = { bold = true, fg = "#ffc145" },
          ObsidianTilde = { bold = true, fg = "#ff3b30" },
          ObsidianImportant = { bold = true, fg = "#ff3b30" },
          ObsidianBullet = { bold = true, fg = "#ff6b1a" },
          ObsidianRefText = { underline = true, fg = "#ffc145" },
          ObsidianExtLinkIcon = { fg = "#ffc145" },
          ObsidianTag = { italic = true, fg = "#ff6b1a" },
          ObsidianBlockID = { italic = true, fg = "#8a7355" },
          ObsidianHighlightText = { bg = "#4a2a10" },
        },
      },

      callbacks = {
        enter_note = function()
          vim.opt_local.conceallevel = 2
          vim.opt_local.wrap = true
          vim.opt_local.linebreak = true
          vim.opt_local.spell = true
        end,
      },
    },
    keys = {
      { "<leader>oo", pick("files"), desc = "Find note" },
      { "<leader>os", pick("grep"), desc = "Search notes" },
      { "<leader>oh", function() vim.cmd.edit(vim.fn.fnameescape(vault .. "/Desk.md")) end, desc = "Desk" },
      { "<leader>on", notebook, desc = "Current notebook" },
      { "<leader>oN", "<cmd>Obsidian new<CR>", desc = "New note" },
      { "<leader>od", pick("files", "09 DnD"), desc = "D&D: find note" },
      { "<leader>oD", pick("grep", "09 DnD"), desc = "D&D: search" },
      { "<leader>oa", pick("files", "Archive"), desc = "Archive: find note" },
      { "<leader>oA", pick("grep", "Archive"), desc = "Archive: search" },
      { "<leader>ob", "<cmd>Obsidian backlinks<CR>", desc = "Backlinks" },
      { "<leader>ol", "<cmd>Obsidian links<CR>", desc = "Links in note" },
      { "<leader>or", "<cmd>Obsidian rename<CR>", desc = "Rename note" },
      { "<leader>oe", "<cmd>Obsidian template<CR>", desc = "Insert template" },
      { "gf", "<cmd>Obsidian follow_link<CR>", desc = "Follow wikilink", ft = "markdown" },
    },
  },
}
