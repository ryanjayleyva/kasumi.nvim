local eq = MiniTest.expect.equality
local config = require('kasumi.config')
local theme = require('kasumi.theme')

local T = MiniTest.new_set()

local function options(user)
	return config.extend(config.defaults, user)
end

T['on_colors override takes effect'] = function()
	local cached = require('kasumi.colors').background
	local colors, groups = theme.setup(options({
		on_colors = function(c)
			c.background = '#000000'
		end,
	}))
	eq(colors.background, '#000000')
	eq(groups.Normal.bg, '#000000')
	-- the module's cached table is untouched
	eq(require('kasumi.colors').background, cached)
end

T['on_highlights override takes effect'] = function()
	local _, groups = theme.setup(options({
		on_highlights = function(hl, c)
			hl.Normal = { fg = c.rose }
			hl.MyGroup = { bold = true }
		end,
	}))
	eq(groups.Normal, { fg = require('kasumi.colors').rose })
	eq(groups.MyGroup, { bold = true })
end

T['bad option types raise'] = function()
	for _, bad in ipairs({
		{ transparent = 'yes' },
		{ on_colors = 1 },
		{ on_highlights = 'nope' },
	}) do
		eq(pcall(options, bad), false, vim.inspect(bad))
	end
	eq(pcall(options, 'nope'), false)
end

T['transparent drops the Normal background'] = function()
	local _, groups = theme.setup(options({ transparent = true }))
	eq(groups.Normal.bg, 'NONE')
end

return T
