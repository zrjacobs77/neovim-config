-- Note: This config requires Neovim 0.13

-- Auto complete
vim.o.completeopt = { "fuzzy", "menuone", "noselect", "popup" }

-- Color Scheme
local colors = {
  sapphire = "#74C7EC",
  maroon = "#EBA0AC",
  red = "#F38BA8",
  green = "#A6E3A1",
  mauve = "#CBA6F7",
  blue = "#1E1E2A",
  yellow = "#F9E2AF",
  white = "#CDD6F4",
  sky = "#89B4FA",
  pink = "#F5C2E7",
  lavender = "#B4BEFE",
  rosewater = "#F5E0DC",
  teal = "#94E2D5",
  peach = "#FAB387",
  overlay = "#9399B2",
}

local bg = vim.g.neovide and colors.blue or "none"
vim.api.nvim_set_hl(0, "Normal", { fg = colors.white, bg = bg })
vim.g.neovide_opacity = 0.85

-- Text ---
-- Variables
vim.api.nvim_set_hl(0, "@lsp.type.variable", { fg = colors.white, bg = bg })
vim.api.nvim_set_hl(0, "@variable", { fg = colors.white, bg = bg })
vim.api.nvim_set_hl(0, "@parameter", { fg = colors.maroon, bg = bg })
vim.api.nvim_set_hl(0, "@lsp.type.parameter", { fg = colors.maroon, bg = bg })
vim.api.nvim_set_hl(0, "Identifier", { fg = colors.overlay, bg = bg })
vim.api.nvim_set_hl(0, "@variable.member.lua", { fg = colors.overlay, bg = bg })
vim.api.nvim_set_hl(0, "Constant", { fg = colors.peach, bg = bg })
vim.api.nvim_set_hl(0, "@lsp.type.const.rust", { fg = colors.peach, bg = bg })

-- Keywords
vim.api.nvim_set_hl(0, "Statement", { fg = colors.mauve, bg = bg })
vim.api.nvim_set_hl(0, "Conditional", { fg = colors.mauve, bg = bg })
vim.api.nvim_set_hl(0, "Statement", { fg = colors.mauve, bg = bg })
vim.api.nvim_set_hl(0, "PreProc", { fg = colors.mauve, bg = bg })
vim.api.nvim_set_hl(0, "@lsp.type.keyword", { fg = colors.mauve, bg = bg })
vim.api.nvim_set_hl(0, "@lsp.type.keyword.rust", { fg = colors.mauve, bg = bg })
vim.api.nvim_set_hl(0, "csType", { fg = colors.mauve, bg = bg })
vim.api.nvim_set_hl(0, "rustAttribute", { fg = colors.mauve, bg = bg })
vim.api.nvim_set_hl(0, "rustLifetime", { fg = colors.mauve, bg = bg })

-- Functions
vim.api.nvim_set_hl(0, "@function", { fg = colors.sky, bg = bg })
vim.api.nvim_set_hl(0, "Function", { fg = colors.sky, bg = bg })
vim.api.nvim_set_hl(0, "@lsp.type.macro", { fg = colors.sky, bg = bg })
vim.api.nvim_set_hl(0, "rustMacro", { fg = colors.sky, bg = bg })

-- Types
vim.api.nvim_set_hl(0, "@type", { fg = colors.yellow, bg = bg })
vim.api.nvim_set_hl(0, "Type", { fg = colors.yellow, bg = bg })
vim.api.nvim_set_hl(0, "@lsp.type.derive.rust", { fg = colors.yellow, bg = bg })

-- Other
vim.api.nvim_set_hl(0, "@constructor", { fg = colors.rosewater, bg = bg })
vim.api.nvim_set_hl(0, "String", { fg = colors.green, bg = bg })

-- LSP Setup
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(event)
    vim.bo[event.buf].autocomplete = false
    vim.lsp.completion.enable(true, event.data.client_id, event.buf, { autotrigger = true })
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = event.buf, desc = 'LSP: go to definition' })
  end
})

-- LSP Configs
vim.lsp.config['luals'] = {
  cmd = { 'lua-language-server' },
  filetypes = { 'lua' },
  root_markers = { { '.luarc.json' }, '.git' },
  settings = {
    Lua = {
      codeLens = { enable = true },
      hint      = { enable = true, semicolon = 'Disable' },
      runtime   = { version = 'LuaJIT' },
      workspace = {
        library         = vim.api.nvim_get_runtime_file('', true),
        checkThirdParty = false,
      },
    },
    runtime = {
      version = 'LuaJIT',
    }
  },
}

vim.lsp.config['rust-analyzer'] = {
  cmd = { 'rust-analyzer' },
  filetypes = { 'rust' },
  root_markers = { { 'Cargo.toml', 'Cargo.lock' }, '.git' },
}

