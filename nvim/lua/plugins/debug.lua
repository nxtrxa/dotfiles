-- ============================================================================
-- Package Management
-- ============================================================================
vim.pack.add({
    "https://github.com/mfussenegger/nvim-dap",
    "https://github.com/rcarriga/nvim-dap-ui",
    "https://github.com/nvim-neotest/nvim-nio",
    "https://github.com/jay-babu/mason-nvim-dap.nvim",
    "https://github.com/leoluz/nvim-dap-go",
    "https://github.com/theHamsta/nvim-dap-virtual-text",
})

require("nvim-dap-virtual-text").setup()

-- ============================================================================
-- Explicit Adapter Definition for codelldb
-- ============================================================================
local dap = require("dap")

-- Define paths directly to Mason's package directory
local mason_path = vim.fn.stdpath("data") .. "/mason/packages/codelldb/extension/"
local codelldb_path = mason_path .. "adapter/codelldb"
local liblldb_path = mason_path .. "lldb/lib/liblldb.so"

-- Manually configure codelldb adapter with explicit liblldb path
dap.adapters.codelldb = {
    type = "server",
    port = "${port}",
    executable = {
        command = codelldb_path,
        args = { "--port", "${port}", "--liblldb", liblldb_path },
    },
}

-- ============================================================================
-- Mason DAP Setup (Custom Handler to Prevent Overriding codelldb)
-- ============================================================================
require("mason-nvim-dap").setup({
    ensure_installed = { "codelldb", "delve" },
    automatic_installation = true,
    handlers = {
        -- Generic setup for all adapters EXCEPT codelldb
        function(config)
            require("mason-nvim-dap").default_setup(config)
        end,
        -- Custom override for codelldb: empty function prevents mason-nvim-dap from overwriting dap.adapters.codelldb
        codelldb = function(config) end,
    },
})

-- ============================================================================
-- Breakpoint Icons & Styling
-- ============================================================================
vim.api.nvim_set_hl(0, "DapBreak", { fg = "#740074" })
vim.api.nvim_set_hl(0, "DapStop", { fg = "#4a00ff" })

local breakpoint_icons = vim.g.have_nerd_font and {
    Breakpoint = "",
    BreakpointCondition = "",
    BreakpointRejected = "",
    LogPoint = "",
    Stopped = "",
} or {
    Breakpoint = "●",
    BreakpointCondition = "⊜",
    BreakpointRejected = "⊘",
    LogPoint = "◆",
    Stopped = "",
}

for type, icon in pairs(breakpoint_icons) do
    local tp = "Dap" .. type
    local hl = (type == "Stopped") and "DapStop" or "DapBreak"
    vim.fn.sign_define(tp, { text = icon, texthl = hl, numhl = hl })
end

-- ============================================================================
-- DAP UI Setup
-- ============================================================================
local dapui = require("dapui")

dapui.setup({
    icons = { expanded = "▾", collapsed = "▸", current_frame = "*" },
    controls = { enabled = false },
    expand_lines = true,
})

dap.listeners.after.event_initialized["dapui_config"] = function()
    dapui.open()
end
dap.listeners.before.event_terminated["dapui_config"] = function()
    dapui.close()
end
dap.listeners.before.event_exited["dapui_config"] = function()
    dapui.close()
end

-- ============================================================================
-- C / C++ Debug Configuration with Executable Validation
-- ============================================================================
local function get_executable_path()
    local path = vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
    if path == "" then
        return dap.ABORT
    end

    if vim.fn.executable(path) ~= 1 then
        vim.notify(
            "\nError: '" ..
            path .. "' is not a valid executable file!\nDid you pick a source file instead of a compiled binary?",
            vim.log.levels.ERROR
        )
        return dap.ABORT
    end

    return path
end

dap.configurations.c = {
    {
        name = "Launch Executable (codelldb)",
        type = "codelldb",
        request = "launch",
        program = get_executable_path,
        cwd = "${workspaceFolder}",
        stopOnEntry = false,
    },
}

dap.configurations.cpp = dap.configurations.c

-- ============================================================================
-- Go Setup
-- ============================================================================
require("dap-go").setup({
    delve = {
        detached = vim.fn.has("win32") == 0,
    },
})

-- ============================================================================
-- Keymaps
-- ============================================================================
Map("n", "<leader>dc", dap.continue, { desc = "Debug: Start/Continue" })

Map("n", "<leader>do", dap.step_over, { desc = "Debug: Step Over" })

Map("n", "<leader>di", dap.step_into, { desc = "Debug: Step Into" })

Map("n", "<leader>dO", dap.step_out, { desc = "Debug: Step Out" })

Map("n", "<leader>db", dap.toggle_breakpoint, { desc = "Debug: Toggle Breakpoint" })

Map("n", "<leader>B", function()
    dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
end, { desc = "Debug: Set Conditional Breakpoint" })

Map("n", "<leader>dk", dap.terminate, { desc = "Debug: Terminate Session" })

Map("n", "<leader>du", dapui.toggle, { desc = "Debug: Toggle UI" })

Map("n", "<leader>dr", dap.repl.open, { desc = "Debug: Inspect" })

Map("n", "<leader>dl", dap.run_last, { desc = "Debug: Run Last" })

Map("n", "<leader>dw", function()
    dapui.eval()
end, { desc = "Debug: Watch" })

Map("n", "<leader>dW", function()
    dapui.eval(nil, { enter = true })
end, { desc = "Debug: Watch [enter]" })
