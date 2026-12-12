-- ============================================================================
-- [LSP], Linting, Formatting & Completion
-- ============================================================================

-- Diagnostic Signs and Styling
local diagnostic_signs = {
    Error = " ",
    Warn = " ",
    Hint = "",
    Info = "",
}

vim.diagnostic.config({
    virtual_text = { prefix = "●", spacing = 4 },
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = diagnostic_signs.Error,
            [vim.diagnostic.severity.WARN] = diagnostic_signs.Warn,
            [vim.diagnostic.severity.INFO] = diagnostic_signs.Info,
            [vim.diagnostic.severity.HINT] = diagnostic_signs.Hint,
        },
    },
    underline = true,
    update_in_insert = false,
    severity_sort = true,
    float = {
        border = "rounded",
        source = true,
        header = "",
        prefix = "",
        focusable = true,
        style = "minimal",
    },
})

-- Mason Setup
local mason = require("mason")
local mason_lsp = require("mason-lspconfig")

mason.setup({
    ui = {
        icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗",
        },
    },
})

-- Unified list of LSP servers (Mason ensure_installed & native enable)
local lsp_servers = {
    "lua_ls",
    "clangd",
    "fortls",
    "jsonls",
    "bashls",
    "dockerls",
    "html",
    "cssls",
    "phpactor",
    "tailwindcss",
    "pyright",
    "ts_ls",
    "gopls",
}

mason_lsp.setup({
    ensure_installed = lsp_servers,
    automatic_installation = true,
})

-- LSP Keymaps and Buffer Attach Logic
local function lsp_on_attach(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if not client then
        return
    end

    local map = function(keys, func, desc)
        vim.keymap.set("n", keys, func, { buffer = ev.buf, desc = "LSP: " .. desc })
    end

    -- Code Formatting
    map("<leader>fm", function()
        vim.lsp.buf.format({ async = true })
    end, "Format buffer")

    -- Diagnostics Navigation (Neovim 0.10+ native API)
    map("gp", function()
        vim.diagnostic.jump({ count = 1 })
    end, "Next diagnostic")

    map("gP", function()
        vim.diagnostic.jump({ count = -1 })
    end, "Previous diagnostic")

    -- Hover Documentation
    map("M", vim.lsp.buf.hover, "Hover documentation")

    -- Navigation & Symbols via fzf-lua
    map("gd", function()
        require("fzf-lua").lsp_definitions({ jump1 = true })
    end, "Definitions (fzf)")

    map("gR", function()
        require("fzf-lua").lsp_references()
    end, "References (fzf)")

    map("gT", function()
        require("fzf-lua").lsp_typedefs()
    end, "Type definitions (fzf)")

    map("gs", function()
        require("fzf-lua").lsp_document_symbols()
    end, "Document symbols (fzf)")

    map("gS", function()
        require("fzf-lua").lsp_workspace_symbols()
    end, "Workspace symbols (fzf)")

    map("gI", function()
        require("fzf-lua").lsp_implementations()
    end, "Implementations (fzf)")

    -- Lspsaga Integration
    map("g;", "<cmd>Lspsaga peek_definition<cr>", "Peek definition (Saga)")

    -- Split Definitions
    map("gh", function()
        vim.cmd("split")
        vim.lsp.buf.definition()
    end, "Go to definition (Horizontal split)")

    map("gV", function()
        vim.cmd("vsplit")
        vim.lsp.buf.definition()
    end, "Go to definition (Vertical split)")
end

-- Fix: Explicitly declare augroup to eliminate runtime global error
local lsp_augroup = vim.api.nvim_create_augroup("UserLspConfig", { clear = true })
vim.api.nvim_create_autocmd("LspAttach", { group = lsp_augroup, callback = lsp_on_attach })

-- Set Global Client Capabilities for cmp-nvim-lsp
vim.lsp.config["*"] = {
    capabilities = require("cmp_nvim_lsp").default_capabilities(),
}

-- EFM Language Server Configurations (Linters & Formatters)
-- do
--     local luacheck = require("efmls-configs.linters.luacheck")
--     luacheck.lintCommand = "luacheck --globals vim Snacks --formatter plain --codes --ranges --filename ${INPUT} -"
--
--     local stylua = require("efmls-configs.formatters.stylua")
--     local flake8 = require("efmls-configs.linters.flake8")
--     local black = require("efmls-configs.formatters.black")
--     local prettier_d = require("efmls-configs.formatters.prettier_d")
--     local eslint_d = require("efmls-configs.linters.eslint_d")
--     local fixjson = require("efmls-configs.formatters.fixjson")
--     local shellcheck = require("efmls-configs.linters.shellcheck")
--     local shfmt = require("efmls-configs.formatters.shfmt")
--
--     local cpplint = require("efmls-configs.linters.cpplint")
--     cpplint.lintCommand = "cpplint --filter=-legal/copyright,-build/header_guard,-whitespace/tab --output=vs7 ${INPUT}"
--     local clangfmt = require("efmls-configs.formatters.clang_format")
--
--     local go_revive = require("efmls-configs.linters.go_revive")
--     local gofumpt = require("efmls-configs.formatters.gofumpt")
--
--     vim.lsp.config("efm", {
--         filetypes = {
--             "c",
--             "cpp",
--             "css",
--             "go",
--             "html",
--             "javascript",
--             "javascriptreact",
--             "json",
--             "jsonc",
--             "lua",
--             "markdown",
--             "python",
--             "sh",
--             "typescript",
--             "typescriptreact",
--             "vue",
--             "svelte",
--         },
--         init_options = { documentFormatting = true },
--         settings = {
--             languages = {
--                 c = { clangfmt, cpplint },
--                 go = { gofumpt, go_revive },
--                 cpp = { clangfmt, cpplint },
--                 css = { prettier_d },
--                 html = { prettier_d },
--                 javascript = { eslint_d, prettier_d },
--                 javascriptreact = { eslint_d, prettier_d },
--                 json = { eslint_d, fixjson },
--                 jsonc = { eslint_d, fixjson },
--                 lua = { luacheck, stylua },
--                 markdown = { prettier_d },
--                 python = { flake8, black },
--                 sh = { shellcheck, shfmt },
--                 typescript = { eslint_d, prettier_d },
--                 typescriptreact = { eslint_d, prettier_d },
--                 vue = { eslint_d, prettier_d },
--                 svelte = { eslint_d, prettier_d },
--             },
--         },
--     })
-- end

-- Enable all active LSP servers natively (Neovim 0.11+)
vim.lsp.enable(lsp_servers)
