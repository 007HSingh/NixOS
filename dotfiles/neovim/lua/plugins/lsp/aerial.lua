return {
	"stevearc/aerial.nvim",
	event = "LspAttach",
	cmd = { "AerialToggle", "AerialOpen", "AerialPrev", "AerialNext", "AerialNavToggle" },
	dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
	config = function()
		require("aerial").setup({
			attach_mode = "global",
			backends = { "lsp", "treesitter", "markdown", "asciidoc", "man" },
			show_guides = true,
			filter_kind = false,
			highlight_on_hover = true,
			autojump = true,
			close_automatic_events = { "unsupported" },
			layout = { max_width = { 40, 0.2 }, min_width = 20, default_direction = "prefer_right" },
		})
		require("telescope").load_extension("aerial")
	end,
}
