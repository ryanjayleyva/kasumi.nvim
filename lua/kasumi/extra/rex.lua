-- Rex: the Ghostty theme body under a Rex header, since Rex reads the same format
local shared = require('kasumi.extra.util')
local ghostty = require('kasumi.extra.ghostty')['extras/ghostty/kasumi']

-- Everything from the first palette line on is identical to the Ghostty theme
local body = ghostty:match('palette = .*$')

local header = {
	'# Rex colors for kasumi.nvim',
	'# ' .. shared.generated_note,
	'# Import this file in Rex to use kasumi.',
	'# Same format as the Ghostty theme, which is at extras/ghostty/kasumi.',
	'',
}

return {
	['extras/rex/kasumi'] = table.concat(header, '\n') .. '\n' .. body,
}
