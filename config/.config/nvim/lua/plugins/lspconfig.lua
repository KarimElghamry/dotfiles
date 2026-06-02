return {
	"mason-org/mason-lspconfig.nvim",
	opts = {
		automatic_enable = true,
		ensure_installed = { "lua_ls", "gopls", "basedpyright" },
		handlers = {
			function(server_name)
					require("lspconfig")[server_name].setup({})
			end,
			["basedpyright"] = function()
				require("lspconfig").basedpyright.setup({
					settings = {
						basedpyright = {
							analysis = {
								typeCheckingMode = "standard",
								autoSearchPaths = true,
								useLibraryCodeForTypes = true,
								diagnosticMode = "workspace",
							},
						},
					},
				})
			end,
		},
	},
	dependencies = {
		{ "mason-org/mason.nvim", opts = {} },
		{ "neovim/nvim-lspconfig" },
	},
}
