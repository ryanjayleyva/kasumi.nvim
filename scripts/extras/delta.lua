-- delta: a gitconfig that sets up delta as the git pager, in kasumi colors
local shared = require('extras.shared')
local palette = shared.palette

-- Every color is a palette color, so delta matches the git, Neovim and
-- terminal extras. Roles follow extras/git: sage is added, rose is removed,
-- mauve is hunks, peach is commits, lavender is files and functions, and muted
-- is metadata.
--
-- A changed line keeps its syntax colors on a subtle background, and the words
-- that changed within it sit on the selection background, so the palette's two
-- neutral backgrounds mark the line and the change. The line number columns
-- carry the added or removed color. Code is highlighted with the ansi syntax
-- theme, which uses the terminal's 16 colors, so it follows the kasumi theme
-- of your terminal and needs no theme file.
--
-- A style is a string of delta style words. Quoting the whole value keeps the
-- # of a hex from starting a comment in a git config.
local function syntax_on(hex)
	return 'syntax ' .. hex
end

local sections = {
	{
		'core',
		{
			{ 'pager', 'delta' },
		},
	},
	{
		'interactive',
		{
			{ 'diffFilter', 'delta --color-only' },
		},
	},
	{
		'delta',
		{
			{ 'syntax-theme', 'ansi' },
			{ 'navigate', 'true' },
			{ 'line-numbers', 'true' },

			{ 'minus-style', syntax_on(palette.background_subtle) },
			{ 'minus-non-emph-style', syntax_on(palette.background_subtle) },
			{ 'minus-emph-style', syntax_on(palette.background_selection) },
			{
				'minus-empty-line-marker-style',
				syntax_on(palette.background_subtle),
			},
			{ 'line-numbers-minus-style', palette.rose },

			{ 'plus-style', syntax_on(palette.background_subtle) },
			{ 'plus-non-emph-style', syntax_on(palette.background_subtle) },
			{ 'plus-emph-style', syntax_on(palette.background_selection) },
			{
				'plus-empty-line-marker-style',
				syntax_on(palette.background_subtle),
			},
			{ 'line-numbers-plus-style', palette.sage },

			{ 'line-numbers-zero-style', palette.foreground_muted },
			{ 'line-numbers-left-style', palette.border },
			{ 'line-numbers-right-style', palette.border },

			{ 'commit-decoration-style', palette.peach },
			{ 'commit-style', palette.peach },
			{ 'file-style', palette.lavender },
			{ 'file-decoration-style', palette.border .. ' ul' },
			{ 'hunk-header-style', 'file line-number syntax' },
			{ 'hunk-header-file-style', palette.lavender },
			{ 'hunk-header-line-number-style', palette.mauve },
			{
				'hunk-header-decoration-style',
				palette.border .. ' box',
			},
		},
	},
}

local function build_gitconfig()
	local lines = {
		'# delta colors for kasumi.nvim',
		'# Include this file from ~/.gitconfig:',
		'#   [include]',
		'#       path = ~/.config/delta/kasumi.gitconfig',
		'# Colors are exact hex, so they need a truecolor terminal',
		'# ' .. shared.generated_note,
	}

	for _, section in ipairs(sections) do
		table.insert(lines, '')
		table.insert(lines, ('[%s]'):format(section[1]))
		for _, pair in ipairs(section[2]) do
			table.insert(lines, ('\t%s = "%s"'):format(pair[1], pair[2]))
		end
	end

	return shared.join_lines(lines)
end

return {
	['extras/delta/kasumi.gitconfig'] = build_gitconfig(),
}
