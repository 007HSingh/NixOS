return {
	"akinsho/bufferline.nvim",
	version = "*",
	event = "VeryLazy",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local highlights = {}
		local ok, mocha = pcall(require, "catppuccin.groups.integrations.bufferline")
		if ok then
			highlights = mocha.get()
		end
		require("bufferline").setup({
			options = {
				diagnostics = "nvim_lsp",
				offsets = {
					{ filetype = "NvimTree", text = "", separator = true },
				},
				show_close_icon = false,
				always_show_bufferline = false,
			},
			highlights = highlights,
		})
	end,
}
