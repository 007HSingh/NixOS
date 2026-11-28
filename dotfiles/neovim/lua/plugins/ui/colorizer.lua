return {
	"NvChad/nvim-colorizer.lua",
	event = "BufReadPost",
	config = function()
		require("colorizer").setup({ "*" }, {
			RGB = true,
			RRGGBB = true,
			names = false,
			css = true,
		})
	end,
}
