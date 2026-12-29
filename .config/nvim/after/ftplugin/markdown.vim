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
