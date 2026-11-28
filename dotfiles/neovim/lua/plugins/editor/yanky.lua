return {
	"gbprod/yanky.nvim",
	event = "VeryLazy",
	dependencies = { "nvim-lua/plenary.nvim" },
	keys = {
		{ "y", "<Plug>(YankyYank)", mode = { "n", "x" }, desc = "Yank" },
		{ "Y", "<Plug>(YankyYank)$", mode = "n", desc = "Yank to EOL" },
		{ "p", "<Plug>(YankyPutAfter)", mode = "n", desc = "Put after" },
		{ "P", "<Plug>(YankyPutBefore)", mode = "n", desc = "Put before" },
		{ "gp", "<Plug>(YankyGPutAfter)", mode = { "n", "x" }, desc = "gPut after" },
		{ "gP", "<Plug>(YankyGPutBefore)", mode = { "n", "x" }, desc = "gPut before" },
		{ "<C-p>", "<Plug>(YankyPreviousEntry)", desc = "Yank ring: previous" },
		{ "<C-n>", "<Plug>(YankyNextEntry)", desc = "Yank ring: next" },
	},
	config = function()
		require("yanky").setup({
			ring = { history_length = 100 },
			highlight = { on_put = true, on_yank = true, timer = 150 },
		})
	end,
}
