---@class kasumi.Colors
---@field black string
---@field rose string
---@field sage string
---@field blush string
---@field aqua string
---@field mauve string
---@field jade string
---@field grey string
---@field charcoal string
---@field rose_light string
---@field cream string
---@field peach string
---@field mist string
---@field lavender string
---@field sage_light string
---@field silver string
---@field background string
---@field background_panel string statusline and sidebars
---@field background_popup string floating windows and menus
---@field background_subtle string
---@field background_selection string
---@field foreground string
---@field foreground_soft string inlay hints and code lens
---@field foreground_muted string comments and inactive text
---@field border string
---@field terminal string[] the 16 ANSI colors, entry n is terminal color n - 1
local M = {
	-- The 16 terminal colors
	black = '#040406',
	rose = '#dbaeaf',
	sage = '#babca7',
	blush = '#dcb2ac',
	aqua = '#9cbeba',
	mauve = '#ccb6bf',
	jade = '#75a894',
	grey = '#818783',
	charcoal = '#1e1d24',
	rose_light = '#d7bebd',
	cream = '#dbd4c9',
	peach = '#dbbfaf',
	mist = '#b3c2c9',
	lavender = '#cac1c7',
	sage_light = '#b5c4b8',
	silver = '#d3cdca',
}

-- Editor roles. The popup, panel and selection backgrounds are shades of the
-- editor background, and foreground_soft is a quarter of the way from grey to
-- silver
M.background = '#181818'
M.background_panel = '#121212'
M.background_popup = '#1d1d1d'
M.background_subtle = M.charcoal
M.background_selection = '#2c2c2c'
M.foreground = M.silver
M.foreground_soft = '#969995'
M.foreground_muted = M.grey
M.border = M.charcoal

-- ANSI order is the order of this list, and the only place it is written
M.terminal = {}
for index, name in ipairs({
	'black',
	'rose',
	'sage',
	'blush',
	'aqua',
	'mauve',
	'jade',
	'grey',
	'charcoal',
	'rose_light',
	'cream',
	'peach',
	'mist',
	'lavender',
	'sage_light',
	'silver',
}) do
	M.terminal[index] = M[name]
end

return M
