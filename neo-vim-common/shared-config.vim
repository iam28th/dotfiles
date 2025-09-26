autocmd VimEnter * :clearjumps " clear jump history at the start

let mapleader="\<space>"

set number

" C-n etc fills longest shared prefix
set completeopt+=longest

" enable persistent undo-s between sessions
set undofile

syntax on

set splitright " where new splits are created
set splitbelow

" hides buffers when circling switching between them.
" The warning about unsaved changes will be raised only
" when attempted to exit Vim
set hidden

set smartindent

" Ctrl-l now turns off highlighting until the next search is performed
" (atop of its usual behaviour, which is redrawing the screen)
nnoremap <silent> <C-l> :<C-u>nohlsearch<CR><C-l>

" Preview the first match
set incsearch

" возможность переключать раскладку на русскую в режиме вставки по <Ctrl 6> или <Ctrl ^>, как посмотреть
set keymap=russian-jcukenwin
set iminsert=0   " эта строка делает по-умолчанию английскую раскладку

" ====================
" BUFFERS/TABS/WINDOWS
" ====================

" to close window with and its buffer at the same time
nnoremap <C-w>b :bdelete<CR>
" toggle wrap (useful in vimdiff)
nnoremap zw :<C-u>windo set wrap!<CR>

" ========================
" NAVIGATION THROUGH LISTS
" ========================

" buffers
nnoremap <silent> [b :bprevious<CR>
nnoremap <silent> ]b :bnext<CR>
" quickfix list
nnoremap <silent> [c :cprevious<CR>
nnoremap <silent> ]c :cnext<CR>
" tags list
nnoremap <silent> [t :tprevious<CR>
nnoremap <silent> ]t :tnext<CR>

" ========
" FOLDINDG
" ========
nnoremap zi :<C-u>call <SID>ToggleFoldColumn()<CR>zi
nnoremap zo :<C-u>call <SID>SetFoldColumn()<CR>zo
nnoremap zr :<C-u>call <SID>SetFoldColumn()<CR>zr
nnoremap zm :<C-u>call <SID>SetFoldColumn()<CR>zm
nnoremap zc :<C-u>call <SID>SetFoldColumn()<CR>zc
nnoremap zO :<C-u>call <SID>SetFoldColumn()<CR>zO
nnoremap zC :<C-u>call <SID>SetFoldColumn()<CR>zC
nnoremap zM :<C-u>call <SID>SetFoldColumn()<CR>zM

function! s:ToggleFoldColumn()
    if &foldcolumn
        setlocal foldcolumn=0
    else
        setlocal foldcolumn=3
    endif
endfunction

function! s:SetFoldColumn()
    if &foldcolumn == 0
        setlocal foldcolumn=3
    endif
endfunction
" ====
" MISC
" ====

" Make Y behave like the other capital letters D and C (yank til end)
nnoremap Y y$
