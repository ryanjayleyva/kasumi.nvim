-- zsh: eza colors and zsh-syntax-highlighting colors
local shared = require('kasumi.extra.util')
local colors = shared.colors

-- Every eza field this theme sets, in the order they are written. Each entry is
-- the key, its description from eza_colors(5), the color, and an optional style.
-- Roles follow the Neovim highlights so the terminal matches the editor:
-- peach numbers and constants, sage strings, aqua functions, mauve keywords,
-- blush operators, mist types, lavender special, rose errors and removed, muted
-- comments and punctuation. Jade is not used here because it is too saturated.
-- Not set, so eza keeps its defaults: ic, bO, ff and the SELinux fields
-- Sn, Su, Sr, St, Sl.
local eza_fields = {
	-- Permission bits: read is peach, write is rose, execute is sage
	{ 'ur', 'User-read permission bit', colors.peach },
	{ 'uw', 'User-write permission bit', colors.rose },
	{ 'ux', 'User-execute permission bit for regular files', colors.sage },
	{ 'ue', 'User-execute permission bit for other file kinds', colors.sage },
	{ 'gr', 'Group-read permission bit', colors.peach },
	{ 'gw', 'Group-write permission bit', colors.rose },
	{ 'gx', 'Group-execute permission bit', colors.sage },
	{ 'tr', 'Others-read permission bit', colors.peach },
	{ 'tw', 'Others-write permission bit', colors.rose },
	{ 'tx', 'Others-execute permission bit', colors.sage },
	{ 'su', 'Setuid, setgid and sticky bits for files', colors.mauve },
	{
		'sf',
		'Setuid, setgid and sticky bits for other file kinds',
		colors.mauve,
	},
	{ 'oc', 'Permissions displayed as octal', colors.foreground_soft },
	{ 'xa', 'Extended attribute indicator', colors.foreground_muted },

	-- File size, the number sets nb, nk, nm, ng and nt, the unit sets ub, uk, um, ug and ut
	{ 'sn', 'Numbers of a file size', colors.peach },
	{ 'sb', 'Units of a file size', colors.foreground_soft },
	{ 'df', "A device's major ID", colors.foreground_soft },
	{ 'ds', "A device's minor ID", colors.foreground_soft },

	-- Owner, group and link count
	{ 'uu', 'A user that is you', colors.mauve },
	{ 'uR', 'A user that is root', colors.rose },
	{ 'un', 'A user that is someone else', colors.foreground_soft },
	{ 'gu', 'A group that you belong to', colors.mauve },
	{ 'gR', 'A group related to root', colors.rose },
	{ 'gn', 'A group you are not a member of', colors.foreground_soft },
	{ 'lc', 'Number of hard links', colors.foreground_soft },
	{
		'lm',
		'Number of hard links for a regular file with at least two',
		colors.peach,
	},

	-- Git: new is lavender, modified is aqua, deleted is rose. Jade is left out because
	-- it is the most saturated color and looks off next to the rest
	{ 'ga', 'New flag in Git', colors.lavender },
	{ 'gm', 'Modified flag in Git', colors.aqua },
	{ 'gd', 'Deleted flag in Git', colors.rose },
	{ 'gv', 'Renamed flag in Git', colors.mauve },
	{ 'gt', 'Modified metadata flag in Git', colors.mist },
	{ 'gi', 'Ignored flag in Git', colors.foreground_muted },
	{ 'gc', 'Conflicted flag in Git', colors.peach },
	{ 'Gm', 'Main branch of repo', colors.aqua },
	{ 'Go', 'Other branch of repo', colors.mauve },
	{ 'Gc', 'Clean branch of repo', colors.lavender },
	{ 'Gd', 'Dirty branch of repo', colors.peach },

	-- Table chrome
	{
		'xx',
		'Punctuation, including many background UI elements',
		colors.foreground_muted,
	},
	{ 'hd', 'Header row of a table', colors.foreground_soft, '4' },
	{ 'da', "A file's date", colors.foreground_soft },
	{ 'in', "A file's inode number", colors.foreground_soft },
	{ 'bl', "A file's number of blocks", colors.foreground_soft },

	-- File kinds
	{ 'di', 'Directories', colors.lavender },
	{ 'ex', 'Executable files', colors.aqua },
	{ 'fi', 'Regular files', colors.foreground },
	{ 'ln', 'Symlinks', colors.mist },
	{ 'lp', 'Path of a symlink', colors.lavender },
	{ 'or', 'Symlinks with no target', colors.rose },
	{ 'cc', 'Escaped character in a filename', colors.lavender },
	{ 'pi', 'Named pipes', colors.lavender },
	{ 'so', 'Sockets', colors.lavender },
	{ 'bd', 'Block devices', colors.lavender },
	{ 'cd', 'Character devices', colors.lavender },
	{ 'sp', 'Special files', colors.lavender },
	{ 'mp', 'Mount point', colors.mist },

	-- Regular files by type
	{ 'sc', 'Source code', colors.foreground },
	{ 'bu', 'Files used to build a project, like a Makefile', colors.rose_light },
	{ 'do', 'Documents, like office suite documents or PDFs', colors.cream },
	{ 'im', 'Images', colors.mauve },
	{ 'vi', 'Videos', colors.mauve },
	{ 'mu', 'Lossy music', colors.mauve },
	{ 'lo', 'Lossless music', colors.mauve },
	{ 'cr', 'Cryptography files, like a key or certificate', colors.rose },
	{ 'co', 'Compressed files', colors.blush },
	{
		'tm',
		"Temporary files, like a text editor's backup",
		colors.foreground_muted,
	},
	{
		'cm',
		'Compilation artifacts, like a Java class file',
		colors.foreground_muted,
	},
}

