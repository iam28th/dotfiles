" TODO: switch to builtin plugin manager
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

" ALE - linters (it's lsp is meh tho)
" ===================
Plug 'dense-analysis/ale'
let g:ale_enabled = 1
let g:ale_disable_lsp = 1
let g:ale_completion_enabled = 0  " will use dedicated lsp client for that...
let g:ale_linters_explicit = 1  " only use explicitly set linters 
let g:ale_lint_on_text_changed = 0  " don't show new diagnostics while I type
let g:ale_fix_on_save = 1

" Example for setting up ALE (it's better to put these in per-project .exrc)
" let g:ale_fixers = {
"       \  '*' : ['remove_trailing_lines', 'trim_whitespace'],
"       \  'cpp' : ['clang-format']
"       \}
" 
" let g:ale_linters = {
"       \'cpp' : ['cppcheck', 'clangtidy']
"       \}
" let g:ale_cpp_cppcheck_options = '--enable=style --suppress=functionStatic --suppress=constParameterReference --suppress=constVariablePointer'

nnoremap ]d :ALENextWrap<CR>
nnoremap [d :ALEPreviousWrap<CR>

" LSP
" ===
Plug 'https://github.com/yegappan/lsp'
let lspOpts = #{
	\ aleSupport: v:true,
	\ autoComplete: v:false,
	\ autoHighlightDiags: v:false,
	\ hoverFallback: v:true,
	\ definitionFallback: v:true,
	\ semanticHighlight: v:true,
	\ ignoreMissingServer: v:true,
	\ showInlayHints: v:false,
	\ showSignature: v:false,
	\ bufferCompletionTimeout: 1500
	\}

autocmd User LspSetup call LspOptionsSet(lspOpts)
let lspServers = [#{
	\	  name: 'clang',
	\	  filetype: ['c', 'cpp'],
	\	  path: 'clangd',
	\         features: {'diagnostics': v:false},
	\	  args: ['--background-index']
	\ }]


autocmd User LspSetup call LspAddServer(lspServers)
" TODO group or something
autocmd filetype c,h,cc,cpp,hpp nnoremap K <cmd>LspHover<cr>
autocmd filetype c,h,cc,cpp,hpp nnoremap <c-]> <cmd>LspGotoDefinition<cr>
autocmd filetype c,h,cc,cpp,hpp nnoremap gd    <cmd>LspGotoDeclaration<cr>
autocmd filetype c,h,cc,cpp,hpp nnoremap g]    <cmd>LspPeekDefinition<cr>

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

packadd! termdebug " maps configure window location
autocmd filetype c,h,cc,cpp,hpp nnoremap <F9> :Termdebug <CR><C-w>2j<C-w>H<C-w>p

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
set autoindent   " copy indent from previous line
set smartindent  " and be smart about it...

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
autocmd filetype c,h,cc,cpp,hpp nnoremap <C-j> :update <Bar> make! <Bar> cwindow 10 <CR><CR><CR>
autocmd filetype c,h,cc,cpp,hpp nnoremap <F9> :Termdebug <CR><C-w>2j<C-w>H<C-w>p
" autocmd FileType h,cc,cpp,hpp set keywordprg=cppman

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
