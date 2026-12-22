-- git: color settings to paste into ~/.gitconfig
local shared = require('kasumi.extra.util')
local colors = shared.colors

-- git only knows the 16 terminal color names, which follow the terminal palette
-- and cannot reach lavender or peach exactly, so every color is a quoted hex.
-- The quotes are needed because # starts a comment in a git config.
--
-- Roles match the other terminal extras: sage is added or clean, aqua is
-- modified and remote, lavender is untracked and local, rose is removed and
-- conflicted, peach is commits and tags, mauve is hunks and upstream, and
-- muted is metadata. Jade is left out because it is too saturated next to the
-- rest, as in the eza and powerlevel10k extras.
--
-- Each section is a name followed by its { key, value } pairs. A value is a hex
-- or, for the whitespace error, a foreground and background pair.
local sections = {
	{
		'color "status"',
		{
			{ 'header', colors.foreground_muted },
			{ 'added', colors.sage },
			{ 'updated', colors.sage },
			{ 'changed', colors.aqua },
			{ 'untracked', colors.lavender },
			{ 'branch', colors.lavender },
			{ 'nobranch', colors.rose },
			{ 'unmerged', colors.rose },
		},
	},
	{
		'color "branch"',
		{
			{ 'current', colors.sage },
			{ 'local', colors.lavender },
			{ 'remote', colors.aqua },
			{ 'upstream', colors.mauve },
			{ 'plain', colors.cream },
		},
	},
	{
		'color "diff"',
		{
			{ 'meta', colors.foreground_muted },
			{ 'frag', colors.mauve },
			{ 'func', colors.lavender },
			{ 'old', colors.rose },
			{ 'new', colors.sage },
			{ 'commit', colors.peach },
			-- Dark text on a rose block, as the Neovim inline diff does
			{ 'whitespace', colors.background .. '" "' .. colors.rose },
		},
	},
	{
		'color "decorate"',
		{
			{ 'HEAD', colors.sage },
			{ 'branch', colors.lavender },
			{ 'remoteBranch', colors.aqua },
			{ 'tag', colors.peach },
			{ 'stash', colors.mauve },
			{ 'grafted', colors.foreground_muted },
		},
	},
}

local function build_gitconfig()
	local lines = {
		'# git colors for kasumi.nvim',
		'# Copy these sections into ~/.gitconfig, or into ~/.config/git/config',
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
	['extras/git/.gitconfig'] = build_gitconfig(),
}
