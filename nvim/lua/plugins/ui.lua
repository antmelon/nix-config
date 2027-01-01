return {
  {
    -- Popup of the keys that can follow <leader>, g, z, ], etc.
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "helix", -- bottom-right corner, like LazyVim
      spec = {
        {
          mode = { "n", "x" },
          { "<leader>c", group = "code" },
          { "<leader>f", group = "find" },
          { "<leader>g", group = "git" },
          { "<leader>gh", group = "hunk" },
          { "<leader>o", group = "obsidian" },
          { "<leader>r", group = "rename" },
          { "<leader>s", group = "split" },
          { "<leader>t", group = "terminal" },
          { "<leader>y", group = "copy for agent" },
        },
      },
    },
    keys = {
      { "<leader>?", function() require("which-key").show({ global = false }) end, desc = "Keys for this buffer" },
    },
  },
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = {
      options = {
        theme = require("nerv.lualine"),
        section_separators = "",
        component_separators = "|",
        globalstatus = true,
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff" },
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "diagnostics", "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    },
  },
  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    event = { "BufReadPost", "BufNewFile" },
    opts = {},
  },
}
