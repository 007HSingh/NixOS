return {
	"akinsho/toggleterm.nvim",
	version = "*",
	cmd = "ToggleTerm",
	config = function()
		require("toggleterm").setup({ open_mapping = [[<c-\>]], direction = "float" })
	end,
}
