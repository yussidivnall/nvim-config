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