-- '#dbbfaf' to the truecolor escape eza reads: 38;2;219;191;175
local function truecolor_escape(hex)
	local red = tonumber(hex:sub(2, 3), 16)
	local green = tonumber(hex:sub(4, 5), 16)
	local blue = tonumber(hex:sub(6, 7), 16)
	return ('38;2;%d;%d;%d'):format(red, green, blue)
end

local function build_eza_colors()
	local lines = {
		'# eza colors for kasumi.nvim',
		'# Source this file from ~/.zshrc, then run: source ~/.zshrc',
		'# ' .. shared.generated_note,
		'',
		"# Fields left out keep eza's defaults, which follow the terminal palette",
		'',
	}

	for _, field in ipairs(eza_fields) do
		local key, description = field[1], field[2]
		table.insert(lines, ('# %s = %s'):format(key, description))
	end

	vim.list_extend(lines, { '', 'export EZA_COLORS="\\' })
	for index, field in ipairs(eza_fields) do
		local key, hex, style = field[1], field[3], field[4]
		local is_last = index == #eza_fields
		-- Every entry but the last continues the line with a ':' and a '\'
		local ending = is_last and '"' or ':\\'
		-- A style like underline (4) goes before the color
		local prefix = style and (style .. ';') or ''
		table.insert(lines, key .. '=' .. prefix .. truecolor_escape(hex) .. ending)
	end

	return shared.join_lines(lines)
end

-- Short names the highlight styles use below
local syntax_colors = {
	{ 'foreground', colors.foreground },
	{ 'muted', colors.foreground_muted },
	{ 'rose', colors.rose },
	{ 'sage', colors.sage },
	{ 'blush', colors.blush },
	{ 'aqua', colors.aqua },
	{ 'mauve', colors.mauve },
	{ 'peach', colors.peach },
	{ 'lavender', colors.lavender },
}

-- Highlight styles, grouped as they are written. A blank line separates each
-- section, and each entry is a color followed by the styles that use it.
local syntax_sections = {
	{
		{ 'foreground', 'default' },
		{ 'rose', 'unknown-token', 'bracket-error' },
		{ 'muted', 'comment', italic = true },
	},
	{
		{ 'mauve', 'reserved-word' },
		{
			'aqua',
			'command',
			'precommand',
			'alias',
			'suffix-alias',
			'global-alias',
			'function',
			'hashed-command',
			'arg0',
		},
		{ 'aqua', 'builtin', italic = true },
	},
	{
		{
			'blush',
			'commandseparator',
			'redirection',
			'globbing',
			'history-expansion',
			'back-quoted-argument',
			'back-quoted-argument-delimiter',
			'path_pathseparator',
			'path_prefix_pathseparator',
		},
	},
	{
		{
			'lavender',
			'path',
			'path_prefix',
			'autodirectory',
			'single-hyphen-option',
			'double-hyphen-option',
			'assign',
			'named-fd',
			'rc-quote',
			'dollar-double-quoted-argument',
			'back-double-quoted-argument',
			'back-dollar-quoted-argument',
		},
	},
	{
		{
			'sage',
			'single-quoted-argument',
			'double-quoted-argument',
			'dollar-quoted-argument',
		},
	},
	{
		{ 'peach', 'numeric-fd' },
	},
}

local function build_syntax_highlighting()
	local lines = {
		'# kasumi.nvim colors for zsh-syntax-highlighting and zsh-autosuggestions',
		'# Source this file after the plugins in ~/.zshrc, then run: source ~/.zshrc',
		'# ' .. shared.generated_note,
		'',
		'# Exact hex colors, with the nearest color as a fallback without truecolor',
		'[[ $COLORTERM == (truecolor|24bit) ]] || zmodload zsh/nearcolor 2>/dev/null',
		'',
		'typeset -A _kasumi=(',
	}

	for _, color in ipairs(syntax_colors) do
		table.insert(lines, ("\t%-10s '%s'"):format(color[1], color[2]))
	end

	vim.list_extend(lines, {
		')',
		'',
		'ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=${_kasumi[muted]}"',
		'',
		'typeset -gA ZSH_HIGHLIGHT_STYLES',
		'ZSH_HIGHLIGHT_STYLES+=(',
	})

	for section_index, section in ipairs(syntax_sections) do
		if section_index > 1 then
			table.insert(lines, '')
		end
		for _, entry in ipairs(section) do
			local color = entry[1]
			local modifier = entry.italic and ',italic' or ''
			for style_index = 2, #entry do
				table.insert(
					lines,
					('\t%-30s "fg=${_kasumi[%s]}%s"'):format(
						entry[style_index],
						color,
						modifier
					)
				)
			end
		end
	end

	vim.list_extend(lines, { ')', '', 'unset _kasumi' })
	return shared.join_lines(lines)
