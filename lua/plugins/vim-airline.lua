return {
  "vim-airline/vim-airline",
  dependencies = {
    "vim-airline/vim-airline-themes"
  },
  config = function()
    vim.g["airline#extensions#tabline#enabled"] = 1
    vim.g["airline_powerline_fonts"] = 1
    vim.g["airline#extensions#tabline#formatter"] = "unique_tail_improved"
    vim.g["airline#extensions#tabline#buffer_nr_show"] = 1
  --   vim.g["airline_theme"] = "catppuccin"
  end
}
