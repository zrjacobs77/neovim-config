vim.pack.add({
    "https://github.com/mfussenegger/nvim-dap",
    { src = "https://github.com/igorlfs/nvim-dap-view", version = vim.version.range("1.*") },
})

require("dap-view").setup({
    auto_toggle = true,
    winbar = { default_section = "scopes" },
    windows = { terminal = { hide = { "coreclr", "coreclr_k8s" } } },
})

local dap = require("dap")

dap.adapters.sharpdbg = function(callback, _)
    callback({
        type = "executable",
        command = vim.fn.expand('~/.dotnet/tools/sharpdbg'),
        args = { "--interpreter=vscode" },
        options = { detached = false },
    })
end

dap.adapters.remote_dap = function(callback, config)
    callback({
        type = "server",
        host = config.host,
        port = config.port,
    })
end

dap.configurations.cs = {
    {
        name = "Attach to IIS Express (SharpDbg)",
        type = "sharpdbg",
        request = "attach",
        runtimeFlavor = "desktopClr",
        processId = function()
            return require("dap.utils").pick_process({ filter = "iisexpress" })
        end,
    },
    {
        name = "Attach to process (SharpDbg, .NET)",
        type = "sharpdbg",
        request = "attach",
        processId = require("dap.utils").pick_process,
    },
    {
        name = "Attach to server",
        type = "remote_dap",
        request = "attach",
        host = function() vim.fn.input('IP Address: ', '127.0.0.1') end,
        port = function() return assert(tonumber(vim.fn.input('Port: ')), "Enter a numeric port") end,
    },
}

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
vim.api.nvim_set_hl(0, "DapBreakpointText", { fg = colors.red })
vim.api.nvim_set_hl(0, "DapStoppedText", { fg = colors.peach })
vim.api.nvim_set_hl(0, "DapBreakpointRejectedText", { fg = colors.red })
vim.api.nvim_set_hl(0, "DapStoppedText", { fg = colors.rosewater })

vim.fn.sign_define("DapBreakpoint", { text = "", texthl = "DapBreakpointText" })
vim.fn.sign_define("DapStopped", { text = "→", texthl = "DapStoppedText", linehl = "DapStoppedText" })
vim.fn.sign_define("DapBreakpointRejected", { text = "✗", texthl = "DapBreakpointRejectedText" })

local map = vim.keymap.set
map('n', '<leader>db', dap.toggle_breakpoint, { desc = "Toggle Breakpoint" })
map('n', '<leader>dc', dap.continue, { desc = "Debug Continue" })
map('n', '<leader>di', dap.step_into, { desc = "Debug Continue" })
map('n', '<leader>do', dap.step_over, { desc = "Debug Continue" })
map('n', '<leader>dt', dap.step_out, { desc = "Debug Continue" })
