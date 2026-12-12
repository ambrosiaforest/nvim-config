vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
end
vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "dracula"

local c = {
    bg = "#282a36",
    bg_dark = "#21222c",
    sel = "#44475a",
    fg = "#f8f8f2",
    comment = "#6272a4",
    cyan = "#8be9fd",
    green = "#50fa7b",
    orange = "#ffb86c",
    pink = "#ff79c6",
    purple = "#bd93f9",
    red = "#ff5555",
    yellow = "#f1fa8c",
}

local hl = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
end

-- Editor UI
hl("Normal", { fg = c.fg, bg = c.bg })
hl("NormalFloat", { fg = c.fg, bg = c.bg_dark })
hl("FloatBorder", { fg = c.comment, bg = c.bg_dark })
hl("Cursor", { fg = c.bg, bg = c.fg })
hl("CursorLine", { bg = c.sel })
hl("CursorLineNr", { fg = c.fg, bold = true })
hl("LineNr", { fg = c.comment })
hl("SignColumn", { bg = "none" })
hl("Visual", { bg = c.sel })
hl("Search", { fg = c.bg, bg = c.green })
hl("IncSearch", { fg = c.bg, bg = c.orange })
hl("MatchParen", { fg = c.pink, underline = true })
hl("Pmenu", { fg = c.fg, bg = c.bg_dark })
hl("PmenuSel", { fg = c.fg, bg = c.sel })
hl("StatusLine", { fg = c.fg, bg = c.bg_dark })
hl("StatusLineNC", { fg = c.comment, bg = c.bg_dark })
hl("VertSplit", { fg = c.bg_dark })
hl("WinSeparator", { fg = c.bg_dark })
hl("Directory", { fg = c.cyan })
hl("Folded", { fg = c.comment, bg = c.bg_dark })
hl("NonText", { fg = c.sel })
hl("Whitespace", { fg = c.sel })
hl("ErrorMsg", { fg = c.red })
hl("WarningMsg", { fg = c.orange })

-- Syntax
hl("Comment", { fg = c.comment, italic = true })
hl("Constant", { fg = c.purple })
hl("String", { fg = c.yellow })
hl("Character", { fg = c.yellow })
hl("Number", { fg = c.purple })
hl("Boolean", { fg = c.purple })
hl("Identifier", { fg = c.fg })
hl("Function", { fg = c.green })
hl("Statement", { fg = c.pink })
hl("Operator", { fg = c.pink })
hl("Keyword", { fg = c.pink })
hl("PreProc", { fg = c.pink })
hl("Type", { fg = c.cyan, italic = true })
hl("Special", { fg = c.pink })
hl("Delimiter", { fg = c.fg })
hl("Todo", { fg = c.cyan, bold = true })
hl("Error", { fg = c.red })

-- Treesitter tweaks (everything else falls back to the groups above)
hl("@variable", { fg = c.fg })
hl("@variable.parameter", { fg = c.orange, italic = true })
hl("@property", { fg = c.fg })
hl("@constructor", { fg = c.cyan })
hl("@punctuation", { fg = c.fg })

-- Diagnostics
hl("DiagnosticError", { fg = c.red })
hl("DiagnosticWarn", { fg = c.orange })
hl("DiagnosticInfo", { fg = c.cyan })
hl("DiagnosticHint", { fg = c.comment })
hl("DiagnosticUnderlineError", { undercurl = true, sp = c.red })
hl("DiagnosticUnderlineWarn", { undercurl = true, sp = c.orange })
hl("DiagnosticUnderlineInfo", { undercurl = true, sp = c.cyan })
hl("DiagnosticUnderlineHint", { undercurl = true, sp = c.comment })

-- Diff
hl("DiffAdd", { bg = "#1f3a2a" })
hl("DiffChange", { bg = "#2f3347" })
hl("DiffDelete", { fg = c.red, bg = "#3a2328" })
hl("DiffText", { bg = c.sel })
