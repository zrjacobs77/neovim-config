-- Note: This config requires Neovim 0.13
-- Note2: It is important to keep plugins and plugin specific things out of init.lua. That way the
-- base config can be sent to other machines without internet access.

-- Auto complete - TODO: auto complete still has annoying stuff in it.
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
  crust = "#11111b",
  base = "#1e1e2e",
  mantle = "#181825",
  surface = "#313244",
}

local bg = vim.g.neovide and colors.blue or "none"
vim.api.nvim_set_hl(0, "Normal", { fg = colors.white, bg = bg })
vim.g.neovide_opacity = 0.7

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
vim.api.nvim_set_hl(0, "@lsp.type.extensionMethod", { fg = colors.sky, bg = bg })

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
    vim.bo[event.buf].autocomplete = false -- disable regular auto-complete, rely on lsp completions
    vim.lsp.completion.enable(true, event.data.client_id, event.buf, { autotrigger = true }) -- enables lsp completions.
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = event.buf, desc = 'LSP: go to definition' }) -- use lsp gd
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
  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, function(name) return name:match('%.slnx?$') ~= nil end)
      or vim.fs.root(bufnr, function(name) return name:match('%.csproj$') ~= nil end)
    if root then on_dir(root) end
  end,
  on_init = function(client) Roslyn_target(client) end,
  handlers = {
    ['workspace/projectInitializationComplete'] = function ()
      -- some times roslyn doesn't refresh properly if it didn't have the needed dlls
      vim.lsp.semantic_tokens.force_refresh()
    end,
  }
}

function Roslyn_target(client)
  local function open(path)
    if path:match('%.csproj$') then
      ---@diagnostic disable-next-line: param-type-mismatch
      client:notify('project/open', { projects = { vim.uri.from_fname(path) } })
    else
      ---@diagnostic disable-next-line: param-type-mismatch
      client:notify('solution/open', { solution = vim.uri.from_fname(path) })
    end
  end

  -- ew
  local options = vim.list_extend(
    vim.fn.glob(client.root_dir .. '/*.sln', false, true),
    vim.list_extend(
      vim.fn.glob(client.root_dir .. '/*.slnx', false, true),
      vim.fn.glob(client.root_dir .. '/*.csproj', false ,true)
    )
  )

  if #options == 1 then return open(options[1]) end

  vim.ui.select(
    options, {
      prompt = 'Pick Solution/Project: ',
      format_item = function(path) return vim.fs.basename(path) end,
    },
    function(choice)
        if choice then open(choice) end
    end)
end

vim.api.nvim_create_user_command('RoslynTarget', function()
  local client = vim.lsp.get_clients({ name = 'roslyn', bufnr = 0})[1]
  if not client then
    return vim.notify('Roslyn is not attached', vim.log.levels.WARN)
  end
  Roslyn_target(client)
end, { desc = 'Pick solution/project' })

vim.lsp.config('nushell', {
    cmd = { 'nu', '--lsp' },
    filetypes = { 'nu' },
    root_markers = { '.git' },
})
vim.lsp.enable({ 'nushell', 'roslyn', 'rust-analyzer', 'luals' })

-- Settings
vim.opt.laststatus     = 3
vim.opt.winborder      = 'rounded'
vim.opt.number         = true
vim.opt.relativenumber = true
vim.opt.cursorcolumn   = false
vim.opt.wrap           = false
vim.opt.showmode       = false
vim.opt.swapfile       = false
vim.opt.tabstop        = 4
vim.opt.shiftwidth     = 4
vim.opt.expandtab      = true
vim.opt.foldmethod     = 'expr'
vim.opt.foldexpr       = 'v:lua.vim.treesitter.foldexpr()'
vim.opt.foldenable     = false
vim.opt.foldlevel      = 100
vim.opt.fillchars      = { eob = " " }

