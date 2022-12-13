" automatic reloading of .vimrc
autocmd! bufwritepost .vimrc source %

" save undo-trees in files
set undofile
set undodir=$HOME/.config/nvim/undo

" number of undo saved
set undolevels=10000
set undoreload=10000

" line number
set number

" ===============
" TABS AND SPACES
" ===============

set autoindent
set expandtab
set tabstop=4
set softtabstop=4
set shiftwidth=4

" F5 in Insert Mode toggles autoindent (and some other options), preserving indentation when
" pasting from system clipboard via Ctrl Shift V
set pastetoggle=<f5>

" Remove trailing spaces in the end of file upon w command
autocmd BufWritePre * %s/\s\+$//e

highlight ColorColumn ctermbg=1 guibg=lightgrey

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

