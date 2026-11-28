return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	dependencies = { "nvim-treesitter/nvim-treesitter-textobjects" },
	config = function()
		-- Grammars are provided by Nix (nvim-treesitter.withPlugins).
		-- No need to call install() — just enable treesitter and indentexpr.
		vim.api.nvim_create_autocmd("FileType", {
			callback = function(ev)
				if pcall(vim.treesitter.start, ev.buf) then
					vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end,
		})
	end,
}
