-- Keep writable editor state out of the Home Manager configuration.
vim.opt.undofile = true
vim.cmd("syntax enable")
vim.cmd([[
exec "nohlsearch"


" indentLine
autocmd FileType json,markdown,http let g:indentLine_conceallevel = 0
" vim-json
autocmd FileType json,markdown,http let g:vim_json_syntax_conceal = 0

autocmd VimEnter * silent! Gitsigns toggle_current_line_blame
autocmd FocusGained,BufEnter,CursorHold * checktime
]])
