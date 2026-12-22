-- Syntax and Treesitter highlight groups
local M = {}

function M.get(c)
	return {
		-- Vim syntax groups. Most Treesitter captures link to these, so they
		-- set the color for most code
		Comment = { fg = c.foreground_muted, italic = true },
		SpecialComment = { fg = c.lavender, italic = true },
		Todo = { fg = c.background, bg = c.peach, bold = true },

		Constant = { fg = c.peach },
		String = { fg = c.sage },
		Character = { fg = c.sage },
		Number = { fg = c.peach },
		Boolean = { fg = c.peach },
		Float = { fg = c.peach },

		Identifier = { fg = c.foreground },
		Function = { fg = c.aqua },

		Statement = { fg = c.mauve },
		Conditional = { fg = c.mauve },
		Repeat = { fg = c.mauve },
		Label = { fg = c.mauve },
		Keyword = { fg = c.mauve },
		Exception = { fg = c.mauve },
		Operator = { fg = c.blush },

		PreProc = { fg = c.jade },
		Include = { fg = c.jade },
		Define = { fg = c.jade },
		Macro = { fg = c.jade },
		PreCondit = { fg = c.jade },

		Type = { fg = c.mist },
		StorageClass = { fg = c.mist },
		Structure = { fg = c.mist },
		Typedef = { fg = c.mist },

		Special = { fg = c.lavender },
		SpecialChar = { fg = c.lavender },
		Tag = { fg = c.rose },
		Delimiter = { fg = c.foreground_muted },
		Debug = { fg = c.rose },

		Underlined = { fg = c.aqua, underline = true },
		Error = { fg = c.rose },
		Ignore = { fg = c.foreground_muted },

		Added = { fg = c.jade },
		Changed = { fg = c.aqua },
		Removed = { fg = c.rose },

		-- Treesitter captures that differ from their Vim group
		['@variable'] = { fg = c.foreground },
		['@variable.parameter'] = { fg = c.lavender },
		['@variable.builtin'] = { fg = c.rose },
		['@property'] = { fg = c.cream },
		['@module'] = { fg = c.cream },
		['@constructor'] = { fg = c.mist },
		['@attribute'] = { fg = c.jade },

		['@function.builtin'] = { fg = c.aqua, italic = true },
		['@constant.builtin'] = { fg = c.peach, italic = true },
		['@type.builtin'] = { fg = c.mist, italic = true },
		['@string.escape'] = { fg = c.lavender },
		['@string.regexp'] = { fg = c.blush },
		['@string.special.url'] = { fg = c.aqua, underline = true },

		['@tag'] = { fg = c.rose },
		['@tag.attribute'] = { fg = c.cream },
		['@tag.delimiter'] = { fg = c.foreground_muted },
		['@punctuation.delimiter'] = { fg = c.foreground_muted },
		['@punctuation.bracket'] = { fg = c.foreground_muted },
		['@punctuation.special'] = { fg = c.blush },

		['@comment.error'] = { fg = c.background, bg = c.rose, bold = true },
		['@comment.warning'] = { fg = c.background, bg = c.peach, bold = true },
		['@comment.todo'] = { link = 'Todo' },
		['@comment.note'] = { fg = c.background, bg = c.aqua, bold = true },

		-- Markup (Markdown, help files, ...)
		['@markup.heading'] = { fg = c.rose, bold = true },
		['@markup.strong'] = { bold = true },
		['@markup.italic'] = { italic = true },
		['@markup.strikethrough'] = { strikethrough = true },
		['@markup.underline'] = { underline = true },
		['@markup.link'] = { fg = c.aqua },
		['@markup.link.url'] = { fg = c.aqua, underline = true },
		['@markup.raw'] = { fg = c.sage },
		['@markup.list'] = { fg = c.blush },

		-- Diff
		['@diff.plus'] = { link = 'Added' },
		['@diff.minus'] = { link = 'Removed' },
		['@diff.delta'] = { link = 'Changed' },

		-- LSP semantic tokens draw above Treesitter. Without this link, builtins
		-- such as this and self would take the plain variable color
		['@lsp.typemod.variable.defaultLibrary'] = { link = '@variable.builtin' },
	}
end

return M
