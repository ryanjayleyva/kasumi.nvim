-- nvim-dap and nvim-dap-ui highlight groups
local M = {}

function M.get(c)
	return {
		-- nvim-dap draws the stopped line with debugPC, which is empty by default
		debugPC = { bg = c.background_selection },

		-- Sign groups. nvim-dap does not use them until a sign definition
		-- sets texthl, for example vim.fn.sign_define('DapBreakpoint', {
		-- texthl = 'DapBreakpoint' })
		DapBreakpoint = { fg = c.rose },
		DapBreakpointCondition = { fg = c.peach },
		DapBreakpointRejected = { fg = c.foreground_muted },
		DapLogPoint = { fg = c.aqua },
		DapStopped = { fg = c.jade },

		-- Same as the other floating windows
		DapUIFloatBorder = { link = 'FloatBorder' },
		-- The stop button is rose, as a destructive action
		DapUIStop = { fg = c.rose },
	}
end

return M
