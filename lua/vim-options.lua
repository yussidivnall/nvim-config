-- local pasta = require("helpers.pasta")
vim.cmd("set expandtab")
vim.cmd("set number")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.g.mapleader = " "
vim.keymap.set("n", "<C-h>", ":bp<CR>", {})
vim.keymap.set("n", "<C-l>", ":bn<CR>", {})
vim.keymap.set("n", "XX", ":bnext <BAR> bd#<CR>", { noremap = true, silent = true })



vim.api.nvim_create_user_command("SaveAsRoot", ":w !sudo -A tee %", {})
vim.api.nvim_create_user_command("Notifications", ":Telescope notify", {})
vim.api.nvim_create_user_command("Recent", ":Telescope oldfiles", {})
vim.api.nvim_create_user_command("Registers", ":Telescope registers", {})
vim.api.nvim_create_user_command("Grep", ":Telescope live_grep", {})


vim.api.nvim_create_user_command("GitCommits", ":Telescope git_commits", {})
vim.api.nvim_create_user_command("GitBranchCommits", ":Telescope git_bcommits", {})
vim.api.nvim_create_user_command("GitBranches", ":Telescope git_branches", {})
vim.api.nvim_create_user_command("GitStatus", ":Telescope git_status", {})

vim.api.nvim_create_user_command("Snippets", ":Telescope luasnip", {})
vim.api.nvim_create_user_command("Symbols", ":Telescope lsp_document_symbols", {})
vim.api.nvim_create_user_command("References", ":Telescope lsp_references", {})
vim.api.nvim_create_user_command("Definition", function() vim.lsp.buf.definition() end, {})
vim.api.nvim_create_user_command("Diagnostics", ":Telescope diagnostics", {})
vim.api.nvim_create_user_command("Format", function() vim.lsp.buf.format() end, {})
vim.api.nvim_create_user_command("Close",":bd" , {})
vim.api.nvim_create_user_command("ForceClose",":bd!" , {})

vim.api.nvim_create_user_command("SignatureHelp", function() vim.lsp.buf.signature_help() end, {})
vim.api.nvim_create_user_command("Docstring", ":DogeGenerate", {})
-- Debug
vim.api.nvim_create_user_command("BreakPoint", function() require("dap").toggle_breakpoint() end, {})
vim.api.nvim_create_user_command("Debug", function() require("dap").continue() end, {})
vim.api.nvim_create_user_command("DebugContinue", function() require("dap").continue() end, {})
vim.api.nvim_create_user_command("DebugUI", function()  require("dapui").toggle() end, {})
vim.api.nvim_create_user_command("DebugFloat", function()  require("dapui").float_element() end, {})
vim.api.nvim_create_user_command("DebugConsole", function()  require("dapui").float_element("console") end, {})
vim.api.nvim_create_user_command("DebugScopes", function()  require("dapui").float_element("scopes") end, {})
vim.api.nvim_set_keymap('n', '<C-d>', ':DebugUI<cr>', {noremap = true, silent = true})

-- Test
vim.api.nvim_create_user_command("PyTest", function() require("helpers.pytest").current_test() end, {})
vim.api.nvim_set_keymap('n', '<F8>', ':PyTest<cr>', {noremap = true, silent = true})
-- jump to error in debug console / test output under cursor (lines starting with <path>:<line_number>)
vim.api.nvim_create_user_command("JumpToError", function() require("helpers.pytest").jump_to_error() end, {})

-- vim.api.nvim_set_keymap('t', '<C-t>', '<C-\\><C-n>:CFloatTerm<CR>', {noremap = true, silent = true})
vim.api.nvim_set_keymap('t', '<Esc><Esc>', '<C-\\><C-n>:CFloatTerm<CR>', {noremap = true, silent = true})

-- Jump between windows with C-Dir-Dir
vim.api.nvim_set_keymap('n', '<C-Left><C-Left>', '<C-w>h', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<C-Down><C-Down>', '<C-w>j', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<C-Up><C-Up>', '<C-w>k', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<C-Right><C-Right>', '<C-w>l', { noremap = true, silent = true })

-- Destroy buffer with C-x
vim.api.nvim_set_keymap('n', '<C-x>', ':Close<cr>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<C-X>', ':ForceClose<cr>', { noremap = true, silent = true })
--
-- Doc

