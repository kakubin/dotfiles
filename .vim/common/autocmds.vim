scriptencoding utf-8
" 共通のautocmd.

augroup CursorLine
  autocmd!
  autocmd InsertEnter,InsertLeave * set cursorline!
augroup END

" 行末空白が意味を持つfiletypeは除外する
function! s:delete_trailing_space() abort
  if &filetype =~# '^\%(gitcommit\|markdown\|diff\)$'
    return
  endif
  let l:view = winsaveview()
  keeppatterns %s/\s\+$//e
  call winrestview(l:view)
endfunction

augroup DeleteSpace
  autocmd!
  autocmd BufWritePre * call s:delete_trailing_space()
augroup END

augroup ReloadBefore
  autocmd!
  autocmd BufEnter,InsertEnter,CursorHold,CursorHoldI * checktime
  " FocusGained
augroup END
