-- neotest highlight groups
local M = {}

function M.get(c)
	return {
		-- Test status
		NeotestPassed = { fg = c.jade },
		NeotestFailed = { fg = c.rose },
		NeotestRunning = { fg = c.peach },
		NeotestSkipped = { fg = c.aqua },
		NeotestWatching = { fg = c.peach },
		NeotestTarget = { fg = c.rose },

		-- Summary tree
		NeotestNamespace = { fg = c.mauve },
		NeotestFile = { fg = c.aqua },
		NeotestDir = { fg = c.aqua },
		NeotestAdapterName = { fg = c.mauve, bold = true },
		NeotestIndent = { fg = c.border },
		NeotestExpandMarker = { fg = c.foreground_muted },
		NeotestMarked = { fg = c.peach, bold = true },
		NeotestWinSelect = { fg = c.aqua, bold = true },
	}
end

return M
