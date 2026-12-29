-- nothy: dark, transparent-background colorscheme.
vim.cmd.highlight("clear")
if vim.fn.exists("syntax_on") == 1 then
    vim.cmd.syntax("reset")
end
vim.g.colors_name = "nothy"

local c = {
    fg = "#aeaeff",
    p0 = "#2f010e",
    p1 = "#F72585",
    p2 = "#00FFFF",
    p3 = "#B5149E",
    p4 = "#7404C3",
    p5 = "#9372f7",
    p6 = "#004a93",
    d1 = "#4a2fae",
    d2 = "#C0FFEE",
    d3 = "#741447",
    g1 = "#d62ff7",
    g2 = "#00cecb",
    g3 = "#ae0072",
    m1 = "#0e2fae",
    m2 = "#ae4af7",
    m3 = "#C399F9",
    m4 = "#4a72f7",
    m5 = "#4aaef7",
}

---@type table<string, vim.api.keyset.highlight>
local highlights = {
    -- Editor
    Normal = { fg = c.m3 },
    Cursor = { fg = c.p0, bg = c.fg },
    CursorLine = {},
    CursorColumn = {},
    ColorColumn = { bg = c.d2 },
    LineNr = { fg = c.m2 },
    Visual = { bg = c.d3 },
    Search = { fg = c.p0, bg = c.p2 },
    IncSearch = { fg = c.p0, bg = c.p1 },
    Pmenu = { fg = c.fg },
    PmenuSel = { fg = c.p0, bg = c.p3 },
    PmenuKind = { fg = c.g3 },
    PmenuSbar = {},
    PmenuThumb = { bg = c.p3 },
    FloatBorder = { fg = c.p3 },
    NormalFloat = { fg = c.fg },
    StatusLine = { fg = c.fg, bg = c.p0, bold = true },
    StatusLineNC = { fg = c.m2 },
    TabLineSel = { fg = c.fg, bg = c.d2 },
    Directory = { fg = c.m3 },
    Title = { fg = c.p5, bold = true },
    Error = { fg = c.p0, bg = c.p1 },
    Warning = { fg = c.p0, bg = c.p2 },
    Todo = { fg = c.p5, bg = c.d3 },

    -- Classic syntax groups
    Comment = { fg = c.m3, italic = true },
    Constant = { fg = c.d2, bold = true },
    String = { fg = c.m3 },
    Identifier = { fg = c.p2 },
    Statement = { fg = c.p4 },
    PreProc = { fg = c.p3, italic = true },
    Type = { fg = c.m4, bold = true },
    Special = { fg = c.g3 },
    Underlined = { fg = c.g2, underline = false },

    -- Tree-sitter
    ["@comment"] = { fg = c.p1, italic = true },
    ["@comment.documentation"] = { fg = c.p1, italic = true },
    ["@constant"] = { fg = c.p6 },
    ["@constant.builtin"] = { fg = c.m4, italic = true },
    ["@constant.macro"] = { fg = c.p6, bold = true },
    ["@string"] = { fg = c.m5 },
    ["@string.regexp"] = { fg = c.g3 },
    ["@number"] = { fg = c.p3 },
    ["@number.float"] = { fg = c.p3 },
    ["@type"] = { fg = c.g1 },
    ["@type.builtin"] = { fg = c.m4, bold = true },
    ["@function"] = { fg = c.p1, italic = true },
    ["@function.call"] = { fg = c.p1, italic = true },
    ["@function.builtin"] = { fg = c.d1, italic = true },
    ["@function.macro"] = { fg = c.m1 },
    ["@constructor"] = { fg = c.d3 },
    ["@variable"] = { fg = c.m2, italic = true },
    ["@variable.builtin"] = { fg = c.m1, italic = true },
    ["@variable.parameter"] = { fg = c.p5, italic = true },
    ["@property"] = { fg = c.p4 },
    ["@module"] = { fg = c.p3, bold = true, italic = true },
    ["@keyword"] = { fg = c.d1, bold = true, italic = true },
    ["@keyword.conditional"] = { fg = c.p2 },
    ["@keyword.repeat"] = { fg = c.p2 },
    ["@keyword.type"] = { fg = c.g1, bold = true },
    ["@keyword.return"] = { fg = c.g2 },
    ["@keyword.directive"] = { fg = c.g3, bold = true },
    ["@keyword.directive.define"] = { fg = c.g3, bold = true },
    ["@keyword.import"] = { fg = c.g3, bold = true },
    ["@operator"] = { fg = c.p5 },
    ["@punctuation.delimiter"] = { fg = c.m2 },
    ["@punctuation.bracket"] = { fg = c.m2 },

    -- Diagnostics and LSP (underlines are disabled on purpose)
    DiagnosticError = { fg = c.p1 },
    DiagnosticWarn = { fg = c.p2 },
    DiagnosticInfo = { fg = c.g2 },
    DiagnosticHint = { fg = c.g3 },
    DiagnosticUnderlineError = { underline = false, undercurl = false },
    DiagnosticUnderlineWarn = { underline = false, undercurl = false },
    DiagnosticUnderlineInfo = { underline = false, undercurl = false },
    DiagnosticUnderlineHint = { underline = false, undercurl = false },
    LspReferenceText = { underline = false, undercurl = false },
    LspReferenceRead = { underline = false, undercurl = false },
    LspReferenceWrite = { underline = false, undercurl = false },
    LspInfoBorder = { fg = c.p3 },
    LspInfo = { fg = c.fg },

    -- Semantic tokens reuse the Tree-sitter colours so both agree.
    ["@lsp.type.macro"] = { link = "@function.macro" },
    ["@lsp.type.parameter"] = { link = "@variable.parameter" },
    ["@lsp.type.type"] = { link = "@type" },
    ["@lsp.type.class"] = { link = "@type" },
    ["@lsp.type.struct"] = { link = "@type" },
    ["@lsp.type.enum"] = { link = "@type" },
    ["@lsp.type.enumMember"] = { link = "@constant" },
    ["@lsp.type.function"] = { link = "@function" },
    ["@lsp.type.variable"] = { link = "@variable" },
    ["@lsp.type.property"] = { link = "@property" },
    ["@lsp.type.namespace"] = { link = "@module" },

    -- Plugins
    CmpItemAbbr = { fg = c.fg },
    CmpItemAbbrMatch = { fg = c.p5, bold = true },
    CmpItemKind = { fg = c.p0 },
    GitSignsAdd = { fg = c.g3 },
    GitSignsChange = { fg = c.p4 },
    GitSignsDelete = { fg = c.p1 },
}

for group, spec in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, spec)
end

-- Terminal palette
local terminal = {
    c.p0,
    c.p5,
    c.g3,
    c.p2,
    c.m4,
    c.p3,
    c.g2,
    c.fg,
    c.g1,
    c.p5,
    c.g3,
    c.p2,
    c.m4,
    c.p3,
    c.g2,
    c.fg,
}
for index, colour in ipairs(terminal) do
    vim.g["terminal_color_" .. (index - 1)] = colour
end
