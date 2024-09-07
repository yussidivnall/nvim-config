vim.cmd("set expandtab")
vim.cmd("set number")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.g.mapleader = " "
vim.keymap.set("n", "<C-h>", ":bp<CR>", {})
vim.keymap.set("n", "<C-l>", ":bn<CR>", {})
