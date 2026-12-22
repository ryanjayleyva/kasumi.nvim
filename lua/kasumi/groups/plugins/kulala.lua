-- kulala.nvim highlight groups
local M = {}

function M.get(c)
	-- HTTP method colors in the OpenAPI panel, replacing the fixed Swagger colors
	return {
		KulalaOpenAPIMethodGet = { fg = c.aqua, bold = true },
		KulalaOpenAPIMethodPost = { fg = c.jade, bold = true },
		KulalaOpenAPIMethodPut = { fg = c.peach, bold = true },
		KulalaOpenAPIMethodDelete = { fg = c.rose, bold = true },
		KulalaOpenAPIMethodPatch = { fg = c.sage, bold = true },
		KulalaOpenAPIMethodHead = { fg = c.mauve, bold = true },
		KulalaOpenAPIMethodOptions = { fg = c.lavender, bold = true },
	}
end

return M
