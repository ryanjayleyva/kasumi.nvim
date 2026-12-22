local M = {}

function M.check()
	local health = vim.health

	health.start('kasumi.nvim')

	if vim.fn.has('nvim-0.10') == 1 then
		health.ok('Neovim >= 0.10')
	else
		health.error('Neovim 0.10+ is required')
	end

	if vim.o.termguicolors then
		health.ok("'termguicolors' is set")
	else
		health.warn("'termguicolors' is off", 'kasumi sets it on :colorscheme')
	end

	if vim.g.colors_name == 'kasumi' then
		health.ok('colorscheme kasumi is active')
	else
		health.info('colorscheme kasumi is not active')
	end

	local ok, kasumi = pcall(require, 'kasumi')
	if not ok then
		health.error('could not load kasumi: ' .. tostring(kasumi))
		return
	end

	-- config.extend validates, theme.setup asserts that no group is defined twice
	local valid, err = pcall(function()
		require('kasumi.config').extend(kasumi.options)
	end)
	if valid then
		health.ok('config is valid')
	else
		health.error('config is invalid: ' .. tostring(err))
	end

	local built, result = pcall(require('kasumi.theme').setup, kasumi.options)
	if built then
		health.ok('highlight groups build without duplicates')
	else
		health.error('highlight groups failed: ' .. tostring(result))
	end

	local root = require('kasumi.extra.util').repo_root
	if vim.uv.fs_stat(root .. '/extras') then
		health.ok('extras found in ' .. root .. '/extras')
	else
		health.warn(
			'extras directory not found',
			'only a source checkout ships the terminal extras'
		)
	end
end

return M
