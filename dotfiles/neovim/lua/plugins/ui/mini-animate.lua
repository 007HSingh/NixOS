return {
	"echasnovski/mini.animate",
	version = "*",
	event = "VeryLazy",
	config = function()
		local animate = require("mini.animate")
		animate.setup({
			cursor = {
				enable = true,
				timing = animate.gen_timing.linear({ duration = 80, unit = "total" }),
			},
			scroll = {
				enable = true,
				timing = animate.gen_timing.linear({ duration = 120, unit = "total" }),
			},
			resize = {
				enable = true,
				timing = animate.gen_timing.linear({ duration = 60, unit = "total" }),
			},
			open = {
				enable = true,
				timing = animate.gen_timing.linear({ duration = 60, unit = "total" }),
			},
			close = {
				enable = true,
				timing = animate.gen_timing.linear({ duration = 60, unit = "total" }),
			},
		})
	end,
}
