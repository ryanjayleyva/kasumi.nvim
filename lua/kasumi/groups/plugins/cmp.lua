-- nvim-cmp highlight groups
local M = {}

-- Kinds use the syntax colors, so they look the same in the menu and in code
local function get_kind_colors(c)
	return {
		Text = c.foreground_muted,
		Method = c.aqua,
		Function = c.aqua,
		Constructor = c.mist,
		Field = c.cream,
		Variable = c.foreground,
		Class = c.mist,
		Interface = c.mist,
		Module = c.cream,
		Property = c.cream,
		Unit = c.peach,
		Value = c.peach,
		Enum = c.mist,
		Keyword = c.mauve,
		Snippet = c.jade,
		Color = c.blush,
		File = c.sage,
		Reference = c.lavender,
		Folder = c.sage,
		EnumMember = c.peach,
		Constant = c.peach,
		Struct = c.mist,
		Event = c.rose,
		Operator = c.blush,
		TypeParameter = c.mist,
	}
end

function M.get(c)
	local groups = {
		-- The defaults inherit Pmenu, which leaves matched characters unmarked
		CmpItemAbbrMatch = { fg = c.aqua, bold = true },
		CmpItemAbbrMatchFuzzy = { fg = c.aqua },
		CmpItemAbbrDeprecated = { fg = c.foreground_muted, strikethrough = true },
		CmpItemMenu = { fg = c.foreground_muted, italic = true },
	}

	for kind, color in pairs(get_kind_colors(c)) do
		local group_name = 'CmpItemKind' .. kind
		groups[group_name] = { fg = color }
		groups[group_name .. 'Icon'] = { link = group_name }
	end

	return groups
end

return M
