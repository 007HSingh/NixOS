return {
	"RRethy/vim-illuminate",
	event = "BufReadPost",
	config = function()
		require("illuminate").configure({
			providers = { "lsp", "treesitter", "regex" },
			delay = 200,
			under_cursor = true,
			large_file_cutoff = 2000,
		})
	end,
}
