local ts = require("nvim-treesitter")
ts.setup({})

-- installs asynchronously, skips parsers that are already installed
ts.install({
    "bash", "c", "c3", "cpp", "css", "go", "html", "javascript", "json",
    "lua", "markdown", "markdown_inline", "python", "rust", "svelte",
    "typescript", "vim", "vimdoc", "vue",
})

require("treesitter-context").setup({
    enable = true,
    multiwindow = false,
    max_lines = 4,
    min_window_height = 0,
    line_numbers = true,
    multiline_threshold = 2,
    trim_scope = "outer",
    mode = "cursor",
    separator = nil,
    zindex = 20,
    on_attach = nil,
})
