return {
	"dnlhc/glance.nvim",
	keys = {
		{ "gR", "<CMD>Glance references<CR>", desc = "Show LSP references" },
	},
	config = function()
		require("glance").setup()
	end,
}
