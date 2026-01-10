" =========================================================
" for functionality that I did not bother to rewrite in lua
" =========================================================

" because of the order configuration files are loaded at startup,
" this must be in the actual vimrc (and not in the shared config)
set exrc 

set cursorline

filetype plugin indent on

packadd! termdebug

tnoremap <C-w> <C-\><C-n><C-w>
autocmd BufWinEnter,WinEnter term://* startinsert
autocmd TabClosed * tabprevious
" Ctrl+s to ender shell from
nnoremap <C-s> :tabe +term<CR>a
inoremap <C-S> <C-O>:tabe +term<CR>
" inoremap <silent> <C-S> <C-O>:term<CR>

set path=.,**
" https://vim.fandom.com/wiki/Great_wildmode/wildmenu_and_console_mouse
" set wildmenu
" set wildmode=longest:full,full
" is more of what I was looking for. On the first tab it will act as
" longest:full, showing the wildmenu but only populating the longest string
" found. The second tab will populate the first full match, which happens to
" be the first in the wildmenu. You are also free at this point to use the
" wildmenu to select what options you want. If you still want to see a list of
" candidates with the old stile, you can press <c-d>.

" ==============
" C/C++ SPEFIFIC
" ==============
autocmd filetype c,h,cc,cpp,hpp nnoremap <C-j> :make! <Bar> cwindow 10 <CR><CR><CR>
autocmd filetype c,h,cc,cpp,hpp nnoremap <F10> :make clean<CR><CR><CR>
autocmd filetype c,h,cc,cpp,hpp nnoremap <F9> :Termdebug <CR><C-\><C-n><C-w>K<C-w>j<C-w>H<C-w>l
if (has('nvim'))
    autocmd filetype c,h,cc,cpp,hpp nnoremap <F4> :ClangdSwitchSourceHeader<CR>
endif

" ====================
" BUFFERS/TABS/WINDOWS
" ====================

" to close window with and its buffer at the same time
" nnoremap <C-w>b :bdelete<CR>
" " toggle wrap (useful in vimdiff)
" nnoremap zw :<C-u>windo set wrap!<CR>

" buffers
" nnoremap <silent> [b :bprevious<CR>
" nnoremap <silent> ]b :bnext<CR>
" " quickfix list
" nnoremap <silent> [c :cprevious<CR>
" nnoremap <silent> ]c :cnext<CR>
" " tags list
" nnoremap <silent> [t :tprevious<CR>
" nnoremap <silent> ]t :tnext<CR>

" ========
" FOLDINDG
" ========
" nnoremap zi :<C-u>call <SID>ToggleFoldColumn()<CR>zi
" nnoremap zo :<C-u>call <SID>SetFoldColumn()<CR>zo
" nnoremap zr :<C-u>call <SID>SetFoldColumn()<CR>zr
" nnoremap zm :<C-u>call <SID>SetFoldColumn()<CR>zm
" nnoremap zc :<C-u>call <SID>SetFoldColumn()<CR>zc
" nnoremap zO :<C-u>call <SID>SetFoldColumn()<CR>zO
" nnoremap zC :<C-u>call <SID>SetFoldColumn()<CR>zC
" nnoremap zM :<C-u>call <SID>SetFoldColumn()<CR>zM
" 
" function! s:ToggleFoldColumn()
"     if &foldcolumn
"         setlocal foldcolumn=0
"     else
"         setlocal foldcolumn=3
"     endif
" endfunction
" 
" function! s:SetFoldColumn()
"     if &foldcolumn == 0
"         setlocal foldcolumn=3
"     endif
" endfunction
" 

" ==========
" APPEARENCE
" ==========
syntax on
highlight VertSplit cterm=NONE
highlight ColorColumn ctermbg=1
" try
"     " colorscheme retrobox
"     colorscheme habamax
" catch /.*/
"     colorscheme slate
" endtry
highlight Search ctermbg=58
highlight FoldColumn ctermbg=233 ctermfg=196
highlight Folded ctermbg=233 ctermfg=196
highlight debugPC ctermbg=236 ctermfg=none
highlight QuickFixLine ctermbg=9

" makes vimdiff less colourful and more readable, as in this answer:
" https://stackoverflow.com/questions/2019281/load-different-colorscheme-when-using-vimdiff
highlight DiffAdd    cterm=bold ctermfg=none ctermbg=234
highlight DiffDelete cterm=bold ctermfg=none ctermbg=234
highlight DiffChange cterm=bold ctermfg=none ctermbg=234
highlight DiffText   cterm=bold ctermfg=none ctermbg=237
highlight Comment cterm=italic

" ====
" MISC
" ====
" redefine & to run previous substitute command
" with preserving flags (it doesn't by default)
nnoremap & :&&<CR>
xnoremap & :&&<CR>

au TermOpen * setlocal nonumber

" =====
" VIEWS 
" =====
set viewoptions-=options
" automatically save & restore views for C++ files
augroup cpp_views
    autocmd!
    autocmd BufWinLeave * if &ft == 'cpp' | mkview | endif
    autocmd BufWinEnter * if &ft == 'cpp' | silent! loadview | endif
augroup END
