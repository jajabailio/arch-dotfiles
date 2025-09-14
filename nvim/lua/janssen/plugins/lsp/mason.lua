return {
  "williamboman/mason.nvim",
  dependencies = {
    "williamboman/mason-lspconfig.nvim",
    "WhoIsSethDaniel/mason-tool-installer.nvim",
  },
  config = function()
    -- Set up mason first
    require("mason").setup({
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    })

    -- Set up mason-lspconfig with CORRECT server names
    require("mason-lspconfig").setup({
      ensure_installed = {
        "ts_ls", -- TypeScript/JavaScript (correct name)
        "html", -- HTML
        "cssls", -- CSS
        "tailwindcss", -- Tailwind CSS
        "svelte", -- Svelte
        "lua_ls", -- Lua
        "graphql", -- GraphQL
        "emmet_ls", -- Emmet
        "prismals", -- Prisma
        "pyright", -- Python
        "rust_analyzer", -- Rust (add this since it's in your lspconfig)
      },
      -- Automatically install servers that are configured in lspconfig
      automatic_installation = true,
    })

    -- Set up mason-tool-installer for formatters, linters, etc.
    require("mason-tool-installer").setup({
      ensure_installed = {
        "prettier",
        "biome",
        "prettierd",
        "stylua",
        "isort",
        "black",
        "pylint",
        "eslint_d",
      },
      auto_update = false,
      run_on_start = true,
    })
  end,
}
