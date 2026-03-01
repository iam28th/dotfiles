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
