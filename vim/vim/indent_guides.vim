" vim立ち上げ時に自動的にvim-indent-guidesをオンにする
let g:indent_guides_enable_on_vim_startup = 1

" 自動で色を付ける
let g:indent_guides_auto_colors = 0

" 色の変化の幅(?)。パーセンテージらしい
" let g:indent_guides_color_change_percent = 10

" IndentGuideの色を設定
hi IndentGuidesOdd  ctermbg=darkgrey
hi IndentGuidesEven ctermbg=lightgrey

" インデントの色
" autocmd VimEnter,Colorscheme * :hi IndentGuidesOdd ctermbg=darkgrey guibg=darkgrey ctermbg=3

" 二段階目のインデントの色
" autocmd VimEnter,Colorscheme * :hi IndentGuidesEven ctermbg=lightgrey guibg=lightgrey ctermbg=4

let g:indent_guides_start_level = 1

"インデントの色付け幅
let g:indent_guides_guide_size = 1

