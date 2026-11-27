-- Colorscheme
vim.pack.add({
	"https://github.com/scottmckendry/cyberdream.nvim",
})

require("cyberdream").setup({
	transparent = true,
})

vim.cmd.colorscheme("cyberdream")
-- Tabs
require("bufferline").setup()

-- Statusbar
require("lualine").setup({
	sections = {
		lualine_c = { { "filename", symbols = { modified = " ●", readonly = " ", unnamed = "[No Name]" } } },
	},
})

