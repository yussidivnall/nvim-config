local ls = require("luasnip")
local fmt = require("luasnip.extras.fmt").fmt
local fmta = require("luasnip.extras.fmt").fmta
local rep = require("luasnip.extras").rep
local s = ls.snippet
local i = ls.insert_node
local t = ls.text_node
local f = ls.function_node
-- Docstring snippet
ls.add_snippets("lua", {
  s("req",fmt("local {} = require({})", {i(1, "default"), rep(1) })),
})

ls.add_snippets("lua", {
  s("ret_nvimconf",fmta([[
  return 
    "<plugin>", 
  ]], {
      plugin = "debault"
    })),
})
--
local tits = function(index)
  local ret = f(
    function(args)
      -- TODO
      vim.notify(vim.inspect(args))
      return "blah"
    end, { index })
  return ret
end
-- 
local same = function(index)
  return f(function(args)
    -- TODO
    -- print(vim.inspect(args))
    vim.notify(vim.inspect(args))
    return ""
  end, { index, index})
end
ls.add_snippets("all", {
  s("sametest", fmt([[example: {}, function: {}]], { i(1), same(1) }))
})
-- example: 123, function: 

ls.add_snippets("all", {
  s("tits", fmt([[tits: {}, up: {}]], {i(1), tits(1) }))
})