end

-- Short names the powerlevel10k settings use below
local p10k_colors = {
	{ 'foreground', colors.foreground },
	{ 'muted', colors.foreground_muted },
	{ 'rose', colors.rose },
	{ 'sage', colors.sage },
	{ 'aqua', colors.aqua },
	{ 'mauve', colors.mauve },
	{ 'peach', colors.peach },
	{ 'lavender', colors.lavender },
}

-- Each entry is a color followed by the powerlevel10k variables that use it.
-- A blank line separates each section. Braces like {VIINS,VICMD} are expanded
-- by zsh, so one line sets every vi mode.
local p10k_sections = {
	{
		{
			'sage',
			'PROMPT_CHAR_OK_{VIINS,VICMD,VIVIS,VIOWR}_FOREGROUND',
		},
		{
			'rose',
			'PROMPT_CHAR_ERROR_{VIINS,VICMD,VIVIS,VIOWR}_FOREGROUND',
		},
	},
	{
		{ 'lavender', 'DIR_FOREGROUND', 'DIR_ANCHOR_FOREGROUND' },
		{ 'muted', 'DIR_SHORTENED_FOREGROUND' },
	},
	{
		{ 'sage', 'VCS_CLEAN_FOREGROUND' },
		{ 'lavender', 'VCS_UNTRACKED_FOREGROUND' },
		{ 'aqua', 'VCS_MODIFIED_FOREGROUND' },
		{ 'rose', 'VCS_CONFLICTED_FOREGROUND' },
	},
	{
		{ 'sage', 'STATUS_OK_FOREGROUND', 'STATUS_OK_PIPE_FOREGROUND' },
		{
			'rose',
			'STATUS_ERROR_FOREGROUND',
			'STATUS_ERROR_SIGNAL_FOREGROUND',
			'STATUS_ERROR_PIPE_FOREGROUND',
		},
		{ 'peach', 'COMMAND_EXECUTION_TIME_FOREGROUND' },
		{ 'rose', 'BACKGROUND_JOBS_FOREGROUND' },
		{ 'muted', 'TIME_FOREGROUND' },
	},
	-- The default ~/.p10k.zsh sets a color for every context state, so each
	-- one is listed here, otherwise root and ssh keep the terminal palette
	{
		{ 'foreground', 'CONTEXT_FOREGROUND' },
		{ 'rose', 'CONTEXT_ROOT_FOREGROUND' },
		{ 'mauve', 'CONTEXT_REMOTE_FOREGROUND' },
		{ 'peach', 'CONTEXT_REMOTE_SUDO_FOREGROUND' },
	},
}

local function build_p10k()
	local lines = {
		'# kasumi.nvim colors for powerlevel10k',
		'# Source this file after ~/.p10k.zsh in ~/.zshrc, then run: source ~/.zshrc',
		'# ' .. shared.generated_note,
		'',
		'# p10k.zsh uses ANSI indexes 0-15, which follow the terminal palette, so override with exact hex',
		'',
		'# The git segment is the exception. The default ~/.p10k.zsh draws it with',
		'# my_git_formatter, which hardcodes its own colors, so the VCS lines below do not',
		'# change it. To match, replace the colors in the first block of my_git_formatter',
		'# in ~/.p10k.zsh, the one commented "green foreground", with:',
		"#   local clean='%F{"
			.. colors.sage
			.. "}' modified='%F{"
			.. colors.aqua
			.. "}'",
		"#   local untracked='%F{"
			.. colors.lavender
			.. "}' conflicted='%F{"
			.. colors.rose
			.. "}'",
		'',
		'# Exact hex colors, with the nearest color as a fallback without truecolor',
		'[[ $COLORTERM == (truecolor|24bit) ]] || zmodload zsh/nearcolor 2>/dev/null',
		'',
		'() {',
	}

	-- Anonymous function so these locals do not leak into the shell
	local names = {}
	for _, color in ipairs(p10k_colors) do
		table.insert(names, ("%s='%s'"):format(color[1], color[2]))
	end
	table.insert(lines, '\tlocal ' .. table.concat(names, ' '))

	for _, section in ipairs(p10k_sections) do
		table.insert(lines, '')
		for _, entry in ipairs(section) do
			for variable_index = 2, #entry do
				table.insert(
					lines,
					('\ttypeset -g POWERLEVEL9K_%s=$%s'):format(
						entry[variable_index],
						entry[1]
					)
				)
			end
		end
	end

	table.insert(lines, '}')
	return shared.join_lines(lines)
end

return {
	['extras/zsh/kasumi-eza.zsh'] = build_eza_colors(),
	['extras/zsh/kasumi-p10k.zsh'] = build_p10k(),
	['extras/zsh/kasumi-syntax.zsh'] = build_syntax_highlighting(),
}
