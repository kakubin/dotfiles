scriptencoding utf-8
" 共通のキーマップ.

let g:mapleader = "\<Space>"

nnoremap <silent> <Esc><Esc> :nohlsearch<CR><ESC>

nnoremap j gj
nnoremap k gk
" nnoremap <C-w>v <C-w>v<C-w>l
" nnoremap <C-w>s <C-w>s<C-w>j
nnoremap Y y$
nnoremap $ g_

inoremap <C-j> <Down>
inoremap <C-k> <Up>
inoremap <C-h> <Left>
inoremap <C-l> <Right>

inoremap <expr><Tab>   pumvisible() ? "\<Down>" : "\<Tab>"
inoremap <expr><S-Tab> pumvisible() ? "\<Up>" : "\<S-Tab>"

nnoremap ,.  :<C-u>edit $MYVIMRC<CR>

nnoremap <silent> <C-H> :<C-u>tabprev<CR>
nnoremap <silent> <C-L> :<C-u>tabnext<CR>
nnoremap <C-B> <C-^>

cnoremap <C-p> <Up>
noremap x "_x
noremap <expr> 0 getline('.')[0 : col('.') - 2] =~# '^\s\+$' ? '0' : '^'
nnoremap q: :q

vnoremap <silent> y y`]
nnoremap <silent> p p`]

" Make sure pasting in visual mode doesn't replace paste buffer
function! RestoreRegister()
  let @+ = s:restore_reg
  return ''
endfunction
function! s:Repl()
  let s:restore_reg = @+
  return "p@=RestoreRegister()\<cr>"
endfunction
vmap <silent> <expr> p <sid>Repl()
