" TODO: switch to builtin plugin manager
" autoinstall vim-plug
let data_dir = has('nvim') ? stdpath('data') . '/site' : '~/.vim'
if empty(glob(data_dir . '/autoload/plug.vim'))
  silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

" Colorscheme
" ===========
" NOTE: colorscheme selection must be before any separate highlight settings
set termguicolors
try
    colorscheme slate
    colorscheme retrobox
catch /.*/
    colorscheme slate
endtry

" =======
" Plugins
" =======
call plug#begin()

" Fugitive
" ========
Plug 'https://github.com/tpope/vim-fugitive'
command! G tab Git | tabmove 0  " status window opens in a new and leftmost tab
" dt in status window opens vdiffsplit on a file in a new tab
autocmd User FugitiveIndex nnoremap <buffer> dt :Gtabedit <Plug><cfile><Bar>Gvdiffsplit<CR>

" Vim-gitgutter
" ===========
let g:gitgutter_enabled = 0  " disable by default, toggle to display signs
Plug 'https://github.com/airblade/vim-gitgutter.git'

" Obsession
" =========
Plug 'https://github.com/tpope/vim-obsession'

" ALE - linters (it's lsp is meh tho)
" ===================
let g:ale_enabled = 1
let g:ale_disable_lsp = 1
let g:ale_completion_enabled = 0  " will use dedicated lsp client for that...
let g:ale_linters_explicit = 1  " only use explicitly set linters
let g:ale_lint_on_text_changed = 0  " don't show new diagnostics while I type
let g:ale_fix_on_save = 1

" show warnings
let g:ale_echo_cursor = 0
let g:ale_virtualtext_cursor = 'disabled'
let g:ale_cursor_detail = 1
let g:ale_detail_to_floating_preview = 1
let g:ale_floating_window_border = ['│', '─', '╭', '╮', '╯', '╰', '│', '─']

let g:ale_running = 0 " default valut for variable which is used to track linters in statusline

" TODO
" let g:ale_loclist_format = '%l:%c %t - %m'
let g:ale_echo_msg_format = '(%linter%) %s'
" let g:ale_loclist_msg_format = '(%linter%) %s'

Plug 'dense-analysis/ale'
nnoremap <silent> ]d :ALENextWrap<CR>
nnoremap <silent> [d :ALEPreviousWrap<CR>

" NOTE: this might backfire in some config files
" see also vim/exrc_cpp.vim
let g:ale_fixers = {
	\'*' : ['remove_trailing_lines', 'trim_whitespace'],
	\'json': ['jq']
	\}

" LSP
" ===
Plug 'https://github.com/yegappan/lsp'
let lspOpts = #{
	\ aleSupport: v:true,
	\ autoComplete: v:false,
	\ autoHighlightDiags: v:false,
	\ bufferCompletionTimeout: 1500,
	\ definitionFallback: v:true,
	\ hoverFallback: v:true,
	\ ignoreMissingServer: v:true,
	\ omniComplete: v:true,
	\ semanticHighlight: v:true,
	\ showInlayHints: v:false,
	\ showSignature: v:false
	\}
autocmd User LspSetup call LspOptionsSet(lspOpts) " to overwrie, call this line with other options lspOpts in .exrc

let lspServers = [#{
	\	  name: 'clang',
	\	  filetype: ['c', 'cpp'],
	\	  path: 'clangd',
	\         features: {'diagnostics': v:true},
	\	  args: ['--background-index']
	\ }]
" LSP turned on by default; to disable, add 'autocmd VimEnter * LspServer stop' to .exrc
autocmd User LspSetup call LspAddServer(lspServers)

" these do not override default mappings so they are global
nnoremap gra :LspCodeAction<cr>
nnoremap grn :LspRename<cr>
nnoremap grr :LspShowReferences<cr>
nnoremap grt :LspGotoTypeDef<cr>
nnoremap gro :LspOutline toggle<cr>
nnoremap gO :LspDocumentSymbol<cr>
" but these are only for C and/or C++ files
" (as I don't use LSP for other languages yet); and default functionality is useful
" NOTE: leave C-] for tags
autocmd filetype cpp nnoremap K <cmd>LspHover<cr>
autocmd filetype cpp,c nnoremap gd :LspGotoDeclaration<cr>
autocmd filetype cpp,c nnoremap gD :LspGotoDefinition<cr>

