return {
	"sindrets/diffview.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
	config = function()
		require("diffview").setup({})
	end,
	keys = {
		{
			"<leader>gd",
			function()
				local lib = require("diffview.lib")
				if lib.get_current_view() then
					vim.cmd("DiffviewClose")
				else
					vim.cmd("DiffviewOpen")
				end
			end,
			desc = "Toggle Diffview",
		},
		{ "<leader>gf", "<cmd>DiffviewFileHistory %<cr>", desc = "File history" },
	},
}
