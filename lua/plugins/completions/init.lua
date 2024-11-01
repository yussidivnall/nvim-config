return {
  {
    "hrsh7th/cmp-nvim-lsp",
  },
  --  {
  --    "folke/lazydev.nvim",
  --    ft = "lua", -- only load on lua files
  --    opts = {
  --      library = {
  --        -- See the configuration section for more details
  --        -- Load luvit types when the `vim.uv` word is found
  --        { path = "luvit-meta/library", words = { "vim%.uv" } },
  --      },
  --    },
  --  },
  --  { "Bilal2453/luvit-meta", lazy = true }, -- optional `vim.uv` typings
  {
    "hrsh7th/nvim-cmp",
    version = "v2.*",
    build = "make install_jsregexp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "saadparwaiz1/cmp_luasnip",
      "L3MON4D3/LuaSnip",
      "lukas-reineke/cmp-under-comparator",
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")
      require("luasnip.loaders.from_vscode").lazy_load()
      cmp.setup({
        preselect = cmp.PreselectMode.None,
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body) -- For `luasnip` users.
          end,
        },
        window = {
          completion = cmp.config.window.bordered(),
          documentation = cmp.config.window.bordered(),
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-b>"] = cmp.mapping.scroll_docs(-4),
          ["<C-f>"] = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<C-e>"] = cmp.mapping.abort(),
          -- ["S-Space"] = cmp.mapping.complete(),
          -- ["<CR>"] = cmp.mapping.confirm({ select = true }),
          ["<CR>"] = cmp.mapping(function(fallback)
            if cmp.get_active_entry() then
              cmp.confirm({ select = true })
            else
              fallback()
            end
          end),

          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.locally_jumpable(1) then
              luasnip.jump(1)
            else
              fallback()
            end
          end, { "i", "s" }),

          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.locally_jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
          ["<Esc>"] = cmp.mapping.close(),
        }),
        sources = cmp.config.sources({
          --{ name = "lazydev", group_index = 0 },
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "nvim_lua" },
          { name = "buffer" },
          { name = "path" },
          { name = "emoji",   insert = true },
        }),
        sorting = {
          comparators = {
            cmp.config.compare.offset,
            cmp.config.compare.recently_used,
            cmp.config.compare.score,
            cmp.config.compare.kind,
            cmp.config.compare.exact,
            require("cmp-under-comparator").under,
          },
        },
      })
      -- Lazy-load Python-specific completion setup
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "python",
        callback = function()
          require("plugins.completions.python") -- Load Python-specific config
        end,
      })
    end,
  },
}
