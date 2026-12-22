-- Editor UI highlight groups (Normal, StatusLine, Pmenu, ...)
local M = {}

function M.get(c, opts)
	-- Transparent mode uses the terminal background
	local background = opts.transparent and 'NONE' or c.background

	return {
		-- Base
		Normal = { fg = c.foreground, bg = background },
		NormalNC = { link = 'Normal' },
		NormalFloat = { fg = c.foreground, bg = c.background_popup },
		FloatBorder = { fg = c.border, bg = c.background_popup },
		FloatTitle = { fg = c.rose, bg = c.background_popup, bold = true },
		-- Blend values set how much of the editor shows through
		FloatShadow = { bg = c.background_panel, blend = 80 },
		FloatShadowThrough = { bg = c.background_panel, blend = 100 },
		MsgArea = { fg = c.foreground },
		EndOfBuffer = { fg = background },

		-- Cursor
		Cursor = { fg = c.background, bg = c.foreground },
		lCursor = { link = 'Cursor' },
		CursorIM = { link = 'Cursor' },
		TermCursor = { link = 'Cursor' },
		-- No cursor line or column, since Neovim's defaults would draw one
		CursorLine = { bg = 'NONE' },
		CursorColumn = { bg = 'NONE' },
		ColorColumn = { bg = c.background_subtle },

		-- Gutter
		LineNr = { fg = c.foreground_soft, bg = c.background_selection },
		CursorLineNr = { fg = c.rose, bg = c.background_selection, bold = true },
		SignColumn = { fg = c.foreground_muted, bg = c.background_selection },
		FoldColumn = { fg = c.foreground_muted, bg = c.background_selection },
		Folded = { fg = c.foreground_muted, bg = c.background_subtle },

		-- Selection and search
		Visual = { bg = c.background_selection },
		VisualNOS = { link = 'Visual' },
		Search = { fg = c.background, bg = c.peach },
		IncSearch = { fg = c.background, bg = c.rose },
		CurSearch = { link = 'IncSearch' },
		Substitute = { fg = c.background, bg = c.blush },
		MatchParen = { fg = c.rose, bg = c.background_selection, bold = true },

		-- Windows and splits
		WinSeparator = { fg = c.border },
		VertSplit = { link = 'WinSeparator' },
		-- A rose bar with dark text marks the active window
		StatusLine = { fg = c.background, bg = c.rose },
		StatusLineNC = { fg = c.foreground_muted, bg = c.background_panel },
		WinBar = { fg = c.foreground, bg = background },
		WinBarNC = { fg = c.foreground_muted, bg = background },
		TabLine = { fg = c.foreground_muted, bg = c.background_panel },
		TabLineFill = { bg = c.background_panel },
		TabLineSel = { fg = c.rose, bg = background, bold = true },

		-- Completion and wildmenu
		Pmenu = { fg = c.foreground, bg = c.background_popup },
		PmenuSel = { fg = c.foreground, bg = c.background_selection },
		PmenuSbar = { bg = c.background_popup },
		PmenuThumb = { bg = c.border },
		WildMenu = { link = 'PmenuSel' },

		-- Invisible characters
		NonText = { fg = c.border },
		Whitespace = { fg = c.border },
		SpecialKey = { fg = c.border },
		Conceal = { fg = c.foreground_muted },

		-- Messages
		Title = { fg = c.rose, bold = true },
		Directory = { fg = c.aqua },
		ErrorMsg = { fg = c.rose },
		WarningMsg = { fg = c.peach },
		MoreMsg = { fg = c.jade },
		OkMsg = { fg = c.jade },
		ModeMsg = { fg = c.foreground },
		Question = { fg = c.jade },
		QuickFixLine = { bg = c.background_selection },

		-- Diagnostics
		DiagnosticError = { fg = c.rose },
		DiagnosticWarn = { fg = c.peach },
		DiagnosticInfo = { fg = c.aqua },
		DiagnosticHint = { fg = c.jade },
		DiagnosticOk = { fg = c.sage },
		DiagnosticDeprecated = { sp = c.foreground_muted, strikethrough = true },
		DiagnosticUnderlineError = { undercurl = true, sp = c.rose },
		DiagnosticUnderlineWarn = { undercurl = true, sp = c.peach },
		DiagnosticUnderlineInfo = { undercurl = true, sp = c.aqua },
		DiagnosticUnderlineHint = { undercurl = true, sp = c.jade },
		DiagnosticUnderlineOk = { undercurl = true, sp = c.sage },

		-- Text the editor adds for LSP. These default to NonText, which is
		-- too dark to read
		LspInlayHint = { fg = c.foreground_soft },
		LspCodeLens = { link = 'LspInlayHint' },
		LspCodeLensSeparator = { link = 'LspInlayHint' },
		-- Ghost text stays dim so it does not look like typed code
		ComplHint = { fg = c.foreground_muted },

		-- Spelling
		SpellBad = { undercurl = true, sp = c.rose },
		SpellCap = { undercurl = true, sp = c.peach },
		SpellLocal = { undercurl = true, sp = c.aqua },
		SpellRare = { undercurl = true, sp = c.mauve },

		-- Diff
		DiffAdd = { fg = c.jade, bg = c.background_subtle },
		DiffChange = { fg = c.aqua, bg = c.background_subtle },
		DiffDelete = { fg = c.rose, bg = c.background_subtle },
		DiffText = { fg = c.peach, bg = c.background_selection },
	}
end

return M
