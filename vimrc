" autoinstall vim-plug
let data_dir = has('nvim') ? stdpath('data') . '/site' : '~/.vim'
if empty(glob(data_dir . '/autoload/plug.vim'))
  silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin()
" The default plugin directory will be as follows:
"   - Vim (Linux/macOS): '~/.vim/pluggedg
"   - Vim (Windows): '~/vimfiles/plugged'
"   - Neovim (Linux/macOS/Windows): stdpath('data') . '/plugged'
" You can specify a custom plugin directory by passing it as the argument
"   - e.g. `call plug#begin('~/.vim/plugged')`
"   - Avoid using standard Vim directory names like 'plugin'

Plug 'https://github.com/tpope/vim-fugitive'

Plug 'dylanaraps/wal.vim'
" colorscheme wal

Plug 'https://github.com/preservim/vim-indent-guides'
autocmd VimEnter,Colorscheme * :hi IndentGuidesOdd  guibg=red   ctermbg=8
autocmd VimEnter,Colorscheme * :hi IndentGuidesEven guibg=green ctermbg=0
let g:indent_guides_guide_size = 1
let g:indent_guides_start_level = 2
let g:indent_guides_auto_colors = 0

" Make sure you use single quotes
" Shorthand notation; fetches https://github.com/junegunn/vim-easy-align
" Plug 'https://github.com/LukeGoodsell/nextflow-vim'
" Plug 'vlime/vlime', {'rtp': 'vim/'}
"
"
" " Initialize plugin system
" " - Automatically executes `filetype plugin indent on` and `syntax enable`.
call plug#end()
" You can revert the settings after the call like so:
"   filetype indent off   " Disable file-type-specific indentation
"   syntax off            " Disable syntax highlighting =======


" GENERAL
" =======

" automatic filetype detection and applying relevant indentation settings
filetype plugin indent on

let $RTP=split(&runtimepath, ',')[0]
let $RC="$HOME/.vim/vimrc"

" automatic reloading of .vimrc
autocmd! bufwritepost .vimrc source %

set autowrite

set number

" Enable local .vimrc/.exrc
set exrc

set path=.,**
" set noswapfile

" bind F4 to perform Vimgrep on word under cursor
map <F4> :execute "vimgrep /" . expand("<cword>") . "/gj **" <Bar> cw<CR>

" ===============
" TABS AND SPACES
" ===============
" commented out because better to use language-specific settings

set tabstop=4
set shiftwidth=4
set softtabstop=4

set expandtab    " type spaces when Tab is pressed
set autoindent   " copy indent from current line when starting a new line

" F5 in Insert Mode toggles autoindent (and some other options), preserving indentation when
" pasting from system clipboard via Ctrl Shift V
set pastetoggle=<f5>

" Remove trailing spaces in the end of file upon w command
autocmd BufWritePre * if &ft != "cmusrc" | %s/\s\+$//e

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

" ================
" SEARCH & REPLACE
" ================
if &t_Co > 2 || has("gui_running")
  " Switch on highlighting the last used search pattern.
  set hlsearch
endif
" Ctrl-l now turns off highlighting until the next search is performed
" (atop of its usual behaviour, which is redrawing the screen)
nnoremap <silent> <C-l> :<C-u>nohlsearch<CR><C-l>

" Preview the first match
set incsearch

" ---------------------------------
" redefine * and # to search for the current selection Visual mode
xnoremap * :<C-u>call <SID>VSetSearch()<CR>/<C-R>=@/<CR><CR>
xnoremap # :<C-u>call <SID>VSetSearch()<CR>?<C-R>=@/<CR><CR>

