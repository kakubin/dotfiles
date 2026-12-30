function! s:path2project_directory_git(path) abort
  let parent = a:path

  while 1
    let path = parent . '/.git'
    if isdirectory(path) || filereadable(path)
      return parent
    endif
    let next = fnamemodify(parent, ':h')
    if next == parent
      return ''
    endif
    let parent = next
  endwhile
endfunction

function! s:fetch_absolute_path()
  let @+ = expand('%:p')
endfunction

function! s:copy_absolute_path()
  call s:fetch_absolute_path()
  echo 'Copy absolute path: ' . @+
endfunction

function! s:copy_relative_path_from_root()
  let path = expand('%:p')
  let git_root = s:path2project_directory_git(path)
  " gitリポジトリ外では絶対パスをコピーする
  if git_root ==# ''
    call s:copy_absolute_path()
    return
  endif
  let @+ = '.' . strpart(path, strlen(git_root))
  echo 'Copy relative path: ' . @+
endfunction

" augroup MyAutoCmd
"   autocmd WinEnter <buffer> checktime
" augroup END

nmap cpa :call <SID>copy_absolute_path()<CR>
nmap cpr :call <SID>copy_relative_path_from_root()<CR>
