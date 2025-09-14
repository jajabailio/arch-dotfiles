return {
  "smiteshp/nvim-navic",
  config = function()
    require("nvim-navic").setup({
      lsp = {
        auto_attach = true,
        preference = {
          "ts_ls", -- Prefer TypeScript server
          "graphql", -- Then GraphQL
          "svelte", -- Then Svelte, etc.
          "lua_ls",
          "html",
          "cssls",
        },
      },
      highlight = true,
      separator = " > ",
      depth_limit = 0,
      depth_limit_indicator = "..",
    })
  end,
}
