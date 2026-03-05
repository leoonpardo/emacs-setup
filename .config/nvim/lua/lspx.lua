
-- ======================================================
--  CMP (autocompletado)
-- ======================================================

local cmp = require("cmp")
local luasnip = require("luasnip")

cmp.setup({
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },

  mapping = cmp.mapping.preset.insert({
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
    ["<C-Space>"] = cmp.mapping.complete(),
  }),

  sources = {
    { name = "luasnip", max_item_count = 5},
    { name = "buffer",    max_item_count = 5 },
    { name = "path",      max_item_count = 5 },
  },
})


vim.keymap.set("n", "gn", function()
  local ts_utils = require("nvim-treesitter.ts_utils")
  local node = ts_utils.get_node_at_cursor()
  if not node then
    vim.notify("No Treesitter node found", vim.log.levels.WARN)
    return
  end

  local context = {}
  while node do
    local type = node:type()
    table.insert(context, 1, type)
    node = node:parent()
  end

  vim.notify("Context: " .. table.concat(context, " > "))
end)

