return {
	{
		"darianmorat/gruvdark.nvim",
		lazy = false,
		priority = 1000,
		opts = {},
	},
	{
		"catppuccin/nvim",
		name = "catppuccin",
		config = function()
			require("catppuccin").setup({
				flavor = "latte",
			})
		end,
		priority = 1000,
	},
	{
		"f-person/auto-dark-mode.nvim",
		opts = {
			set_dark_mode = function()
				vim.cmd("colorscheme gruvdark")
			end,
			set_light_mode = function()
				vim.cmd("colorscheme catppuccin")
			end,
		},
	},
}
