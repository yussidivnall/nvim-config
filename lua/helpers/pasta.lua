local M = {}
local registers = {
  '"','0','1','2','3','4','5','6','7','8','9',
  '-','+','*','/',':'
}

function M.get_register_lines()
  local lines={}
  for idx, reg in ipairs(registers) do
    local val = vim.fn.getreg(reg)
    if val ~= "" then
      val = val:gsub("\n", "\\n") -- keep notification compact
      val = string.sub(val,0,50)
      table.insert(lines, string.format('"%s → %s', reg, val))
    end
  end
  return lines
end

function M.display_regs(lines)
  local buf = vim.api.nvim_create_buf(false, true)

  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].modifiable = false
  vim.bo[buf].bufhidden = "wipe"


  local width = 60
  local height = math.min(#lines, 15)

  local opts = {
    relative = "editor",
    width = width,
    height = height,
    row = (vim.o.lines - height) / 2,
    col = (vim.o.columns - width) / 2,
    style = "minimal",
    border = "rounded",
  }
  local win = vim.api.nvim_open_win(buf, true, opts)
  return win
end


function M.open()
  local lines = M.get_register_lines()

  if #lines == 0 then
    vim.notify("No registers")
    return
  end
  -- lines = {}
  -- table.insert(lines, "Hi")
  -- table.insert(lines, "Bye")
  vim.notify(lines)
  local win = M.display_regs(lines)


  -- close helper
  local function close()
    if vim.api.nvim_win_is_valid(win) then
      vim.api.nvim_win_close(win, true)
    end
  end

  -- choose register
  vim.keymap.set("n", "<CR>", function()
    local line = vim.api.nvim_get_current_line()
    local reg = line:sub(1,1)

    close()

    -- feed register back into vim
    vim.api.nvim_feedkeys('"' .. reg, "n", false)
  end, { buffer = buf })

  vim.keymap.set("n", "q", close, { buffer = buf })
  vim.keymap.set("n", "<Esc>", close, { buffer = buf })
end


-- function M.show()
--   vim.schedule(function()
--     local lines = {}
-- 
--     for idx, reg in ipairs(registers) do
--       local val = vim.fn.getreg(reg)
--       if val ~= "" then
--         val = val:gsub("\n", "\\n") -- keep notification compact
--         val = string.sub(val,0,50)
--         table.insert(lines, string.format('"%s → %s', reg, val))
--       end
--     end
--     vim.notify(
--       table.concat(lines, "\n"),
--       vim.log.levels.INFO,
--       { title = "Registers" }
--     )
--   end
-- end

function M.copy()
end

function M.paste(keys)
  M.show()
  return keys
end

vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    if vim.v.event.operator == "y" then
      vim.schedule(M.open)
    end
  end,
})
-- vim.api.nvim_create_autocmd("TextYankPost", {
--   callback = pasta.show,
-- })

-- vim.keymap.set({ "n", "x" }, '"', function()
--   vim.schedule(
--     function() 
--       M.show()
--     end
--   )
--   return '"'
-- end, { expr = true })

vim.keymap.set({ "n", "x" }, '"', function()
  M.open()
end)

return M
