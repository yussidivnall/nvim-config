local M = {}
M.win=nil
M.timer=nil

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
  M.win = vim.api.nvim_open_win(buf, false, opts)
  return M.win
end

function M.open()
  -- close previous window
  if M.win and vim.api.nvim_win_is_valid(M.win) then
    vim.api.nvim_win_close(M.win, true)
  end

  local lines = M.get_register_lines()

  if #lines == 0 then
    vim.notify("No registers")
    return
  end
  M.win = M.display_regs(lines)
end

-- close helper
function M.close()
  if vim.api.nvim_win_is_valid(M.win) then
    vim.api.nvim_win_close(M.win, true)
  end
end

function M.popup()
  M.open()
  vim.defer_fn(
      function() 
        M.close()
      end,
  2000)
end


function M.yank()
  M.popup()
end


function M.paste()
  M.popup()
end


vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.schedule(function()
      M.yank()
    end)

    vim.defer_fn(
        function() 
          M.close()
        end,
    2000)
    return ""
  end,
})

-- vim.keymap.set({ "n", "x" }, '"', function()
--   vim.schedule(function()
--     M.popup()
--     vim.notify("Yanked")
--   end)
--   return '"'
-- end, { expr = true, remap = false })
-- local active = false
-- vim.on_key(function() 
--   vim.schedule(function() 
--     local mode = vim.api.nvim_get_mode().mode
--     if (mode == "no" or mode == "nov") and not active then
--       vim.notify("no or nov")
--       active = true
--     elseif mode ~= "no" and mode ~= "nov" then
--       -- vim.notify("not no nor nov")
--       active = false
--     end
--   end)
-- end)


vim.keymap.set({ "n", "x" }, '"', function()
  M.popup()
  vim.api.nvim_feedkeys('"', "n", false)
end, { noremap = true })

return M
