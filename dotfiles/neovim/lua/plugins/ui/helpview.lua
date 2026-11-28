return {
	"OXY2DEV/helpview.nvim",
	ft = "help",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	config = function()
		local ok, p = pcall(function()
			return require("catppuccin.palettes").get_palette("mocha")
		end)
		if not ok then
			p = {}
		end
		require("helpview").setup({
			highlight_groups = {
				HelpviewHeading1 = { fg = p.mauve or "#cba6f7", bold = true },
				HelpviewHeading2 = { fg = p.blue or "#89b4fa", bold = true },
				HelpviewHeading3 = { fg = p.sky or "#89dceb", bold = true },
				HelpviewCode = { bg = p.surface0 or "#313244" },
				HelpviewInlineCode = { fg = p.peach or "#fab387", bg = p.surface0 or "#313244" },
				HelpviewHyperlink = { fg = p.blue or "#89b4fa", underline = true },
				HelpviewTaglink = { fg = p.teal or "#94e2d5", underline = true },
				HelpviewOptionLink = { fg = p.yellow or "#f9e2af" },
				HelpviewNoteTag = { fg = p.green or "#a6e3a1", bold = true },
				HelpviewSeparator = { fg = p.surface1 or "#45475a" },
				HelpviewArgument = { fg = p.peach or "#fab387", italic = true },
			},
		})
	end,
}
