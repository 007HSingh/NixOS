return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	opts = {
		formatters = {
			google_java_format = { command = "google-java-format", args = { "--aosp", "-" }, stdin = true },
			kdlfmt = { command = "kdlfmt", args = { "format", "-" }, stdin = true },
			shfmt = { prepend_args = { "-i", "2" } },
		},
		formatters_by_ft = {
			lua = { "stylua" },
			python = { "ruff_format" },
			javascript = { "prettier" },
			typescript = { "prettier" },
			json = { "prettier" },
			yaml = { "prettier" },
			markdown = { "prettier" },
			nix = { "nixfmt" },
			rust = { "rustfmt" },
			sh = { "shfmt" },
			bash = { "shfmt" },
			kdl = { "kdlfmt" },
			java = { "google_java_format" },
			toml = { "taplo" },
		},
	},
}