-- Terminal dock
local termBuf = -1
local termWin = -1
vim.api.nvim_create_user_command('Term', function()
  if not vim.api.nvim_buf_is_valid(termBuf) then
      -- Create the buffer, start nushell
      termBuf = vim.api.nvim_create_buf(false, false)
      vim.api.nvim_buf_call(termBuf, function()
        vim.fn.jobstart({ 'nu' }, { term = true })
      end)
  end
  if not vim.api.nvim_win_is_valid(termWin) then
      -- If window ins't open, create it with the terminal buffer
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

-- Directory
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'directory',
  callback = function(args)
    -- This prevents the directory buffers from being seen as a normal buffer and persisting after you leave it.
    -- without this navigating through the file system opens a lot of buffers.
    vim.bo[args.buf].bufhidden = 'delete'
    vim.bo[args.buf].buflisted = false

    -- Keymaps for the directory system
    local map = vim.keymap.set

    -- Escape closes the directory
    map('n', '<esc>', function() vim.api.nvim_win_set_buf(0, vim.fn.bufnr('#')) end, { buffer = args.buf, desc = 'Close Directory' })
    map('n', 'l',    '<Plug>(nvim-dir-open)', { buffer = args.buf, desc = 'Open Directory' })
    map('n', '<CR>', '<Plug>(nvim-dir-open)', { buffer = args.buf, desc = 'Open Directory' })
    map('n', 'h',    '<Plug>(nvim-dir-up)',   { buffer = args.buf, desc = 'Back to Parent Directory' })
    map('n', '-',    '<Plug>(nvim-dir-up)',   { buffer = args.buf, desc = 'Open Directory System' })
    map('n', 'c', function()
        local input = vim.fn.input('Create file: ')
        if input == nil or input == '' then return end
        vim.fn.writefile({}, input)
        vim.cmd.edit()
    end, { buffer = args.buf, desc = 'Create File' })
    map('n', 'f', function()
        local input = vim.fn.input('Create folder: ')
        if input == nil or input == '' then return end
        vim.fn.mkdir(input, 'p')
        vim.cmd.edit()
    end, { buffer = args.buf, desc = 'Create File/Directory' })
    map('n', '<C-d>', function()
        local input = vim.api.nvim_get_current_line()
        vim.fn.delete(input, 'rf')
        vim.cmd.edit()
    end, { buffer = args.buf, desc = 'Create File/Directory' })
    end,
})

-- Statusline
vim.api.nvim_set_hl(0, "Basic", {
    fg = colors.white,
    bg = colors.crust,
})
vim.api.nvim_set_hl(0, "File", {
    fg = colors.sky,
    bg = colors.surface,
})
vim.api.nvim_set_hl(0, "LeftIcon", {
    fg = colors.sky,
    bg = colors.blue,
})
vim.api.nvim_set_hl(0, "StatusLineModeNormal", {
    fg = colors.blue,
    bg = colors.sky,
})
vim.api.nvim_set_hl(0, "StatusLineModeInsert", {
    fg = colors.blue,
    bg = colors.green,
})
vim.api.nvim_set_hl(0, "StatusLineModeCommand", {
    fg = colors.blue,
    bg = colors.peach,
})
vim.api.nvim_set_hl(0, "StatusLineModeVisual", {
    fg = colors.blue,
    bg = colors.yellow,
})
vim.api.nvim_set_hl(0, "StatusLineModePending", {
    fg = colors.blue,
    bg = colors.teal,
})
vim.api.nvim_set_hl(0, "StatusLineModeReplace", {
    fg = colors.blue,
    bg = colors.red,
})
vim.api.nvim_set_hl(0, "StatuslineModeSeparatorNormal", {
    fg = colors.sky,
    bg = colors.surface,
})
vim.api.nvim_set_hl(0, "StatuslineModeSeparatorInsert", {
    fg = colors.green,
    bg = colors.surface,
})
vim.api.nvim_set_hl(0, "StatuslineModeSeparatorVisual", {
    fg = colors.yellow,
    bg = colors.surface,
})
vim.api.nvim_set_hl(0, "StatuslineModeSeparatorCommand", {
    fg = colors.peach,
    bg = colors.surface,
})
vim.api.nvim_set_hl(0, "StatuslineModeSeparatorPending", {
    fg = colors.teal,
    bg = colors.surface,
})
vim.api.nvim_set_hl(0, "StatuslineModeSeparatorReplace", {
    fg = colors.red,
    bg = colors.surface,
})
vim.api.nvim_set_hl(0, "StatuslineFileSeparator", {
    fg = colors.surface,
    bg = colors.crust,
})

