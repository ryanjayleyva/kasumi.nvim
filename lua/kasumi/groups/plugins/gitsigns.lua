-- gitsigns.nvim highlight groups
local M = {}

function M.get(c)
	return {
		-- Number column, line and staged variants derive from these three
		GitSignsAdd = { fg = c.jade },
		GitSignsChange = { fg = c.aqua },
		GitSignsDelete = { fg = c.rose },
		-- NonText is too dark to read for blame text
		GitSignsCurrentLineBlame = { fg = c.foreground_muted, italic = true },
		-- Changed words get a colored block instead of inverted cursor colors
		GitSignsAddInline = { fg = c.background, bg = c.jade },
		GitSignsChangeInline = { fg = c.background, bg = c.aqua },
		GitSignsDeleteInline = { fg = c.background, bg = c.rose },
	}
end

return M
