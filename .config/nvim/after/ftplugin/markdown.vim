" Author: Rafael Cavalcanti <https://rafaelc.org/dev>

" Use 2 spaces
setlocal tabstop=2 shiftwidth=2 softtabstop=-1 expandtab

" Enable folding
setlocal foldenable

" Turn spell check on, except on vimdiff
if ! &diff | setlocal spell | endif

" Create a markdown link structure with the URL from clipboard.
nnoremap <buffer> <leader>ml i[](<C-o>p)<Esc>F[a

" Set Toc shortcut
nnoremap <buffer><silent> <leader>mt :Toc<CR>

" Set pandoc shortcut
nnoremap <buffer><silent> <leader>mp :w<CR>:silent !pandoc --defaults markdown.yml '%' -o '%:r.pdf'<CR>:silent !gio open '%:r.pdf'<CR>

" Use friendlier line navigation
nnoremap <buffer> <expr> j v:count == 0 ? 'gj' : 'j'
nnoremap <buffer> <expr> k v:count == 0 ? 'gk' : 'k'
vnoremap <buffer> <expr> j v:count == 0 ? 'gj' : 'j'
vnoremap <buffer> <expr> k v:count == 0 ? 'gk' : 'k'

" :Reindent [N] - convert the file's indentation to N spaces per level.
" Without N, use tabstop. Assumes the current shiftwidth (detected by
" vim-sleuth) matches the file. Only affects spaces, not tabs.
" Scales all leading spaces, including code blocks and continuation lines.
function! s:Reindent(n) abort
  let l:from = shiftwidth()
  let l:to = empty(a:n) ? &tabstop : str2nr(a:n)

  if l:to <= 0
    echohl ErrorMsg
    echomsg 'Reindent: N must be a positive number'
    echohl None
    return
  endif

  let l:view = winsaveview()
  " Use # as separator, since the expression contains /
  %s#^ \+#\=repeat(' ', len(submatch(0)) * l:to / l:from)#e
  let &l:shiftwidth = l:to
  call winrestview(l:view)
endfunction

command! -buffer -nargs=? Reindent call s:Reindent(<q-args>)
