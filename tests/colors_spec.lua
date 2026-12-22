local colors = require('kasumi.colors')
local eq = MiniTest.expect.equality

local T = MiniTest.new_set()

-- WCAG relative luminance of a #rrggbb color
local function luminance(hex)
	local lum = 0
	for i, weight in ipairs({ 0.2126, 0.7152, 0.0722 }) do
		local c = tonumber(hex:sub(2 * i, 2 * i + 1), 16) / 255
		c = c <= 0.03928 and c / 12.92 or ((c + 0.055) / 1.055) ^ 2.4
		lum = lum + weight * c
	end
	return lum
end

T['every color is #rrggbb'] = function()
	for name, value in pairs(colors) do
		if name ~= 'terminal' then
			eq(
				type(value) == 'string' and value:match('^#%x%x%x%x%x%x$') ~= nil,
				true,
				name .. ' = ' .. vim.inspect(value)
			)
		end
	end
end

T['terminal list has 16 valid entries'] = function()
	eq(#colors.terminal, 16)
	for i, value in ipairs(colors.terminal) do
		eq(value:match('^#%x%x%x%x%x%x$') ~= nil, true, 'terminal ' .. i)
	end
end

T['foreground on background meets WCAG AA (4.5:1)'] = function()
	local a, b = luminance(colors.foreground), luminance(colors.background)
	local ratio = (math.max(a, b) + 0.05) / (math.min(a, b) + 0.05)
	eq(ratio >= 4.5, true, ('contrast ratio %.2f'):format(ratio))
end

return T
