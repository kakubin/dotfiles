scriptencoding utf-8
" vim/nvim共通のオプション.

" Encoding
set encoding=utf-8
set fileencoding=utf-8 " 保存時の文字コード
set fileencodings=utf-8,ucs-bom,iso-2022-jp,cp932,euc-jp,sjis " 読み込み時の文字コードの自動判別. 左側が優先される
set fileformats=unix,dos,mac " 改行コードの自動判別. 左側が優先される

set wildmenu
" set wildmode=list:longest
set autoread
set hidden
set mouse=a
set ttimeoutlen=150
set noswapfile
set belloff=all
set clipboard=unnamedplus

" Indent
set autoindent
set smartindent
set tabstop=2
set softtabstop=2
set shiftwidth=2
" set smarttab
set expandtab

" Search
set ignorecase
set smartcase
set wrapscan
set incsearch
set hlsearch

" Open new split panes to right and bottom, which feels more natural
set splitbelow
set splitright

" Completion
set complete=.,w,b,u,U,s,i,d,t
set completeopt& completeopt+=menuone completeopt+=noinsert completeopt-=preview

" View
set nowrap
set number
set cursorline

" fold by indent
set foldmethod=indent
set foldlevel=9

set display=lastline