" Other misc plugins
Plug 'https://github.com/rhysd/vim-healthcheck'
Plug 'https://github.com/fei6409/log-highlight.nvim'

" " - Automatically executes `filetype plugin indent on` and `syntax enable`.
call plug#end()
" You can revert the settings after the call like so:
"   filetype indent off   " Disable file-type-specific indentation
"   syntax off            " Disable syntax highlighting =======

" default packages
runtime! ftplugin/man.vim

packadd! termdebug " maps configure window location
" open termdebug in the right half of the screen (assuming splitbelow & splitright are set)
autocmd filetype c,cpp nnoremap <F9> :Termdebug <CR><C-w><C-r><C-w>j<C-w>H<C-w>p

if v:version >= 902
    packadd! hlyank " briefly highlight area after yank
    packadd! nohlsearch " automaticaly runs :nohl after short time or entering insert mode
    packadd! comment  " gc to toggle comments
    packadd! helpcurwin " defines HelpCurwin fn; next line creates abbreviation for it 'hc'
    cnoreabbrev <expr> hc getcmdtype() == ":" && getcmdline() == 'hc' ? 'HelpCurwin' : 'hc'
endif

" GENERAL
" =======
filetype plugin indent on  " automatic filetype detection and applying relevant indentation settings
syntax on
set nocompatible
set exrc
set mouse=  " ditch the mouse
set ttymouse=
set hidden
set autoindent   " copy indent from previous line
set smartindent  " and be smart about it...

" возможность переключать раскладку на русскую в режиме вставки по <Ctrl 6> или <Ctrl ^>, как посмотреть
set keymap=russian-jcukenwin
set iminsert=0   " эта строка делает по-умолчанию английскую раскладку

let $RTP=split(&runtimepath, ',')[0]
let $RC="$HOME/.vim/vimrc"

set path=.,**

" F5 in Insert Mode toggles autoindent (and some other options), preserving indentation when
" pasting from system clipboard via Ctrl Shift V
" (this is actually specific for Vim - Neovim handles pasting automatically)
set pastetoggle=<f5>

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

" BUFFERS/TABS/WINDOWS
" ====================
set splitright  " where to create vertical splits?
set splitbelow  " where to create horizontal splits? (in particular, for preview windows)
" Ctrl-q to close current tab (w3m-like)
nnoremap <C-q> :tabclose<CR>
" to close window with and its buffer at the same time
nnoremap <C-b> :bwipeout<CR>
" to close buffer but keep the window open
nnoremap <C-c> :Bwipeout<CR>
" I switch between vertical splits rather often...
nnoremap <C-h> <C-w>h
nnoremap <C-l> <C-w>l
" tags
nnoremap <silent> [t :tprevious<CR>
nnoremap <silent> ]t :tnext<CR>
" quickfix
nnoremap <silent> [q :cprevious<CR>
nnoremap <silent> ]q :cnext<CR>
" buffers
nnoremap <silent> [b :bprevious<CR>
nnoremap <silent> ]b :bnext<CR>
" location list
nnoremap <silent> [l :lprevious<CR>
nnoremap <silent> ]l :lnext<CR>

" toggle wrap (useful in vimdiff)
nnoremap zw :<C-u>windo set wrap!<CR>
" and syntax (can be also useful in vimdiff... and on ancient vim versions with sluggish syntax highlight
nnoremap zs :<C-u>if exists("g:syntax_on") <Bar> syntax off <Bar> else <Bar> syntax enable <Bar> endif<CR>

" in colon-commands expands %% into path for the current window's directory,
" allowing for stuff like ':lcd %%'
cnoremap <expr> %% getcmdtype() == ':' ? expand ('%:h').'/' : '%%'

" TODO: move language-specific settings to sep. files ?
" C/C++ SPEFIFIC
" ==============
autocmd filetype c,cpp nnoremap <C-j> :update <Bar> make! <Bar> cwindow 10 <CR><CR><CR>

" VIMDIFF
" =======
if v:version >= 902
    set diffopt=inline:word
endif

" NETRW
" =====
let g:netrw_list_hide= '.*\.swp$,' . ' .*\.swo$'  " files to ignore when displaying dir contents