vim.lsp.config['roslyn'] = {
  cmd = { 'roslyn-language-server', '--stdio' },
  filetypes = { 'cs' },
  root_markers = { { '*.sln' } },
  settings = {
    ['csharp|background_analysis'] = {
      dotnet_analyzer_diagnostics_scope  = 'openFiles',
      dotnet_compiler_diagnostics_scope  = 'openFiles',
    },
    ['projects'] = {
      dotnet_enable_automatic_restore = false,
    },
    ['csharp|inlay_hints'] = {
      csharp_enable_inlay_hints_for_implicit_object_creation          = true,
      csharp_enable_inlay_hints_for_implicit_variable_types           = true,
      csharp_enable_inlay_hints_for_lambda_parameter_types            = true,
      csharp_enable_inlay_hints_for_types                             = true,
      dotnet_enable_inlay_hints_for_literal_parameters                = true,
      dotnet_enable_inlay_hints_for_object_creation_parameters        = true,
      dotnet_enable_inlay_hints_for_other_parameters                  = true,
      dotnet_enable_inlay_hints_for_parameters                        = false,
      dotnet_suppress_inlay_hints_for_parameters_that_differ_only_by_suffix    = true,
      dotnet_suppress_inlay_hints_for_parameters_that_match_argument_name      = true,
      dotnet_suppress_inlay_hints_for_parameters_that_match_method_intent      = true,
    },
    ['csharp|code_lens'] = {
      dotnet_enable_references_code_lens = true,
    },
    ['csharp|completion'] = {
      dotnet_show_completion_items_from_unimported_namespaces = true,
      dotnet_show_name_completion_suggestions                 = true,
    },
    ['csharp|symbol_search'] = {
      dotnet_search_reference_assemblies = true,
    },
    ['csharp|formatting'] = {
      dotnet_organize_imports_on_format = true,
    },
  },
}

vim.lsp.config('nushell', {
    cmd = { 'nu', '--lsp' },
    filetypes = { 'nu' },
    root_markers = { '.git' },
})
vim.lsp.enable({ 'nushell', 'roslyn', 'rust-analyzer', 'luals' })

-- Settings
vim.opt.winborder      = 'rounded'
vim.opt.number         = true
vim.opt.relativenumber = true
vim.opt.cursorcolumn   = false
vim.opt.wrap           = false
vim.opt.showmode    = false
vim.opt.swapfile    = false
vim.opt.tabstop     = 4
vim.opt.shiftwidth  = 4
vim.opt.expandtab   = true
vim.opt.foldmethod = 'expr'
vim.opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.opt.foldenable = false
vim.opt.foldlevel = 100
vim.opt.fillchars = { eob = " " }
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'directory',
  callback = function(event)
    vim.bo[event.buf].bufhidden = 'delete'
    vim.bo[event.buf].buflisted = false
  end,
})

-- Terminal dock
local termBuf = -1
local termWin = -1
vim.api.nvim_create_user_command('Term', function()
  if not vim.api.nvim_buf_is_valid(termBuf) then
      termBuf = vim.api.nvim_create_buf(false, false)
      vim.api.nvim_buf_call(termBuf, function()
        vim.fn.jobstart({ 'nu' }, { term = true })
      end)
  end
  if not vim.api.nvim_win_is_valid(termWin) then
      termWin = vim.api.nvim_open_win(termBuf, true, { split = "below", height = 15,  })
      vim.api.nvim_set_option_value('number', false, { win = termWin, scope = 'local' })
      vim.api.nvim_set_option_value('relativenumber', false, { win = termWin, scope = 'local' })
      vim.api.nvim_set_option_value('winfixbuf', true, { win = termWin, scope = 'local' })
      vim.cmd.startinsert()
  else
    vim.api.nvim_win_close(termWin, false)
    termWin = -1
  end
end, {})

-- Keybinds
local map = vim.keymap.set
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'directory',
  callback = function(args)
      map('n', '', '<cmd>bdelete<CR>', { buffer = args.buf, desc = 'Close Directory' })
      map('n', 'c', function()
          local input = vim.fn.input('Create file: ')
          vim.fn.jobstart({ 'touch', input })
      end, { buffer = args.buf, desc = 'Create File' })
      map('n', 'f', function()
          local input = vim.fn.input('Create folder: ')
          vim.fn.jobstart({ 'mkdir', input })
      end, { buffer = args.buf, desc = 'Create File/Directory' })
      map('n', 'd', function()
          local input = vim.api.nvim_get_current_line()
          vim.fn.jobstart({ 'rm', '-rf', input })
      end, { buffer = args.buf, desc = 'Create File/Directory' })
  end,
})

map({ 'n', 't' }, '<C-/>', '<CMD>Term<CR>', { desc = 'Toggle Terminal' })
map('n', '<leader>Q', function() vim.diagnostic.setqflist() end, { desc = 'Set Diagnistics to QFL'})
map('n', '<leader>fp', function() vim.notify(vim.fn.expand("%:p")) end, { desc = 'Print Buffer Path' })
map('n', '<leader>/', '<cmd>noh<cr>', { desc = 'Stop Search' })
map('n', '<C-s>', '<cmd>w<CR>', { noremap = true, silent = true })
map('n', '<C-S-s>', '<cmd>wa<CR>', { noremap = true, silent = true })
map('n', '-', '<Plug>(nvim-dir-up)')
map('n', '-', '<Plug>(nvim-dir-up)')
