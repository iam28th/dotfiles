local vim = vim

-- plugin manager
local Plug = vim.fn['plug#']

vim.call('plug#begin')

Plug 'https://github.com/tpope/vim-fugitive'
vim.cmd('autocmd User FugitiveIndex nnoremap <buffer> dt :Gtabedit <Plug><cfile><Bar>Gdiffsplit<CR>')

Plug 'https://github.com/neovim/nvim-lspconfig'
Plug 'fei6409/log-highlight.nvim'

Plug('bluz71/vim-moonfly-colors', {['as'] = 'moonfly' })

vim.call('plug#end')
------------------

vim.cmd('silent! colorscheme moonfly')
vim.cmd('set termguicolors')

-- options that I did not bother to rewrite it lua yet
vim.cmd('source ~/.config/nvim/config.vim')

-- screw editorconfig
vim.g.editorconfig = false
vim.o.exrc = true

-- ================
--       LSP
-- ================

-- vim.lsp.enable('ruff')
-- vim.lsp.set_log_level("off")

-- Global mappings.
-- See `:help vim.diagnostic.*` for documentation on any of the below functions
-- vim.keymap.set('n', '<space>e', vim.diagnostic.open_float)
-- vim.keymap.set('n', '[d', vim.diagnostic.goto_prev)
-- vim.keymap.set('n', ']d', vim.diagnostic.goto_next)
-- vim.keymap.set('n', '<space>q', vim.diagnostic.setloclist)
-- 
-- -- Use LspAttach autocommand to only map the following keys
-- -- after the language server attaches to the current buffer
-- vim.api.nvim_create_autocmd('LspAttach', {
--   group = vim.api.nvim_create_augroup('UserLspConfig', {}),
--   callback = function(ev)
--     -- Enable completion triggered by <c-x><c-o>
--     vim.bo[ev.buf].omnifunc = 'v:lua.vim.lsp.omnifunc'
-- 
--     -- Use tags file if available
--     -- TODO: make a toggle between lsp and ctags
--     if vim.fn.filereadable('tags') == 1 then
--         vim.bo[ev.buf].tagfunc = nil
--     end
-- 
--     -- Buffer local mappings.
--     -- See `:help vim.lsp.*` for documentation on any of the below functions
--     local opts = { buffer = ev.buf }
-- 
--     local client = vim.lsp.get_client_by_id(ev.data.client_id)
--     if client.supports_method('textDocument/definition') then
--         -- map 'go to definition' only if LSP supports it,
--         -- otherwise don't show Vim's gd
--         vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
--     end
-- 
--     vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
--     vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
--     vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
--     vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts)
--     vim.keymap.set('n', '<space>wa', vim.lsp.buf.add_workspace_folder, opts)
--     vim.keymap.set('n', '<space>wr', vim.lsp.buf.remove_workspace_folder, opts)
--     vim.keymap.set('n', '<space>wl', function()
--       print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
--     end, opts)
--     vim.keymap.set('n', '<space>D', vim.lsp.buf.type_definition, opts)
--     vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, opts)
--     vim.keymap.set({ 'n', 'v' }, '<space>ca', vim.lsp.buf.code_action, opts)
--     vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
--     vim.keymap.set('n', '<space>f', function()
--       vim.lsp.buf.format { async = true }
--     end, opts)
--   end,
-- })

-- enable auto format by default;
-- to disable it for a specific project, add this line to this project's .nvimrc:
-- TODO: add toggle & display current
-- lua vim.api.nvim_del_augroup_by_name("auto_fmt")
-- local group = vim.api.nvim_create_augroup("auto_fmt", { clear = true })
-- vim.api.nvim_create_autocmd("BufWritePre", {
--     group = "auto_fmt",
--     callback = function()
--         vim.lsp.buf.format { async = false }
--     end
-- })

-- Filetype-specific stuff TODO: move to python-specific; add toggle & display current
-- fix-all + format in python files with ruff server:
-- vim.api.nvim_create_autocmd("BufWritePre", {
--   group = "auto_fmt",
--   pattern = "*.py",
--   callback = function()
--     if vim.bo.ft == "python" then
--       local params = {
--         context = { only = { "source.fixAll.ruff" } },
--         apply = true,
--       }
-- 
--       local done = false
--       vim.lsp.buf.code_action(params, function()
--         done = true
--       end)
-- 
--       -- Wait up to 50ms for the fixes to apply before continuing
--       vim.wait(50, function() return done end, 10)
-- 
--       -- Now that ruff has fixed everything, we format before saving
--       vim.lsp.buf.format { async = false }
--     end
--   end,
-- })

-- indentation for C++ project files
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "cpp", "h" },
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
    vim.opt_local.expandtab = true
  end,
})

vim.api.nvim_create_augroup("cmake_settings", {})
vim.api.nvim_create_autocmd("FileType", {
    group = "cmake_settings",
    pattern = "cmake",
    callback = function()
        vim.opt_local.tabstop = 4
        vim.opt_local.shiftwidth = 4
        vim.opt_local.softtabstop = 4
        vim.opt_local.expandtab = true
    end,
})


-- folding
vim.opt.foldlevel = 9
vim.opt.foldtext = "" -- first line of the fold retains syntax highlight
