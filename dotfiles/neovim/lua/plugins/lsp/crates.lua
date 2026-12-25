return {
	"saecki/crates.nvim",
	event = { "BufRead Cargo.toml" },
	opts = {
		-- Expose versions and features through LSP, so completion, hover and
		-- code actions use your existing keymaps.
		lsp = {
			enabled = true,
			actions = true,
			completion = true,
			hover = true,
		},
	},
}
