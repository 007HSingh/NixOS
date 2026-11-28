return {
	"luukvbaal/statuscol.nvim",
	event = "BufReadPost",
	config = function()
		local b = require("statuscol.builtin")
		require("statuscol").setup({
			relculright = true,
			segments = {
				{ text = { b.foldfunc }, click = "v:lua.ScFa" },
				{ text = { "%s" }, click = "v:lua.ScSa" },
				{ text = { b.lnumfunc, " " }, click = "v:lua.ScLa" },
			},
		})
	end,
}
