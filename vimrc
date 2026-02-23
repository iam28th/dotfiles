" TODO: switch to buildin plugin manager
" autoinstall vim-plug
let data_dir = has('nvim') ? stdpath('data') . '/site' : '~/.vim'
if empty(glob(data_dir . '/autoload/plug.vim'))
  silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin()

" Fugitive
" ========
Plug 'https://github.com/tpope/vim-fugitive'
" status window opens in a new and leftmost tab
command! G tab Git | tabmove 0
" dt in status window opens diffsplit on a file
autocmd User FugitiveIndex nnoremap <buffer> dt :Gtabedit <Plug><cfile><Bar>Gvdiffsplit<CR>

" " - Automatically executes `filetype plugin indent on` and `syntax enable`.
call plug#end()
" You can revert the settings after the call like so:
"   filetype indent off   " Disable file-type-specific indentation
"   syntax off            " Disable syntax highlighting =======

runtime! ftplugin/man.vim
packadd! termdebug

" GENERAL
" =======

" because of the order configuration files are loaded at startup,
" this must be in the actual vimrc (and not in the shared config)
set exrc 
set mouse= " ditch the mouse
syntax on
set hidden
set smartindent

" возможность переключать раскладку на русскую в режиме вставки по <Ctrl 6> или <Ctrl ^>, как посмотреть
set keymap=russian-jcukenwin
set iminsert=0   " эта строка делает по-умолчанию английскую раскладку

" automatic filetype detection and applying relevant indentation settings
filetype plugin indent on

let $RTP=split(&runtimepath, ',')[0]
let $RC="$HOME/.vim/vimrc"

set path=.,**

" F5 in Insert Mode toggles autoindent (and some other options), preserving indentation when
" pasting from system clipboard via Ctrl Shift V
" (this is actually specific for Vim - Neovim handles pasting automatically)
set pastetoggle=<f5>

" Remove trailing spaces in the end of file upon w command
" autocmd BufWritePre * if &ft != "cmusrc" | %s/\s\+$//e

" ================
" SEARCH & REPLACE
" ================
if &t_Co > 2 || has("gui_running")
  " Switch on highlighting the last used search pattern.
  set hlsearch
endif
" Ctrl-l now turns off highlighting until the next search is performed
" (atop of its usual behaviour, which is redrawing the screen)
" nnoremap <silent> <C-l> :<C-u>nohlsearch<CR><C-l>

set incsearch " Preview the first match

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

" ====================
" BUFFERS/TABS/WINDOWS
" ====================
" to close window with and its buffer at the same time
nnoremap <C-w>b :bdelete<CR>
" toggle wrap (useful in vimdiff)
nnoremap zw :<C-u>windo set wrap!<CR> 
" Ctrl-q to close current tab (w3m-like)
nnoremap <C-q> :tabclose<CR> 
" I switch between vertical splits rather often...
nnoremap <C-h> <C-w>h
nnoremap <C-l> <C-w>l
" tags list
nnoremap <silent> [t :tprevious<CR>
nnoremap <silent> ]t :tnext<CR>

" buffers
nnoremap <silent> [b :bprevious<CR>
nnoremap <silent> ]b :bnext<CR>

" in colon-commands expands %% into path for the current window's directory
cnoremap <expr> %% getcmdtype() == ':' ? expand ('%:h').'/' : '%%'

" =======
" PLUGINS
" =======
set nocompatible
filetype plugin on

" TODO: move language-specific settings to sep. files ?
" ==============
" C/C++ SPEFIFIC
" ==============
" autocmd filetype c,h,cc,cpp,hpp nnoremap <C-j> :make! <Bar> cwindow 10 <CR><CR><CR>
" autocmd filetype c,h,cc,cpp,hpp nnoremap <F10> :make clean<CR><CR><CR>
" autocmd filetype c,h,cc,cpp,hpp nnoremap <F9> :Termdebug <CR><C-w>2j<C-w>H<C-w>p
" autocmd FileType h,cc,cpp,hpp set keywordprg=cppman
autocmd filetype c,h,cc,cpp,hpp nnoremap <F9> :Termdebug <CR><C-\><C-n><C-w>K<C-w>j<C-w>H<C-w>la

set foldmethod=manual  " manual seems more useful - to hide includes etc
set foldtext=""
set viewoptions=folds
au BufWinLeave * if expand('%') != '' | mkview | endif
au BufWinEnter * if expand('%') != '' | silent loadview | endif

" ==========
" APPEARENCE
" ==========
highlight VertSplit cterm=NONE
set cursorline
try
    colorscheme slate
    colorscheme retrobox
catch /.*/
    colorscheme slate
endtry

highlight debugPC ctermbg=236 ctermfg=none
"highlight QuickFixLine ctermbg=9

" =======
" VIMDIFF
" =======
set diffopt=inline:word

" makes vimdiff less colourful and more readable, as in this answer:
" https://stackoverflow.com/questions/2019281/load-different-colorscheme-when-using-vimdiff
" highlight DiffAdd    cterm=bold ctermfg=none ctermbg=234
" highlight DiffDelete cterm=bold ctermfg=none ctermbg=234
" highlight DiffChange cterm=bold ctermfg=none ctermbg=234
" highlight DiffText   cterm=bold ctermfg=none ctermbg=237
" highlight Comment cterm=italic
" ====
" MISC
" ====
autocmd VimEnter * :clearjumps " clear jump history at the start

" C-n etc fills longest shared prefix
set completeopt+=longest
" Similarly, complete longest shared prefix when searching for files
set wildmenu
set wildmode=longest:full,full
set wildoptions=pum " popup menu for completion etc. instead of using statusline

set number

" Make Y behave like the other capital letters D and C (yank til end)
nnoremap Y y$

" Ctrl+s to ender shell from any mode
noremap  <silent> <C-S>  :sh<CR>
vnoremap <silent> <C-S> <C-C>:sh<CR>
inoremap <silent> <C-S> <C-O>:sh<CR>

nnoremap <C-E> :Explore<CR>
