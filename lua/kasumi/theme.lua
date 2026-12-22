local config = require('kasumi.config')
local groups = require('kasumi.groups')

local M = {}

---Build the colors and highlight groups for `options`. Pure: nothing is
---applied and the cached `kasumi.colors` table is never mutated.
---@param options? kasumi.Config defaults when omitted
---@return kasumi.Colors colors
---@return table<string, vim.api.keyset.highlight> groups
function M.setup(options)
	options = options or config.defaults
	local colors = vim.deepcopy(require('kasumi.colors'))
	options.on_colors(colors)
	local hl = groups.get(colors, options)
	options.on_highlights(hl, colors)
	return colors, hl
end

return M
