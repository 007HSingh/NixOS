return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	config = function()
		require("which-key").setup({
			icons = { rules = false },
		})
		require("which-key").add({
			{ "<leader>f", group = "Find", icon = { icon = "󰭎", color = "blue" } },
			{ "<leader>g", group = "Git", icon = { icon = "󰊢", color = "orange" } },
			{ "<leader>c", group = "Code / LSP", icon = { icon = "󰒋", color = "cyan" } },
			{ "<leader>d", group = "Debug", icon = { icon = "󰃤", color = "red" } },
			{ "<leader>q", group = "Session", icon = { icon = "󰑓", color = "green" } },
			{ "<leader>s", group = "Search/Replace", icon = { icon = "󰛔", color = "yellow" } },
			{ "<leader>t", group = "Toggle", icon = { icon = "󰔡", color = "purple" } },
			{ "<leader>w", group = "Window", icon = { icon = "󱟱", color = "azure" } },
			{ "<leader>x", group = "Diagnostics", icon = { icon = "󰀪", color = "red" } },
			{ "<leader>o", group = "Overseer / Build", icon = { icon = "󰙅", color = "cyan" } },
			{ "<leader>b", group = "Buffer", icon = { icon = "󰓩", color = "blue" } },
			{ "<leader>a", icon = { icon = "󰙅", color = "cyan" } },
			{ "<leader>u", icon = { icon = "󰕌", color = "yellow" } },
			{ "<leader>z", icon = { icon = "󰒲", color = "purple" } },
			{ "<leader>e", icon = { icon = "󱏒", color = "green" } },
			{ "<leader>E", icon = { icon = "󱏒", color = "green" } },
			{ "<leader>W", icon = { icon = "󰆓", color = "blue" } },
			{ "<leader>Q", icon = { icon = "󰈆", color = "red" } },
			{ "<leader>qq", icon = { icon = "󰗼", color = "red" } },
			{ "<leader>tf", icon = { icon = "󰛖", color = "yellow" } },
			{ "<leader>/", icon = { icon = "󰍉", color = "blue" } },
			{ "<leader>bd", icon = { icon = "󰅙", color = "red" } },
			{ "<leader>j", group = "Java", icon = { icon = "", color = "orange" } },
			{ "<leader>jt", group = "Test", icon = { icon = "󰙨", color = "green" } },
			{ "<leader>jx", group = "Extract", icon = { icon = "󰆏", color = "yellow" } },
			{ "<leader>jg", group = "Generate", icon = { icon = "󰛄", color = "cyan" } },
			{ "<leader>jS", group = "Source", icon = { icon = "󱞉", color = "green" } },
			{ "<leader>jD", group = "Database", icon = { icon = "󰆼", color = "blue" } },
		})
	end,
}
