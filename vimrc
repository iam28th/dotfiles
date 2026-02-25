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

" vim-lsp
" =======
Plug 'prabirshrestha/vim-lsp'
" put global config before register servers:
let g:lsp_use_native_client = 0
let g:lsp_semantic_enabled = 1  " use lsp for syntax highlight
let g:lsp_work_done_progress_enabled = 1

let s:lsp_delay_long = 1500 " longer timeout to avoid flicker when switching mods

" highlight settings: use only signs & don't show anything when in insert mode
let g:lsp_diagnostics_enabled = 1
let g:lsp_diagnostics_float_cursor = 1
let g:lsp_diagnostics_float_delay = 10
let g:lsp_diagnostics_float_insert_mode_enabled = 0
let g:lsp_diagnostics_highlights_delay = s:lsp_delay_long
let g:lsp_diagnostics_highlights_enabled = 1
let g:lsp_diagnostics_highlights_insert_mode_enabled = 0
let g:lsp_diagnostics_signs_delay = s:lsp_delay_long
let g:lsp_diagnostics_signs_enabled = 1
let g:lsp_diagnostics_signs_insert_mode_enabled = 0
let g:lsp_diagnostics_virtual_text_enabled = 0  " no inline messages
let g:lsp_diagnostics_virtual_text_insert_mode_enabled = 0
let g:lsp_document_code_action_signs_enabled = 0  " no annoying A> sign
let g:lsp_document_highlight_enabled = 0  " don't highlight symbol under cursor
let g:lsp_inlay_hints_enabled = 0
let g:lsp_signature_help_enabled = 0

if executable('clangd')
    au User lsp_setup call lsp#register_server({
        \ 'name': 'clangd',
        \ 'cmd': {server_info->['clangd', '--enable-config', '--background-index', '--clang-tidy']},
        \ 'allowlist': ['c', 'cpp'],
        \ })
endif

function! s:on_lsp_buffer_enabled() abort
    setlocal omnifunc=lsp#complete
    setlocal signcolumn=auto  " show column only when there is a sign to display
    if exists('+tagfunc') | setlocal tagfunc=lsp#tagfunc | endif
    nmap <buffer> gd <plug>(lsp-definition)
    nmap <buffer> gs <plug>(lsp-document-symbol-search)
    nmap <buffer> gS <plug>(lsp-workspace-symbol-search)
    nmap <buffer> gr <plug>(lsp-references)
    nmap <buffer> gi <plug>(lsp-implementation)
    nmap <buffer> [d <plug>(lsp-previous-diagnostic)
    nmap <buffer> ]d <plug>(lsp-next-diagnostic)
    nmap <buffer> K <plug>(lsp-hover)

    nmap <buffer> <C-f> :LspDocumentDiagnostic<CR>

    let g:lsp_format_sync_timeout = 1000
endfunction

augroup lsp_install
    autocmd!
    " call s:on_lsp_buffer_enabled only for languages that has the server registered.
    autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup END

" Other misc plugins
Plug 'rhysd/vim-healthcheck'
Plug 'fei6409/log-highlight.nvim'

" " - Automatically executes `filetype plugin indent on` and `syntax enable`.
call plug#end()
" You can revert the settings after the call like so:
"   filetype indent off   " Disable file-type-specific indentation
"   syntax off            " Disable syntax highlighting =======

" default packages
runtime! ftplugin/man.vim
packadd! termdebug
if v:version >= 902
    packadd! hlyank " briefly highlight area after yank
    packadd! nohlsearch " automaticaly runs :nohl after short time or entering insert mode
    packadd! comment  " gc to toggle comments
    packadd! helpcurwin " defines HelpCurwin fn; next line creates abbreviation for it 'hc'
    cnoreabbrev <expr> hc getcmdtype() == ":" && getcmdline() == 'hc' ? 'HelpCurwin' : 'hc' 
endif

" GENERAL
" =======

set exrc 
set mouse=  " ditch the mouse
set ttymouse= 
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
nnoremap <C-b> :bwipeout<CR>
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
autocmd filetype c,h,cc,cpp,hpp nnoremap <C-j> :make! <Bar> cwindow 10 <CR><CR><CR>
" autocmd filetype c,h,cc,cpp,hpp nnoremap <F10> :make clean<CR><CR><CR>
autocmd filetype c,h,cc,cpp,hpp nnoremap <F9> :Termdebug <CR><C-w>2j<C-w>H<C-w>p
" autocmd FileType h,cc,cpp,hpp set keywordprg=cppman
" autocmd filetype c,h,cc,cpp,hpp nnoremap <F9> :Termdebug <CR><C-\><C-n><C-w>K<C-w>j<C-w>H<C-w>la

set foldmethod=manual  " manual seems more useful - to hide includes etc
set foldtext=""
set viewoptions=folds
au BufWinLeave * if expand('%') != '' | mkview | endif
au BufWinEnter * if expand('%') != '' | silent loadview | endif

" ==========
" APPEARENCE
" ==========
" cursor shape (for urxvt)
let &t_EI = "\033[2 q" " NORMAL  █
let &t_SI = "\033[5 q" " INSERT  |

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
if v:version >= 902
    set diffopt=inline:word
endif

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

set shell=/bin/bash

set laststatus=2

set number

" Make Y behave like the other capital letters D and C (yank til end)
nnoremap Y y$

" Ctrl+s to ender shell from any mode
noremap  <silent> <C-S>  :sh<CR>
vnoremap <silent> <C-S> <C-C>:sh<CR>
inoremap <silent> <C-S> <C-O>:sh<CR>

nnoremap <C-E> :Explore<CR>
