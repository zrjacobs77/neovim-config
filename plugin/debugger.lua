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
        command = "dotnet",
        args = { "sharpdbg", "--interpreter=vscode" },
        options = { detached = false },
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
}


local map = vim.keymap.set
map('n', '<leader>db', dap.toggle_breakpoint, { desc = "Toggle Breakpoint" })
map('n', '<leader>dc', dap.continue, { desc = "Debug Continue" })