" FOLDING
" =======
set nofoldenable " Open all folds by default (somehow this doesn't breaks sessions)
set foldlevel=99                  " Don't open/close all folds at same indent
set foldlevelstart=99             " Reset fold level when opening new files
set foldmethod=indent             " Keep it simple stupid, just fold on indent
set foldignore=''                 " Don't ignore # when folding on indent
set foldtext=getline(v:foldstart) " Minimalist fold text, no line count etc.
set viewoptions=folds

" STATUSLINE
" ==========
set statusline=%<%f\ %h%m%r%=%-14.(%l,%c%V%)\ %P\ %{ObsessionStatus()}\ %{g:ale_running\ ?\ '[linting]'\ :\ ''}
augroup ALEProgress
	autocmd!
	autocmd User ALELintPre  let g:ale_running = 1 | redrawstatus
	autocmd User ALELintPost let g:ale_running = 0 | redrawstatus
augroup END

" APPEARANCE
" ==========
set cursorline  " highlights current cursor position
let &t_EI = "\033[2 q" " NORMAL  █
let &t_SI = "\033[5 q" " INSERT  |

highlight Comment cterm=italic

let s:bg_highlight_yellow = '#514811'
let s:bg_highlight_green = '#273923'
let s:bg_highlight_red = '#640A00'
let s:bg_highlight_blue = '#0f4f4f'
let s:fg_white = '#FFFFFF'

" Termdebug
execute 'highlight debugPC guibg=' . s:bg_highlight_yellow . ' ctermfg=none cterm=bold'
execute 'highlight debugBreakpoint guibg=' . s:bg_highlight_yellow . ' cterm=bold'
" vimdiff
execute 'highlight DiffAdd    cterm=bold ctermfg=none guibg=' . s:bg_highlight_green
execute 'highlight DiffDelete cterm=bold ctermfg=none guibg=' . s:bg_highlight_green
execute 'highlight DiffChange cterm=bold ctermfg=none guibg=' . s:bg_highlight_green
execute 'highlight DiffText   cterm=bold ctermfg=none guibg=' . s:bg_highlight_blue
" ALE
execute 'highlight ALEVirtualTextError        cterm=italic guifg=' . s:fg_white . ' guibg=' . s:bg_highlight_yellow
execute 'highlight ALEVirtualTextWarning      cterm=italic guifg=' . s:fg_white . ' guibg=' . s:bg_highlight_yellow
execute 'highlight ALEVirtualTextStyleWarning cterm=italic guifg=' . s:fg_white . ' guibg=' . s:bg_highlight_yellow
execute 'highlight ALESignColumnWithErrors guibg=' . s:bg_highlight_blue
execute 'highlight ALEErrorSign guibg=' . s:bg_highlight_blue
execute 'highlight ALEWarningSign guibg=' . s:bg_highlight_blue

" ====
" MISC
" ====
autocmd VimEnter * :clearjumps " clear jump history at the start

set ttimeout
set ttimeoutlen=50  " timeout for escape codes

set completeopt+=longest  " C-n etc fills longest shared prefix
set wildmenu  " Similarly, complete longest shared prefix when searching for files
set wildmode=longest:full,full
set wildoptions=pum " popup menu for completion etc. instead of using statusline

set shell=/bin/bash

set laststatus=2  " always visible (it shows whether the file is modified)

set number

set formatoptions+=j  " J doesn't keep comment symbols when joining lines (this is default in Neovim)

" Make Y behave like the other capital letters D and C (yank til end)
nnoremap Y y$

" Ctrl+s to ender shell from any mode
noremap  <silent> <C-S>  :sh<CR>
vnoremap <silent> <C-S> <C-C>:sh<CR>
inoremap <silent> <C-S> <C-O>:sh<CR>

" TODO: move cursor to current file
nnoremap <C-E> :Explore<CR>

" Navigation with curly braces doesn't populate jumplist
nnoremap } :keepjumps normal! }<cr>
nnoremap { :keepjumps normal! {<cr>
xnoremap } :<C-u>keepjumps normal! gv}<cr>
xnoremap { :<C-u>keepjumps normal! gv{<cr>

" shortcut for vert sfind
command! -nargs=1 -complete=file_in_path Vsfind vert sfind <args>
