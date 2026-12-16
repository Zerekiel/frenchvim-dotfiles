return {
	"folke/trouble.nvim",
	cmd = "Trouble",
	keys = {
		{ "<leader>dt", "<cmd>Trouble diagnostics toggle<cr>", desc = "Trouble diagnostics (workspace)" },
		{ "<leader>dT", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Trouble diagnostics (buffer)" },
	},
	opts = {},
}
