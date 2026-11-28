return {
	{
		"tpope/vim-dadbod",
		cmd = { "DB" },
		lazy = true,
	},
	{
		"kristijanhusak/vim-dadbod-ui",
		dependencies = {
			"tpope/vim-dadbod",
			{ "kristijanhusak/vim-dadbod-completion", ft = { "sql", "mysql", "plsql" }, lazy = true },
		},
		cmd = { "DBUI", "DBUIToggle", "DBUIAddConnection", "DBUIFindBuffer" },
		init = function()
			vim.g.db_ui_save_location = vim.fn.stdpath("state") .. "/db_ui"
			vim.g.db_ui_use_nerd_fonts = 1
			vim.g.db_ui_show_database_icon = 1

			if vim.env.DATABASE_URL and vim.env.DATABASE_URL ~= "" then
				local dbs = vim.deepcopy(vim.g.dbs or {})
				local has = false
				for _, db in ipairs(dbs) do
					if db.url == vim.env.DATABASE_URL then
						has = true
						break
					end
				end
				if not has then
					table.insert(dbs, { name = "default (DATABASE_URL)", url = vim.env.DATABASE_URL })
				end
				vim.g.dbs = dbs
			end

			vim.g.db_ui_icons = {
				expanded = {
					db = "▾ ",
					buffers = "▾ ",
					saved_queries = "▾ ",
					schemas = "▾ ",
					schema = "▾ ",
					tables = "▾ ",
					table = "▾ ",
				},
				collapsed = {
					db = "▸ ",
					buffers = "▸ ",
					saved_queries = "▸ ",
					schemas = "▸ ",
					schema = "▸ ",
					tables = "▸ ",
					table = "▸ ",
				},
				saved_query = " ",
				new_query = "󰓤 ",
				tables = "󰓫 ",
				buffers = "󰓘 ",
				connection_ok = "✓",
				connection_error = "✕",
			}
		end,
	},
}
