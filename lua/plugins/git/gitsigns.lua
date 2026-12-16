return {
	"lewis6991/gitsigns.nvim",
	config = function()
		local gitsigns = require("gitsigns")
		gitsigns.setup({
			signs = {
				add = { text = "▐" },
				change = { text = "▐" },
				delete = { text = "▐" },
				topdelete = { text = "▐" },
				changedelete = { text = "▐" },
				untracked = { text = "▐" },
			},
			signcolumn = true, -- toggle with `:Gitsigns toggle_signs`
			linehl = false, -- toggle with `:Gitsigns toggle_linehl`
			numhl = false, -- toggle with `:Gitsigns toggle_nunhl`
			word_diff = false, -- toggle with `:Gitsigns toggle_word_diff`
			sign_priority = 9,
			watch_gitdir = {
				interval = 1000,
			},
			attach_to_untracked = false,
			on_attach = function(bufnr)
				local gs = require("gitsigns")

				vim.keymap.set("n", "]c", function()
					if vim.wo.diff then
						return "]c"
					end
					vim.schedule(function()
						gs.nav_hunk("next")
					end)
					return "<Ignore>"
				end, { buffer = bufnr, expr = true, desc = "Next git hunk" })

				vim.keymap.set("n", "[c", function()
					if vim.wo.diff then
						return "[c"
					end
					vim.schedule(function()
						gs.nav_hunk("prev")
					end)
					return "<Ignore>"
				end, { buffer = bufnr, expr = true, desc = "Previous git hunk" })

				vim.keymap.set("n", "<leader>gp", gs.preview_hunk, { buffer = bufnr, desc = "Preview hunk" })
				vim.keymap.set("n", "<leader>gr", gs.reset_hunk, { buffer = bufnr, desc = "Reset hunk" })
			end,
		})
	end,
  event = "BufReadPost",
}
