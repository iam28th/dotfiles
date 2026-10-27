" Indentation settings
set expandtab          " tabs to spaces
set tabstop=2          " tab width
set shiftwidth=2       " indent width
set softtabstop=2      " backspace treats this many spaces as tab

" speficic tools
let g:ale_fixers = {
      \  '*' : ['remove_trailing_lines', 'trim_whitespace'],
      \  'cpp' : ['clang-format']
      \}

let g:ale_linters = {
      \'cpp' : ['cppcheck', 'clangtidy']
      \}
let g:ale_cpp_cppcheck_options = '--enable=style --suppress=functionStatic --suppress=constParameterReference --suppress=constVariablePointer'

" to turn on LSP:
let s:clangd_args = [
\'--background-index',
\'--enable-config',
\'--compile-commands-dir=build/Debug/'
\]
let lspServers = [#{
	\	  name: 'clang',
	\	  filetype: ['c', 'cpp'],
	\	  path: 'clangd',
	\         features: {'diagnostics': v:true},
	\	  args: s:clangd_args
	\ }]

let lspOpts = #{
	\ semanticHighlight: v:false,
	\ bufferCompletionTimeout: 1500
	\}

call LaunchLSP(#{
\   servers: lspServers,
\   opts: lspOpts
\})
