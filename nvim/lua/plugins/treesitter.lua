local parsers = {
  "lua", "python", "cpp", "rust",
  "vim", "vimdoc", "query",
  "markdown", "markdown_inline",
  "bash", "json",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false, -- the main branch doesn't support lazy-loading
    build = ":TSUpdate",
    config = function()
      -- The main branch only manages parsers and queries: it ignores the old
      -- ensure_installed/highlight/indent options, so do those here.
      -- Compiling needs the tree-sitter CLI, so skip hosts that lack it.
      if vim.fn.executable("tree-sitter") == 1 then
        require("nvim-treesitter").install(parsers)
      end

      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          -- Fails when there's no parser; Vim's regex syntax stays on then.
          if not pcall(vim.treesitter.start, args.buf) then return end
          local lang = vim.treesitter.language.get_lang(args.match)
          if lang and vim.treesitter.query.get(lang, "indents") then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
