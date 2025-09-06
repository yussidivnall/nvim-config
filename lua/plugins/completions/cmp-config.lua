return {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "hrsh7th/cmp-cmdline",
      "saadparwaiz1/cmp_luasnip",
      "L3MON4D3/LuaSnip",
      "hrsh7th/cmp-nvim-lsp-signature-help",
      "rafamadriz/friendly-snippets"
    },
    config = function()
      local cmp = require'cmp'
      local luasnip = require'luasnip'

      require("luasnip.loaders.from_vscode").lazy_load()
      cmp.setup({
        sources = cmp.config.sources({
          { name = 'nvim_lsp' },
          { name = 'luasnip' },
          { name = 'nvim_lsp_signature_help' },
          { name = 'buffer' },
        }),

        experimental = {
          -- ghost_text = true,
          ghost_text = { hl_group = "CmpGhostText", },
        },
        preselect = auto_select and cmp.PreselectMode.Item or cmp.PreselectMode.None,
        mapping = cmp.mapping.preset.insert({
          ['<C-b>'] = cmp.mapping.scroll_docs(-4),
          ['<C-f>'] = cmp.mapping.scroll_docs(4),
          ['<C-Space>'] = cmp.mapping.complete(),
          ['<C-e>'] = cmp.mapping.abort(),
          ['<CR>'] = cmp.mapping.confirm({
            behavior = cmp.ConfirmBehavior.Replace,
            select = auto_select
          }, function() 
            vim.notify("Confirmed item: " .. vim.inspect(entry.completion_item))
          end),
          ["<C-n>"] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Insert }),
          ["<C-p>"] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Insert }),

            -- Tab to select or jump
          ["<Tab>"] = cmp.mapping(function(fallback)
            if luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            elseif cmp.visible() then
              cmp.select_next_item()
            else
              fallback()
            end
          end, { "i", "s" }),

          -- Shift‑Tab to go back
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),

        }),
        snippet = {
          expand = function(args)
            vim.notify("Expanding???")
            print("Expanding???")
            require('luasnip').lsp_expand(args.body)
          end
        },
        window = {
          completion = cmp.config.window.bordered(),
          documentation = cmp.config.window.bordered(),
        },

        formatting = {
          fields = {'menu', 'abbr', 'kind'},
          format = function(entry, item)
            -- if entry.completion_item.insertTextFormat == 2 then
            --   vim.notify("LSP item is a snippet: ".. vim.inspect(item))
            -- end
            local menu_icon = {
              nvim_lsp = '[lsp]',
              luasnip = '[luasnip]',
              buffer = '[buffer]',
              path = '[path]',
            }

            item.menu = menu_icon[entry.source.name]
            return item
          end,
        },
      })
      -- cmp.event:on("confirm_done", function(e)
      --   -- `e.entry` is the selected completion entry
      --   -- vim.notify("Confirmed item: " .. vim.inspect(e.entry.completion_item))
      --   local item = e.entry.completion_item
      --   vim.notify(vim.inspect(e))
      --   vim.notify("Item ".. vim.inspect(item))
      --   -- vim.notify("insertTextFormat".. item.insertTextFormat )

      --   if item.insertTextFormat == 2 then
      --     vim.notify("✅ LSP snippet!  insertText = " .. vim.inspect(item.insertText))
      --   else
      --     vim.notify("❌ Not a snippet. format = " .. tostring(item.insertTextFormat))
      --   end
      -- end)
    end
}
