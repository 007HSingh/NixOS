return {
	"folke/zen-mode.nvim",
	cmd = "ZenMode",
	dependencies = { "folke/twilight.nvim" },
	config = function()
		require("zen-mode").setup({
			window = {
				backdrop = 0.92,
				width = 90,
				height = 1,
				options = {
					signcolumn = "no",
					number = false,
					relativenumber = false,
					cursorline = false,
					foldcolumn = "0",
				},
			},
			plugins = {
				options = { enabled = true, ruler = false, showcmd = false },
				twilight = { enabled = true },
				gitsigns = { enabled = false },
				tmux = { enabled = false },
			},
		})
	end,
}
