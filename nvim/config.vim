" =========================================================
" for functionality that I did not bother to rewrite in lua
" =========================================================

filetype plugin indent on

packadd termdebug
tnoremap <C-w> <C-\><C-n><C-w>
autocmd BufWinEnter,WinEnter term://* startinsert
" autocmd TabClosed * tabprevious
nnoremap <C-s> :tabe +term

set path=.,**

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
" set foldenable
set foldmethod=syntax
set foldlevel=5
set foldcolumn=0
set nofoldenable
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

" ============
" РУССКИЙ ЯЗЫК
" ============

" возможность переключать раскладку на русскую в режиме вставки по <Ctrl 6> или <Ctrl ^>, как посмотреть
set keymap=russian-jcukenwin
set iminsert=0   " эта строка делает по-умолчанию английскую раскладку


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

" Ctrl+s to ender shell from any mode
noremap  <silent> <C-S>  :term<CR>a
vnoremap <silent> <C-S> <C-C>:term<CR>a
inoremap <silent> <C-S> <C-O>:term<CR>
au TermOpen * setlocal nonumber
