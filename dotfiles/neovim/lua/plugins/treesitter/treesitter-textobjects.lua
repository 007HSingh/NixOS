return {
	"nvim-treesitter/nvim-treesitter-textobjects",
	lazy = true,
	config = function()
		-- On the main branch, setup() only accepts behavioural flags;
		-- keymaps must be bound manually via the module API.
		require("nvim-treesitter-textobjects").setup({
			select = {
				lookahead = true,
				include_surrounding_whitespace = true,
			},
		})

		local select = require("nvim-treesitter-textobjects.select")
		local move = require("nvim-treesitter-textobjects.move")
		local swap = require("nvim-treesitter-textobjects.swap")

		local select_maps = {
			af = "@function.outer",
			["if"] = "@function.inner",
			ac = "@class.outer",
			ic = "@class.inner",
		}
		for lhs, query in pairs(select_maps) do
			vim.keymap.set({ "x", "o" }, lhs, function()
				select.select_textobject(query, "textobjects")
			end, { desc = "TS: " .. query })
		end

		local move_maps = {
			["]m"] = { query = "@function.outer", method = "goto_next_start" },
			["]]"] = { query = "@class.outer", method = "goto_next_start" },
			["]M"] = { query = "@function.outer", method = "goto_next_end" },
			["]["] = { query = "@class.outer", method = "goto_next_end" },
			["[m"] = { query = "@function.outer", method = "goto_previous_start" },
			["[["] = { query = "@class.outer", method = "goto_previous_start" },
			["[M"] = { query = "@function.outer", method = "goto_previous_end" },
			["[]"] = { query = "@class.outer", method = "goto_previous_end" },
		}
		for lhs, spec in pairs(move_maps) do
			vim.keymap.set({ "n", "x", "o" }, lhs, function()
				move[spec.method](spec.query, "textobjects")
			end, { desc = "TS: " .. spec.method .. " " .. spec.query })
		end

		vim.keymap.set("n", "<leader>csa", function()
			swap.swap_next("@parameter.inner", "textobjects")
		end, { desc = "Swap next parameter" })
		vim.keymap.set("n", "<leader>csA", function()
			swap.swap_previous("@parameter.inner", "textobjects")
		end, { desc = "Swap prev parameter" })
	end,
}
