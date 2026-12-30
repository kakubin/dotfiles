set encoding=utf-8
scriptencoding utf-8

" vim/nvim共通の設定
for s:file in glob('$HOME/.vim/common/*.vim', 0, 1)
  execute 'source' fnameescape(s:file)
endfor

" ここから下はvim専用
set ambiwidth=double " □や○文字が崩れる問題を解決
set clipboard+=unnamed

augroup ReloadVimrc
  autocmd!
  autocmd BufWritePost *vimrc,*/.vim/common/*.vim source $MYVIMRC
  autocmd BufWritePost *gvimrc if has('gui_running') | source $MYGVIMRC | endif
augroup END

syntax on
nnoremap ,s. :<C-u>source $MYVIMRC<CR>

" plug section
let s:plug_manager_path = expand('$HOME/.vim/autoload/plug.vim')
if !filereadable(s:plug_manager_path)
  execute '!curl -fLo ' . s:plug_manager_path .
        \ ' --create-dirs' .
        \ ' https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
endif

packadd! editorconfig

" PluginManager
call plug#begin('~/.vim/plugged')

" document
Plug 'vim-jp/vimdoc-ja'
" $ brew install lynx
" $ gem install refe2 #refeをインストール
" $ bitclust setup #refeのセットアップ
Plug 'thinca/vim-ref'
let g:ref_refe_cmd = $HOME.'/.rbenv/shims/refe'

" completion
Plug 'vim-denops/denops.vim'
Plug 'Shougo/ddc.vim'
Plug 'Shougo/ddc-ui-native'
Plug 'Shougo/ddc-around'
Plug 'tani/ddc-fuzzy'

" fuzzy finder
Plug 'Shougo/ddu.vim'

"" ui
Plug 'Shougo/ddu-ui-ff'
"" source
Plug 'Shougo/ddu-source-file_rec'
Plug 'shun/ddu-source-rg'
"" filter
Plug 'Shougo/ddu-filter-matcher_substring'
"" kind
Plug 'Shougo/ddu-kind-file'

" lsp
Plug 'prabirshrestha/vim-lsp'
Plug 'mattn/vim-lsp-settings'
Plug 'shun/ddc-vim-lsp'

" snippets
if has('python3')
  Plug 'matsui54/ddc-ultisnips'
  Plug 'SirVer/ultisnips'
  Plug 'thomasfaingnaert/vim-lsp-snippets'
  Plug 'thomasfaingnaert/vim-lsp-ultisnips'
endif
Plug 'honza/vim-snippets'

" style
Plug 'kakubin/darcula'
" Plug 'cocopon/iceberg.vim'
Plug 'vim-airline/vim-airline'
Plug 'osyo-manga/vim-brightest'
Plug 't9md/vim-quickhl'
" Plug 'sheerun/vim-polyglot'

Plug 'alvan/vim-closetag'
" Plug 'tpope/vim-endwise'
Plug 'tpope/vim-surround'
Plug 'scrooloose/nerdtree'
Plug 'simeji/winresizer'

" operation
Plug 'easymotion/vim-easymotion'
Plug 'vim-scripts/vim-auto-save'
Plug 'preservim/nerdcommenter'
" Plug 'glidenote/memolist.vim'
Plug 'thinca/vim-quickrun'
Plug 'Shougo/vimproc.vim', {'do' : 'make'}
Plug 'markonm/traces.vim'

" FZF
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'

" browser
Plug 'tyru/open-browser.vim'
Plug 'alpaca-tc/alpaca_github.vim'

" git
Plug 'iberianpig/tig-explorer.vim'
Plug 'airblade/vim-gitgutter'
Plug 'tpope/vim-fugitive'

" rails
Plug 'tpope/vim-rails'
Plug 'slim-template/vim-slim'
Plug 'pocke/rbs.vim'

" vue
" Plug 'posva/vim-vue'

" javascript
" just in case
Plug 'othree/yajs.vim'

Plug 'prettier/vim-prettier'

" typescript
" Plug 'leafgarland/typescript-vim'
" Plug 'peitalin/vim-jsx-typescript'

" graphql
" Plug 'jparise/vim-graphql'

" terraform
" Plug 'hashivim/vim-terraform'

" go
Plug 'mattn/vim-goimports'

" latex
" Plug 'lervag/vimtex'

" markdown
" Plug 'kat0h/bufpreview.vim'

call plug#end()

filetype plugin indent on

syntax enable
colorscheme darcula
" colorscheme iceberg
" set background=dark

" plugin config================================
" vim-brightest'
let g:brightest#highlight = {
      \ "group" : "BrightestUnderline"
      \ }
let g:brightest#enable_filetypes = {
      \ "_": 1,
      \ }

nmap <Space>q <Plug>(quickhl-manual-this)
xmap <Space>q <Plug>(quickhl-manual-this)
nmap <Space>M <Plug>(quickhl-manual-reset)
xmap <Space>M <Plug>(quickhl-manual-reset)

" vim-auto-save
let g:auto_save = 1
let g:auto_save_in_insert_mode = 0
let g:auto_save_silent = 1

" let g:prettier#autoformat = 1
let g:prettier_exec_cmd = 'yarn prettierlint --write'
" let g:prettier#autoformat_config_present = 1

" ddc
call ddc#custom#patch_global('ui', 'native')
call ddc#custom#patch_global('sources', ['vim-lsp', 'around', 'ultisnips'])
call ddc#custom#patch_global('sourceOptions', {
      \ 'vim-lsp': {'mark': 'LS'},
      \ 'around': {'mark': 'Around'},
      \ 'ultisnips': {'mark': 'Snip'},
      \ '_': {
      \   'matchers': ['matcher_fuzzy'],
      \   'sorters': ['sorter_fuzzy'],
      \   'converters': ['converter_fuzzy'],
      \ }})
call ddc#custom#patch_global('filterParams', {
      \ 'converter_fuzzy': {'hlGroup': 'SpellBad'},
      \ })
call ddc#enable()

" lsp
let g:lsp_diagnostics_echo_cursor = 1
let g:lsp_settings_filetype_vue = ['volar-server', 'typescript-language-server']
let g:lsp_settings_filetype_ruby = ['ruby-lsp', 'rubocop-lsp-mode'] ", 'typeprof']
let g:lsp_settings_filetype_sql = ['sqls']
" let g:lsp_semantic_enabled = 1
nnoremap <silent><C-J> <plug>(lsp-next-diagnostic)
nnoremap <silent><C-K> <plug>(lsp-previous-diagnostic)
nnoremap <Leader>sd <plug>(lsp-definition)

nnoremap gi :LspDefinition<CR>
nnoremap gh :LspHover<CR>

augroup lsp_deno
  au!
  au BufWritePre *.ts *.tsx LspDocumentFormatSync
augroup END


" NERDTree
let g:NERDTreeShowHidden=1
nnoremap <silent><Leader>t :NERDTreeToggle<CR>
let g:NERDTreeIgnore=['\.git$', '\.clean$', '\.swp$', '\.bak$', '\~$', '\.DS_Store', '__pycache__$']

" easymotion
" map f <Plug>(easymotion-fl)
" map t <Plug>(easymotion-tl)
" map F <Plug>(easymotion-Fl)
" map T <Plug>(easymotion-Tl)

" fuzzy finder
" call ddu#custom#patch_global(#{
"     \   ui: 'ff',
"     \   sourceParams : #{
"     \     rg : #{
"     \       args: ['--column', '--no-heading', '--color', 'never'],
"     \     },
"     \   },
"     \   },
"     \   kindOptions: #{
"     \     file: #{
"     \       defaultAction: 'open',
"     \     },
"     \   }
"     \ })
call ddu#custom#patch_global({
    \   'ui': 'ff',
    \   'uiParams': {
    \     'ff': {
    \       'startFilter': v:true,
    \     }
    \   },
    \   'sources': [
    \     {
    \       'name': 'file_rec',
    \       'params': #{
    \          path: expand("%")
    \       }
    \     }
    \   ],
    \   'sourceOptions': {
    \     '_': {
    \       'matchers': ['matcher_substring'],
    \     },
    \   },
    \   'kindOptions': {
    \     'file': {
    \       'defaultAction': 'open',
    \     },
    \   }
    \ })

nnoremap FF :call ddu#start()<CR>

function! s:ddu_my_settings() abort
  nnoremap <buffer><silent> <CR>
        \ <Cmd>call ddu#ui#ff#do_action('itemAction')<CR>
  nnoremap <buffer><silent> <Space>
        \ <Cmd>call ddu#ui#ff#do_action('toggleSelectItem')<CR>
  nnoremap <buffer><silent> i
        \ <Cmd>call ddu#ui#ff#do_action('openFilterWindow')<CR>
  nnoremap <buffer><silent> q
        \ <Cmd>call ddu#ui#ff#do_action('quit')<CR>
endfunction
autocmd FileType ddu-ff call s:ddu_my_settings()

function! s:ddu_filter_my_settings() abort
  inoremap <buffer><silent> <CR>
  \ <Esc><Cmd>close<CR>
  nnoremap <buffer><silent> <CR>
  \ <Cmd>close<CR>
  nnoremap <buffer><silent> q
  \ <Cmd>close<CR>
endfunction
autocmd FileType ddu-ff-filter call s:ddu_filter_my_settings()

nnoremap ff :GFiles<CR>
nnoremap fs :GFiles?<CR>
nnoremap fb :Buffers<CR>
nnoremap fl :Lines<CR>
" fzf.vimの定義でhiddenが入っていないので被せでオプション追加を再定義
" https://github.com/junegunn/fzf.vim/blob/1e054c1d075d87903647db9320116d360eb8b024/plugin/fzf.vim#L63C65-L63C216
command! -bang -nargs=* Rg
  \ call fzf#vim#grep(
  \   'rg --hidden -g "!.git/*" --column --line-number --no-heading --color=always --smart-case -- '.shellescape(<q-args>), 1,
  \   fzf#vim#with_preview(), <bang>0)
nnoremap fr :Rg<CR>
let g:fzf_layout = { 'window': { 'width': 0.9, 'height': 0.9 } }

" snippets
let g:UltiSnipsExpandTrigger="<c-e>"
let g:UltiSnipsJumpForwardTrigger="<c-b>"
let g:UltiSnipsJumpBackwardTrigger="<c-z>"
nnoremap <Leader>sn :UltiSnipsEdit<CR>

" close-tag
let g:closetag_filenames = '*.html,*.vue'

" ググる
nnoremap <Leader>g :<C-u>OpenBrowserSearch<Space><C-r><C-w><Enter>

" Open current file on github
nmap gO :GhFile<CR>
" Open pull request of last commit on github
nmap gP :GhPullRequestCurrentLine<CR>

" markdown
nnoremap <silent> <Leader>pm :<C-u>PreviewMarkdownToggle<CR>

" tex
" let g:vimtex_view_general_viewer = 'evince'

for file in split(glob('$HOME/.vim/_config/*.vim'), '\n')
  exe 'source' file
endfor
