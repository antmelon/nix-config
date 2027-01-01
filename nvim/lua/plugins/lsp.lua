return {
  {
    "williamboman/mason.nvim",
    opts = {},
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      -- pyright omitted: requires npm, which is broken on this system
      -- install pyright system-wide via Nix and it will be picked up automatically
      ensure_installed = { "lua_ls", "clangd", "rust_analyzer" },
      automatic_enable = true,
    },
  },
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {
      library = {
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "saghen/blink.cmp",
    },
    config = function()
      -- Set blink.cmp capabilities for all servers globally
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })

      -- clangd on NixOS can't find the standard library on its own (there is no
      -- /usr/include). --query-driver whitelists the nix gcc wrapper so clangd
      -- may interrogate it for the real glibc/libstdc++ header paths. This is
      -- inert on Arch/macOS: no /nix/store driver is ever matched there, so
      -- clangd keeps resolving headers natively. The NixOS-only companion lives
      -- in the machine-local ~/.config/clangd/config.yaml, which sets
      -- CompileFlags.Compiler to that gcc wrapper so clangd actually queries it.
      -- Prefer the system clangd when there is one: C++ modules / `import std;`
      -- need clangd to be the exact same LLVM build as the compiler that wrote
      -- the BMIs (Mason's clangd rejects them as "built from a different branch").
      local clangd = vim.fn.executable("/usr/bin/clangd") == 1 and "/usr/bin/clangd" or "clangd"
      vim.lsp.config("clangd", {
        cmd = { clangd, "--query-driver=/nix/store/*/bin/*,/etc/profiles/per-user/*/bin/*" },
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local function map(lhs, rhs, desc, extra)
            local opts = vim.tbl_extend("force", { buffer = args.buf, desc = desc }, extra or {})
            vim.keymap.set("n", lhs, rhs, opts)
          end
          map("gd", vim.lsp.buf.definition, "Go to definition")
          map("gD", vim.lsp.buf.declaration, "Go to declaration")
          -- nowait: Neovim's built-in grr/grn/gra/... would delay it otherwise
          map("gr", vim.lsp.buf.references, "References", { nowait = true })
          map("gi", vim.lsp.buf.implementation, "Go to implementation")
          map("gy", vim.lsp.buf.type_definition, "Go to type definition")
          map("K", vim.lsp.buf.hover, "Hover docs")
          map("<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
          map("<leader>e", vim.diagnostic.open_float, "Line diagnostics")
          map("[d", function() vim.diagnostic.jump({ count = -1 }) end, "Previous diagnostic")
          map("]d", function() vim.diagnostic.jump({ count = 1 }) end, "Next diagnostic")
        end,
      })
    end,
  },
}
