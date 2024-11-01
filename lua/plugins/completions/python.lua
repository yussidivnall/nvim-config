local cmp = require("cmp")

local function in_import_section()
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  for idx, line in ipairs(vim.api.nvim_buf_get_lines(0,0,row-1, false)) do
    if not string.find(line, "import") and not line:match("^%s*$") then
      return false
    end
  end
  return true
end


local function import_sorting(entry1, entry2)
  -- Custom sorting function for Python 'from' and 'import' statements
  local kind1 = entry1:get_kind()
  local kind2 = entry2:get_kind()
-- Not working, try to handle "from"/"import" better
-- 
--   if in_import_section() then
--      if entry1.completion_item.label == 'from' and entry2.completion_item.label ~= 'from' then
--        return true
--      elseif entry1.completion_item.label == 'import' and entry2.completion_item.label ~= 'import' then
--        return true
--      end
--   end
  -- Prioritize modules when typing 'from'
  if kind1 == cmp.lsp.CompletionItemKind.Module and kind2 ~= cmp.lsp.CompletionItemKind.Module then
    return true
  elseif kind2 == cmp.lsp.CompletionItemKind.Module and kind1 ~= cmp.lsp.CompletionItemKind.Module then
    return false
  end

  -- Prioritize members for 'import'
  if kind1 == cmp.lsp.CompletionItemKind.Field and kind2 ~= cmp.lsp.CompletionItemKind.Field then
    return true
  elseif kind2 == cmp.lsp.CompletionItemKind.Field and kind1 ~= cmp.lsp.CompletionItemKind.Field then
    return false
  end

  return nil  -- Default sorting behavior
end

cmp.setup.filetype('python', {
  sorting = {
    comparators = {
      import_sorting,  -- Custom sorting for Python files
      cmp.config.compare.offset,
      cmp.config.compare.exact,
      cmp.config.compare.score,
      cmp.config.compare.recently_used,
      cmp.config.compare.kind,
      cmp.config.compare.sort_text,
      cmp.config.compare.length,
      cmp.config.compare.order,
    },
  },
})
