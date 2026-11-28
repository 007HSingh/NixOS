return {
	"j-hui/fidget.nvim",
	event = "LspAttach",
	opts = {
		progress = {
			display = {
				render_limit = 4,
				done_ttl = 2,
				done_icon = "✓",
				progress_icon = { pattern = "dots", period = 1 },
			},
		},
		notification = {
			window = { winblend = 0, border = "none" },
		},
	},
}
