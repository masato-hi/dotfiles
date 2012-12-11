
" vim の独自拡張機能を使う(viとの互換性をとらない)
set nocompatible

" 文字コードを指定する
set encoding=utf-8

" ファイルエンコードを指定する
set fileencodings=utf-8

" 自動認識させる改行コードを指定する
set fileformats=unix,dos

" 検索時に大文字小文字を区別しない
set ignorecase

" 検索語に大文字を混ぜると検索時に大文字を区別する
set smartcase

" 検索語にマッチした単語をハイライトする
" 逆は [ set nohlsearch ]
set hlsearch

" インクリメンタルサーチを使う ( 検索語を入れている途中から随時マッチする文字列の検索を開始)
" 逆は [ set noincsearch ]
set incsearch

" 行番号を表示する
" 逆は [ set nonumber ]
set number

" 括弧入力時に対応する括弧を強調する
set showmatch

" 構文ごとに色分け表示する
" 逆は [ syntax off ]
syntax on

" [ syntax on ] の場合のコメント文の色を変更する
highlight Comment ctermfg=Blue

" ウィンドウ幅で行を折り返す
" 逆は [ set nowrap ]
set wrap

" インサートモード時にバックスペースを有効にする
set backspace=indent,eol,start

" タブをスペース4文字に展開
set expandtab
set tabstop=2
set softtabstop=2
set shiftwidth=2

" autocmd FileType python setl autoindent
" autocmd FileType python setl smartindent cinwords=if,elif,else,for,while,try,except,finally,def,class
"autocmd FileType python setl tabstop=8 expandtab shiftwidth=4 softtabstop=4
"
"autocmd FileType ruby setl tabstop=8 expandtab shiftwidth=2 softtabstop=2
"
"autocmd FileType html setl tabstop=8 expandtab shiftwidth=4 softtabstop=4
"
"syntax on
"" filetype plugin indent on
"let python_highlight_all = 1
"
"filetype plugin on
"
" let g:pydiction_location = '~/.vim/pydiction-1.2/complete-dict'

" if has("autocmd")
"    autocmd FileType python set complete+=k~/.vim/pydiction-1.2 iskeyword+=.,(
"    endif

autocmd FileType * setl formatoptions-=ro

nnoremap <C-n> :set nonumber!<CR>


