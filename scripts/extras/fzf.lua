-- fzf: FZF_DEFAULT_OPTS colors in kasumi colors
local shared = require('extras.shared')
local palette = shared.palette

-- Every color is a palette color. Roles follow the Telescope highlights so the
-- picker looks the same in the shell and in Neovim: aqua marks the matched
-- characters, rose is the prompt, pointer and marker, and muted is the info
-- line. The selected line sits on the selection background, and the gutter
-- matches the background so it does not show.
local options = {
	'--highlight-line',
	'--info=inline-right',
	'--ansi',
	'--layout=reverse',
	'--border=none',
}

local colors = {
	{ 'bg+', palette.background_selection },
	{ 'bg', palette.background },
	{ 'border', palette.border },
	{ 'fg', palette.foreground },
	{ 'gutter', palette.background },
	{ 'header', palette.rose },
	{ 'hl+', palette.aqua },
	{ 'hl', palette.aqua },
	{ 'info', palette.foreground_muted },
	{ 'marker', palette.rose },
	{ 'pointer', palette.rose },
	{ 'prompt', palette.rose },
	{ 'query', palette.foreground, 'regular' },
	{ 'scrollbar', palette.background_selection },
	{ 'separator', palette.background_selection },
	{ 'spinner', palette.rose },
}

local function build_fzf()
	local lines = {
		'# fzf colors for kasumi.nvim',
		'# Source this file from ~/.zshrc, then run: source ~/.zshrc',
		'# Colors are exact hex, so they need a truecolor terminal',
		'# ' .. shared.generated_note,
		'',
		'export FZF_DEFAULT_OPTS="$FZF_DEFAULT_OPTS \\',
	}

	for _, option in ipairs(options) do
		table.insert(lines, ('  %s \\'):format(option))
	end
	for _, color in ipairs(colors) do
		local suffix = color[3] and (':' .. color[3]) or ''
		table.insert(
			lines,
			('  --color=%s:%s%s \\'):format(color[1], color[2], suffix)
		)
	end
	table.insert(lines, '"')

	return shared.join_lines(lines)
end

return {
	['extras/fzf/kasumi.zsh'] = build_fzf(),
}