function! s:VSetSearch()
  let temp = @s
  norm! gv"sy
  let @/ = '\V' . substitute(escape(@s, '/\'), '\n', '\\n', 'g')
  let @s = temp
endfunction
" -----------------------------------

" -----------------------------------
" Add a convenient function to populate arglist
" with Vimgrep results
command! -nargs=0 -bar Qargs execute 'args' QuickfixFilenames()
function! QuickfixFilenames()
  let buffer_numbers = {}
  for quickfix_item in getqflist()
    let buffer_numbers[quickfix_item['bufnr']] = bufname(quickfix_item['bufnr'])
  endfor
  return join(map(values(buffer_numbers), 'fnameescape(v:val)'))
endfunction
" -----------------------------------

" redefine & to run previous substitute command
" with preserving flags (it doesn't by default)
nnoremap & :&&<CR>
xnoremap & :&&<CR>

" ============
" РУССКИЙ ЯЗЫК
" ============

" возможность переключать раскладку на русскую в режиме вставки по <Ctrl 6> или <Ctrl ^>, как посмотреть
set keymap=russian-jcukenwin
set iminsert=0   " эта строка делает по-умолчанию английскую раскладку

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

" ====================
" BUFFERS/TABS/WINDOWS
" ====================

" hides buffers when circling switching between them.
" The warning about unsaved changes will be raised only
" when attempted to exit Vim
set hidden

" in colon-commands expands %% into path for the current window's directory
cnoremap <expr> %% getcmdtype() == ':' ? expand ('%:h').'/' : '%%'

" function to open quickfix in current window
function! OpenQuickfixHere() abort
    copen
    let bufn = bufnr('%')
    let winn = winnr()
    wincmd p
    execute 'b'.bufn
    execute winn.'close'
endfunction

" =======
" PLUGINS
" =======
set nocompatible
filetype plugin on
packadd termdebug

" TODO: move language-specific settings to sep. files
" ==============
" C/C++ SPEFIFIC
" ==============
autocmd filetype c,h,cc,cpp,hpp nnoremap <C-j> :make! <Bar> cwindow 10 <CR><CR><CR>
autocmd filetype c,h,cc,cpp,hpp nnoremap <F10> :make clean<CR><CR><CR>
autocmd filetype c,h,cc,cpp,hpp nnoremap <F9> :Termdebug <CR><C-w>2j<C-w>H<C-w>p
autocmd FileType h,cc,cpp,hpp set keywordprg=cppman

function! HeaderToggle(ext)
    let filename = expand("%:t")
    if filename =~ $".{a:ext}"
        let header_name = expand("%:r") .. ".h"
        if filereadable(header_name)
            execute $"e {header_name}"
        else
            echo "HeaderToggle: " .. header_name .. " does not exist"
        endif
    else
        let source_name = expand("%:r") .. "." .. a:ext
        if filereadable(source_name)
            execute $"e {source_name}"
        else
            echo "HeaderToggle: " .. source_name .. " does not exist"
        endif
    endif
endfunction
autocmd filetype cpp map <F4> :call HeaderToggle("cpp")<CR>
autocmd filetype c map <F4> :call HeaderToggle("c")<CR>

" ===============
" PYTHON SPECIFIC
" ===============
function! RuffFormat()
    execute 'silent !ruff format --config ~/.config/python/ruff.toml % > /dev/null 2>&1'
    execute 'silent !ruff check --select I --fix % > /dev/null 2>&1'
    execute 'edit'
endfunction
autocmd BufWritePost *.py call RuffFormat()
autocmd filetype python setlocal errorformat=error:\ Failed\ to\ parse\ %f:%l:%c:\ %m,%f:%l:%c:\ %m
" autocmd filetype python setlocal errorformat=%-G%.%#
"error: Failed to parse C_fileFormatting.py|22 col 16| Unexpected token ')'

autocmd filetype python setlocal makeprg=ruff\ check\ --config\ ~/.config/python/ruff.toml\ %
autocmd filetype python nnoremap <C-j> :make! <Bar> cwindow 10 <CR><CR><CR>
autocmd filetype python set foldmethod=indent

" ================
" SYNTAX HIGHLIGHT
" ================
syntax on
highlight VertSplit cterm=NONE
" red column that marks maximal line size as per pep8
" setlocal colorcolumn=79
" set colorcolumn=79

" ==========
" APPEARENCE
" ==========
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
" ====
" MISC
" ====

" Make Y behave like the other capital letters D and C (yank til end)
nnoremap Y y$

" Ctrl+s to ender shell from any mode
noremap  <silent> <C-S>  :sh<CR>
vnoremap <silent> <C-S> <C-C>:sh<CR>
inoremap <silent> <C-S> <C-O>:sh<CR>
