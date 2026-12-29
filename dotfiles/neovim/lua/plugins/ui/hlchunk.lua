return {
	{
		"shellRaining/hlchunk.nvim",
		event = { "BufReadPost", "BufNewFile" },
		config = function()
			local function get_palette()
				local ok, p = pcall(require, "catppuccin.palettes")
				if ok then
					return p.get_palette()
				end
				return {
					blue = "#89b4fa",
					lavender = "#b4befe",
					mauve = "#cba6f7",
					pink = "#f5c2e7",
					peach = "#fab387",
					yellow = "#f9e2af",
					green = "#a6e3a1",
					red = "#f38ba8",
				}
			end

			local function build_config(p)
				return {
					chunk = {
						enable = true,
						priority = 15,
						style = {
							{ fg = p.mauve },
							{ fg = p.red },
						},
						use_treesitter = true,
						chars = {
							horizontal_line = "─",
							vertical_line = "│",
							left_top = "╭",
							left_bottom = "╰",
						},
						textobject = "",
						max_file_size = 1024 * 1024,
						error_sign = true,
						duration = 200,
						delay = 300,
					},
					indent = {
						enable = true,
						priority = 10,
						style = vim.tbl_map(function(hex)
							return { fg = hex }
						end, {
							p.blue,
							p.lavender,
							p.mauve,
							p.pink or "#f5c2e7",
							p.peach,
							p.yellow,
							p.green,
						}),
						chars = { "│" },
						ahead_lines = 20,
						delay = 100,
					},
					line_num = { enable = false },
					blank = { enable = false },
				}
			end

			require("hlchunk").setup(build_config(get_palette()))

			vim.api.nvim_create_autocmd("WinScrolled", {
				group = vim.api.nvim_create_augroup("HlchunkUnfocused", { clear = true }),
				callback = function()
					for key, changes in pairs(vim.v.event) do
						local winid = tonumber(key)
						if
							winid
							and changes.topline ~= 0
							and winid ~= vim.api.nvim_get_current_win()
							and vim.api.nvim_win_is_valid(winid)
						then
							vim.api.nvim_win_call(winid, function()
								vim.api.nvim_exec_autocmds("User", { pattern = "WinScrolledY", modeline = false })
							end)
						end
					end
				end,
			})

			vim.api.nvim_create_autocmd("ColorScheme", {
				group = vim.api.nvim_create_augroup("HlchunkRecolor", { clear = true }),
				callback = function()
					require("hlchunk").setup(build_config(get_palette()))
				end,
			})
		end,
	},
}

