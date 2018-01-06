filetype off

set nocompatible

if has('vim_starting')
  set runtimepath+=~/.vim/bundle/neobundle.vim/
endif

call neobundle#begin(expand('~/.vim/bundle/'))

NeoBundle 'vim-ruby/vim-ruby'
NeoBundle 'Shougo/unite.vim'
NeoBundle 'thinca/vim-quickrun'
NeoBundle 'python.vim'
NeoBundle 'Pydiction'
NeoBundle 'Solarized'
NeoBundle 'desert.vim'
NeoBundle 'nathanaelkane/vim-indent-guides'
NeoBundle 'tpope/vim-rails'
NeoBundle 'scrooloose/nerdtree'
NeoBundle 'motemen/git-vim'
NeoBundle 'yuratomo/w3m.vim'
NeoBundle 'hail2u/vim-css3-syntax'
NeoBundle 'othree/html5.vim'
" NeoBundle 'taichouchou2/vim-javascript'
NeoBundle 'kchmck/vim-coffee-script'


call neobundle#end()

" Installation check.
if neobundle#exists_not_installed_bundles()
  NeoBundleInstall
  "echomsg 'Not installed bundles : ' .
  "      \ string(neobundle#get_not_installed_bundle_names())
  "echomsg 'Please execute ":NeoBundleInstall" command.'
  "finish
endif

filetype plugin indent on


