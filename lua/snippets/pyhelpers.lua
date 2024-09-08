local ls = require("luasnip")
local s = ls.snippet
local i = ls.insert_node
local t = ls.text_node

-- Docstring snippet
ls.add_snippets("python", {
  s("docstring", {
    t('"""'), i(1, "Summary of the function."), t({"", ""}),
    t({"", ""}), t("Args:"), t({"", ""}),
    t("    "), i(2, "param1"), t(": "), i(3, "type"), t(" - "), i(4, "Description of param1."), t({"", ""}),
    t("    "), i(5, "param2"), t(": "), i(6, "type"), t(" - "), i(7, "Description of param2."), t({"", ""}),
    t({"", ""}), t("Returns:"), t({"", ""}),
    t("    "), i(8, "type"), t(" - "), i(9, "Description of return value."), t({"", ""}),
    t('"""'),
  }),
})

-- Param snippet
ls.add_snippets("python", {
  s("param", {
    -- t("    "), i(1, "parameter_name"), t(": "), i(2, "type"), t(" - "), i(3, "Description."),
    i(1, "parameter_name"), t(": "), i(2, "type"), t(" - "), i(3, "Description."),
  }),
})


ls.add_snippets("all", {
  ls.parser.parse_snippet("expand", "lalalalala")
})


