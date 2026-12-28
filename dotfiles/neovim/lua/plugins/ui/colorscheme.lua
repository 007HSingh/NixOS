return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		lazy = false,
		priority = 1000,
		opts = {
			flavour = "mocha",
			term_colors = true,
			transparent_background = false,
			styles = {
				comments = { "italic" },
				conditionals = { "italic" },
				keywords = { "italic" },
				loops = { "italic" },
				booleans = { "italic" },
			},
			custom_highlights = function(colors)
				local highlights = {
					NvimTreeGitNewIcon = { fg = colors.green },
					NvimTreeGitDirtyIcon = { fg = colors.yellow },
					NvimTreeGitStagedIcon = { fg = colors.green },
					NvimTreeGitRenamedIcon = { fg = colors.blue },
					NvimTreeGitDeletedIcon = { fg = colors.red },
					NvimTreeGitMergeIcon = { fg = colors.peach },
				}
				-- Colour file names by Git status, but leave folder names alone.
				for kind, color in pairs({
					New = colors.green,
					Dirty = colors.yellow,
					Staged = colors.green,
					Renamed = colors.blue,
					Deleted = colors.red,
					Merge = colors.peach,
				}) do
					highlights["NvimTreeGitFile" .. kind .. "HL"] = { fg = color }
					highlights["NvimTreeGitFolder" .. kind .. "HL"] = { fg = colors.blue }
				end
				return highlights
			end,
			integrations = {
				-- UI / framework
				blink_cmp = true,
				nvimtree = true,
				telescope = { enabled = true },
				which_key = true,
				noice = true,
				notify = true,
				fidget = true,
				snacks = true,
				aerial = true,
				overseer = true,
				-- editing
				treesitter = true,
				treesitter_context = true,
				semantic_tokens = true,
				rainbow_delimiters = true,
				illuminate = { enabled = true, lsp = false },
				flash = true,
				render_markdown = true,
				markdown = true,
				-- diagnostics / lsp / git / debug / test
				native_lsp = { enabled = true, inlay_hints = { background = true } },
				trouble = true,
				gitsigns = true,
				neogit = true,
				diffview = true,
				dap = true,
				dap_ui = true,
				neotest = true,
				grug_far = true,
			},
		},
		config = function(_, opts)
			require("catppuccin").setup(opts)
			vim.cmd.colorscheme("catppuccin-mocha")
		end,
	},
}
