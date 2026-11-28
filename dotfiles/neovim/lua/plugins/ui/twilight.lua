return {
	"folke/twilight.nvim",
	cmd = { "Twilight", "TwilightEnable", "TwilightDisable" },
	config = function()
		require("twilight").setup({
			dimming = { alpha = 0.35, color = { "Normal", "#ffffff" } },
			context = 12,
			treesitter = true,
			expand = { "function", "method", "table", "if_statement", "for_statement", "while_statement" },
		})
	end,
}
