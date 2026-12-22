-- mason.nvim highlight groups
local M = {}

function M.get(c)
	return {
		-- Backdrop behind the window
		MasonBackdrop = { bg = c.background_panel },

		-- Window headers
		MasonHeader = { fg = c.background, bg = c.rose, bold = true },
		MasonHeaderSecondary = { fg = c.background, bg = c.aqua, bold = true },

		-- Primary accent, also used by MasonLink
		MasonHighlight = { fg = c.aqua },
		MasonHighlightBlock = { fg = c.background, bg = c.aqua },
		MasonHighlightBlockBold = {
			fg = c.background,
			bg = c.aqua,
			bold = true,
		},

		-- Secondary accent
		MasonHighlightSecondary = { fg = c.peach },
		MasonHighlightBlockSecondary = { fg = c.background, bg = c.peach },
		MasonHighlightBlockBoldSecondary = {
			fg = c.background,
			bg = c.peach,
			bold = true,
		},

		-- Muted text, such as versions and descriptions
		MasonMuted = { fg = c.foreground_muted },
		MasonMutedBlock = { fg = c.background, bg = c.foreground_muted },
		MasonMutedBlockBold = {
			fg = c.background,
			bg = c.foreground_muted,
			bold = true,
		},
	}
end

return M
