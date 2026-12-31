" Trash or delete current file
" Author: Rafael Cavalcanti <https://rafaelc.org/dev>

function! TrashFile()
  if expand("%") == ""
    echo "File is not saved."
    return
  endif

  let l:filename = expand('%:p')
  let l:use_trash = executable('trash')
  let l:question = l:use_trash
        \ ? "Move file to trash?"
        \ : "Trash command not found. Permanently delete file?"

  if confirm(l:question, "&Yes\n&No", 2) != 1
    return
  endif

  if l:use_trash
    let l:output = system('trash ' . shellescape(l:filename))
    let l:failed = v:shell_error != 0
  else
    let l:output = ''
    let l:failed = delete(l:filename) != 0
  endif

  " Keep the buffer, as the file still exists
  if l:failed
    echohl ErrorMsg
    echomsg 'Could not remove file.'
    " echomsg shows line breaks as ^@, so print line by line
    for l:line in split(l:output, "\n")
      echomsg l:line
    endfor
    echohl None

    return
  endif

  bdelete!
endfunction