local function get_mode()
    local mode_settings = {
        ["n"] = { name = "NORMAL", hl = "Normal" },
        ["no"] = { name = "OP-PENDING", hl = "Pending" },
        ["nov"] = { name = "OP-PENDING", hl = "Pending" },
        ["noV"] = { name = "OP-PENDING", hl = "Pending" },
        ["no\22"] = { name = "OP-PENDING", hl = "Pending" },
        ["niI"] = { name = "NORMAL", hl = "Normal" },
        ["niR"] = { name = "NORMAL", hl = "Normal" },
        ["niV"] = { name = "NORMAL", hl = "Normal" },
        ["nt"] = { name = "NORMAL", hl = "Normal" },
        ["ntT"] = { name = "NORMAL", hl = "Normal" },
        ["v"] = { name = "VISUAL", hl = "Visual" },
        ["vs"] = { name = "VISUAL", hl = "Visual" },
        ["V"] = { name = "V-LINE", hl = "Visual" },
        ["Vs"] = { name = "V-LINE", hl = "Visual" },
        ["\22"] = { name = "V-BLOCK", hl = "Visual" },
        ["\22s"] = { name = "V-BLOCK", hl = "Visual" },
        ["s"] = { name = "SELECT", hl = "Insert" },
        ["S"] = { name = "S-LINE", hl = "Normal" },
        ["\19"] = { name = "S-BLOCK", hl = "Normal" },
        ["i"] = { name = "INSERT", hl = "Insert" },
        ["ic"] = { name = "INSERT", hl = "Insert" },
        ["ix"] = { name = "INSERT", hl = "Insert" },
        ["R"] = { name = "REPLACE", hl = "Replace" },
        ["Rc"] = { name = "REPLACE", hl = "Replace" },
        ["Rx"] = { name = "REPLACE", hl = "Replace" },
        ["Rv"] = { name = "V-REPLACE", hl = "Replace" },
        ["Rvc"] = { name = "V-REPLACE", hl = "Replace" },
        ["Rvx"] = { name = "V-REPLACE", hl = "Replace" },
        ["c"] = { name = "COMMAND", hl = "Command" },
        ["cv"] = { name = "EX", hl = "Command" },
        ["ce"] = { name = "EX", hl = "Command" },
        ["r"] = { name = "REPLACE", hl = "Normal" },
        ["rm"] = { name = "MORE", hl = "Normal" },
        ["r?"] = { name = "CONFIRM", hl = "Normal" },
        ["!"] = { name = "SHELL", hl = "Normal" },
        ["t"] = { name = "TERMINAL", hl = "Command" },
    }

    local mode = mode_settings[vim.fn.mode()] or {}
    return table.concat({
		"%#StatuslineMode" .. mode.hl .. "#" .. mode.name,
		"%#StatuslineModeSeparator" .. mode.hl .. "#",
	})
end

local render = function()
    return table.concat({
        get_mode() ..
        "%#File# %f" .. "%#StatuslineFileSeparator#" ..
        "%#Basic# %=" ..
        "%#StatuslineFileSeparator#%#File#  %y %#StatuslineModeSeparatorNormal#%#StatuslineModeNormal# %l:%c "
    })
end

_G.render = render
vim.o.statusline = "%{%v:lua.render()%}"

-- Keybinds
local map = vim.keymap.set
vim.g.mapleader = " "
vim.g.maplocalleader = " "

map({'n','t'}, '<C-/>', '<cmd>Term<cr>', { desc = 'Toggle Terminal'})
map('n', '<leader>Q', function() vim.diagnostic.setqflist() end, { desc = 'Set Diagnistics to QFL'})
map('n', '<Tab>', '<cmd>bn<cr>', { desc = 'Next Buffer'})
map('n', '<S-tab>', '<cmd>bp<cr>', { desc = 'Previous Buffer'})
map('n', '<leader>fp', function() vim.notify(vim.fn.expand("%:p")) end, { desc = 'Print Buffer Path' })
map('n', '<leader>/', '<cmd>noh<cr>', { desc = 'Stop Search' })
map('n', '<C-s>', '<cmd>w<CR>', { noremap = true, silent = true })
map('n', '<C-S-s>', '<cmd>wa<CR>', { noremap = true, silent = true })
map('n', '-', '<Plug>(nvim-dir-up)')
map('n', '<C-n>', '<Plug>(nvim-dir-up)')

map('n', '<C-,>', function()
  local qflwin = vim.fn.getqflist( { winid = 0 }).winid
  if qflwin == 0 then vim.cmd("copen") else vim.cmd("cclose") end
end, { desc = 'Toggle QFL' })
map('n', '<C-.>', function()
  local locList = vim.fn.getloclist(0, { size = 0, winid = 0 })
  if locList.size == 0 then print("No Location List") return end
  if locList.winid == 0  then vim.cmd("lopen") else vim.cmd("lclose") end
end, { desc = 'Toggle Location List' })
map('n', ',', function()
  vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace('nvim.multicursor'), 0, -1)
end, { desc = 'Clear multicursors' })
