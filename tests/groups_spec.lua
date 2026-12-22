local eq = MiniTest.expect.equality
local theme = require('kasumi.theme')

local T = MiniTest.new_set()

T['groups merge without duplicates'] = function()
	-- groups.get asserts that no group is defined in two modules
	local colors = require('kasumi.colors')
	local config = require('kasumi.config')
	eq(pcall(require('kasumi.groups').get, colors, config.defaults), true)
end

T['every group is a valid highlight table'] = function()
	local ns = vim.api.nvim_create_namespace('kasumi_spec')
	for _, transparent in ipairs({ false, true }) do
		local options = vim.tbl_extend(
			'force',
			require('kasumi.config').defaults,
			{ transparent = transparent }
		)
		local _, groups = theme.setup(options)
		eq(next(groups) ~= nil, true)
		for name, def in pairs(groups) do
			eq(type(name), 'string')
			local ok, err = pcall(vim.api.nvim_set_hl, ns, name, def)
			eq(ok, true, name .. ': ' .. tostring(err))
		end
	end
end

T['highlights match the snapshot'] = function()
	local res = vim
		.system({
			vim.v.progpath,
			'--clean',
			'-l',
			'tests/snapshot.lua',
		}, { text = true })
		:wait()
	eq(res.code, 0, res.stderr)
end

return T
