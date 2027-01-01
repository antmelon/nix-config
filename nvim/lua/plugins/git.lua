return {
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "esmuellert/codediff.nvim",
    },
    opts = { integrations = { codediff = true } },
    keys = {
      { "<leader>gs", "<cmd>Neogit<CR>", desc = "Neogit" },
    },
  },
  {
    "esmuellert/codediff.nvim",
    version = "*",
    cmd = "CodeDiff",
    opts = {},
    keys = {
      { "<leader>gd", "<cmd>CodeDiff<CR>", desc = "Diff view" },
      {
        "<leader>gf",
        function()
          -- No file (start screen, empty buffer): show the whole repo's history
          local is_file = vim.bo.buftype == "" and vim.api.nvim_buf_get_name(0) ~= ""
          vim.cmd(is_file and "CodeDiff history %" or "CodeDiff history")
        end,
        desc = "File history",
      },
    },
  },
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
    keys = {
      { "]g",         function() require("gitsigns").next_hunk() end,   desc = "Next hunk" },
      { "[g",         function() require("gitsigns").prev_hunk() end,   desc = "Prev hunk" },
      { "<leader>ghs", function() require("gitsigns").stage_hunk() end,  desc = "Stage hunk" },
      { "<leader>ghr", function() require("gitsigns").reset_hunk() end,  desc = "Reset hunk" },
      { "<leader>gb",  function() require("gitsigns").blame_line() end,  desc = "Blame line" },
    },
  },
}
