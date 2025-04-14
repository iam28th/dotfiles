local vim = vim

-- plugin manager
local Plug = vim.fn['plug#']

vim.call('plug#begin')

Plug 'https://github.com/tpope/vim-fugitive'
Plug 'https://github.com/neovim/nvim-lspconfig'
Plug('bluz71/vim-moonfly-colors', {['as'] = 'moonfly' })

Plug('nvim-treesitter/nvim-treesitter', {['do'] = ':TSUpdate'})

vim.call('plug#end')
------------------

vim.cmd('colorscheme moonfly')
vim.cmd('set termguicolors')

-- options that I did not bother to rewrite it lua yet
vim.cmd('source ~/.config/nvim/config.vim')

vim.o.number = true
vim.o.autowrite = true
vim.o.exrc = true

vim.o.expandtab = true
vim.o.autoindent = true

vim.o.hidden = true
vim.o.splitbelow = true
vim.cmd('autocmd! CompleteDone * if pumvisible() == 0 | pclose | endif')

-- options for :(tab)find
vim.opt.wildignore:append("*/usr/*,*/lib/*,*/include/*") -- ignore system files
vim.opt.wildignore:append("*/build/*") -- ignore usual names for CMake's binary dir

-- ================
--       LSP
-- ================

require'lspconfig'.clangd.setup{}
require'lspconfig'.ruff.setup{}
vim.lsp.set_log_level("off")

-- Global mappings.
-- See `:help vim.diagnostic.*` for documentation on any of the below functions
vim.keymap.set('n', '<space>e', vim.diagnostic.open_float)
vim.keymap.set('n', '[d', vim.diagnostic.goto_prev)
vim.keymap.set('n', ']d', vim.diagnostic.goto_next)
vim.keymap.set('n', '<space>q', vim.diagnostic.setloclist)

-- Use LspAttach autocommand to only map the following keys
-- after the language server attaches to the current buffer
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('UserLspConfig', {}),
  callback = function(ev)
    -- Enable completion triggered by <c-x><c-o>
    vim.bo[ev.buf].omnifunc = 'v:lua.vim.lsp.omnifunc'

    -- Buffer local mappings.
    -- See `:help vim.lsp.*` for documentation on any of the below functions
    local opts = { buffer = ev.buf }

    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client.supports_method('textDocument/definition') then
        -- map 'go to definition' only if LSP supports it,
        -- otherwise don't show Vim's gd
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
    end

    vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
    vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
    vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts)
    vim.keymap.set('n', '<space>wa', vim.lsp.buf.add_workspace_folder, opts)
    vim.keymap.set('n', '<space>wr', vim.lsp.buf.remove_workspace_folder, opts)
    vim.keymap.set('n', '<space>wl', function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, opts)
    vim.keymap.set('n', '<space>D', vim.lsp.buf.type_definition, opts)
    vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, opts)
    vim.keymap.set({ 'n', 'v' }, '<space>ca', vim.lsp.buf.code_action, opts)
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
    vim.keymap.set('n', '<space>f', function()
      vim.lsp.buf.format { async = true }
    end, opts)
  end,
})

-- enable auto format by default;
-- to disable it for a specific project, add this line to this project's .nvimrc:
-- lua vim.api.nvim_del_augroup_by_name("auto_fmt")
local group = vim.api.nvim_create_augroup("auto_fmt", { clear = true })
vim.api.nvim_create_autocmd("BufWritePre", {
    group = "auto_fmt",
    callback = function()
        vim.lsp.buf.format { async = false }
    end
})


-- Filetype-specific stuff
-- fix-all + format in python files with ruff server:
vim.api.nvim_create_autocmd("BufWritePre", {
  group = "auto_fmt",
  pattern = "*.py",
  callback = function()
    if vim.bo.ft == "python" then
      local params = {
        context = { only = { "source.fixAll.ruff" } },
        apply = true,
      }

      local done = false
      vim.lsp.buf.code_action(params, function()
        done = true
      end)

      -- Wait up to 50ms for the fixes to apply before continuing
      vim.wait(50, function() return done end, 10)

      -- Now that ruff has fixed everything, we format before saving
      vim.lsp.buf.format { async = false }
    end
  end,
})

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


-- ================
--    TreeSitter
-- ================

require'nvim-treesitter.configs'.setup {
  -- A list of parser names, or "all" (the five listed parsers should always be installed)
  ensure_installed = { "c", "cpp"},

  -- Install parsers synchronously (only applied to `ensure_installed`)
  -- sync_install = false,

  -- Automatically install missing parsers when entering buffer
  -- Recommendation: set to false if you don't have `tree-sitter` CLI installed locally
  -- auto_install = true,

  -- List of parsers to ignore installing (or "all")
  -- ignore_install = { "javascript" },

  ---- If you need to change the installation directory of the parsers (see -> Advanced Setup)
  -- parser_install_dir = "/some/path/to/store/parsers", -- Remember to run vim.opt.runtimepath:append("/some/path/to/store/parsers")!

  highlight = {
    enable = false,

    -- NOTE: these are the names of the parsers and not the filetype. (for example if you want to
    -- disable highlighting for the `tex` filetype, you need to include `latex` in this list as this is
    -- the name of the parser)
    -- list of language that will be disabled
    --
    -- disable = { "c", "rust" },
    -- Or use a function for more flexibility, e.g. to disable slow treesitter highlight for large files
    --
    -- disable = function(lang, buf)
    --     local max_filesize = 100 * 1024 -- 100 KB
    --     local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
    --     if ok and stats and stats.size > max_filesize then
    --         return true
    --     end
    -- end,

    -- Setting this to true will run `:h syntax` and tree-sitter at the same time.
    -- Set this to `true` if you depend on 'syntax' being enabled (like for indentation).
    -- Using this option may slow down your editor, and you may see some duplicate highlights.
    -- Instead of true it can also be a list of languages
    --
    -- additional_vim_regex_highlighting = false,
  },
}

vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "nvim_treesitter#foldexpr()"
vim.opt.foldlevel = 9
vim.opt.foldtext = "" -- first line of the fold retains syntax highlight
