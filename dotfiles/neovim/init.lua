require("options")
require("keymaps")
require("autocmds")

if vim.nonnil then
	vim.F.if_nil = vim.nonnil
end

-- Plugins are provided by Nix via a linkFarm at $NVIM_NIX_PLUGINS.
-- lazy.nvim's dev mode maps plugin names to that directory.
local nixPlugins = vim.env.NVIM_NIX_PLUGINS
if not nixPlugins then
	error("NVIM_NIX_PLUGINS not set — run Neovim through the Nix wrapper")
end
vim.opt.rtp:prepend(nixPlugins .. "/lazy.nvim")

require("lazy").setup({
	{ import = "plugins.ui" },
	{ import = "plugins.navigation" },
	{ import = "plugins.editor" },
	{ import = "plugins.treesitter" },
	{ import = "plugins.lsp" },
	{ import = "plugins.git" },
	{ import = "plugins.debug" },
	{ import = "plugins.tools" },
}, {
	defaults = { lazy = true },
	install = {
		missing = false,
		colorscheme = { "catppuccin-mocha", "habamax" },
	},
	checker = { enabled = false },
	change_detection = { enabled = false },
	pkg = { enabled = false },
	rocks = { enabled = false },
	dev = {
		path = nixPlugins,
		patterns = { "." },
		fallback = true,
	},
	performance = {
		rtp = {
			disabled_plugins = { "gzip", "netrwPlugin", "tarPlugin", "tohtml", "tutor", "zipPlugin" },
		},
	},
	ui = { border = "single" },
})
