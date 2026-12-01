local M = {}

function M.setup()
	local c = require("eclipse-darker.palette")
	local hl = vim.api.nvim_set_hl
	-- Core UI
	hl(0, "Normal", { fg = c.fg, bg = c.bg })
	hl(0, "NormalFloat", { fg = c.fg, bg = c.bg })
	hl(0, "NormalNC", { fg = c.fg, bg = c.bg })
	hl(0, "EndOfBuffer", { fg = c.bg, bg = c.bg })

	hl(0, "CursorLine", { bg = c.current_line })
	hl(0, "CursorLineNr", { fg = c.fg, bg = c.current_line })
	hl(0, "LineNr", { fg = c.line_number, bg = c.bg })

	hl(0, "Visual", { fg = c.selection_fg, bg = c.selection_bg })
	hl(0, "VisualNOS", { fg = c.selection_fg, bg = c.selection_bg })

	hl(0, "Search", { fg = c.fg, bg = c.search })
	hl(0, "IncSearch", { fg = c.fg, bg = c.search })
	hl(0, "CurSearch", { fg = c.fg, bg = c.search })
	hl(0, "MatchParen", { fg = c.bracket, bold = true })

	hl(0, "Whitespace", { fg = c.line_number })
	hl(0, "NonText", { fg = c.line_number })

	-- Float
	hl(0, "NormalFloat", {
		fg = "#cdd6f4",
		bg = "#181825",
	})

	hl(0, "FloatBorder", {
		fg = "#89b4fa",
		bg = "#181825",
	})

	hl(0, "FloatTitle", {
		fg = "#f9e2af",
		bg = "#181825",
		bold = true,
	})

	-- Floating windows / completion UI
	hl(0, "Pmenu", { fg = c.fg, bg = c.current_line })
	hl(0, "PmenuSel", { fg = c.selection_fg, bg = c.selection_bg })
	hl(0, "PmenuSbar", { bg = c.search_result })
	hl(0, "PmenuThumb", { bg = c.line_number })
	hl(0, "FloatBorder", { fg = c.line_number, bg = c.bg })

	-- Search highlighting
	hl(0, "Substitute", { fg = c.fg, bg = c.find_scope })

	-- Fold / diff
	hl(0, "Folded", { fg = c.muted, bg = c.current_line })
	hl(0, "DiffAdd", { fg = c.inherited_field, bg = c.current_line })
	hl(0, "DiffChange", { fg = c.find_scope, bg = c.current_line })
	hl(0, "DiffDelete", { fg = c.error, bg = c.current_line })
	hl(0, "DiffText", { fg = c.selection_fg, bg = c.search })

	-- Common UI
	hl(0, "SignColumn", { bg = c.bg })
	hl(0, "FoldColumn", { fg = c.line_number, bg = c.bg })
	hl(0, "WinSeparator", { fg = c.line_number, bg = c.bg })
	hl(0, "StatusLine", { fg = c.fg, bg = c.current_line })
	hl(0, "StatusLineNC", { fg = c.muted, bg = c.current_line })

	-- Status / diagnostics
	hl(0, "Error", { fg = c.error })
	hl(0, "ErrorMsg", { fg = c.error })
	hl(0, "DiagnosticError", { fg = c.error })
	hl(0, "DiagnosticWarn", { fg = c.doc_tag })
	hl(0, "DiagnosticInfo", { fg = c.find_scope })
	hl(0, "DiagnosticHint", { fg = c.inherited_field })

	hl(0, "DiagnosticUnderlineError", { undercurl = true })
	hl(0, "DiagnosticDeprecated", { fg = c.muted, strikethrough = true })
	hl(0, "Comment", { fg = c.muted })
	hl(0, "Todo", { fg = c.doc_tag, bold = true })
	hl(0, "DiagnosticError", { fg = "#f38ba8" })
end
return M
