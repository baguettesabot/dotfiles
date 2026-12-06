return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		"hrsh7th/cmp-nvim-lsp",
		{ "antosha417/nvim-lsp-file-operations", config = true },
	},
	config = function()
		-- local lspconfig = require "lspconfig"
		local cmp_nvim_lsp = require "cmp_nvim_lsp"

		--enable autocompletion (assign to every lsp server config)
		local capabilities = cmp_nvim_lsp.default_capabilities()

		local signs = { Error = "󰰱 ", Warn = " ", Hint = "󰠠 ", Info = "󰋼 " }
		for type, icon in pairs(signs) do
			local hl = "DiagnosticSign" .. type
			vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
		end

		--local clangd_opts = {}
		--if not vim.lsp.is_enabled('clangd') then
		--	vim.lsp.enable('clangd', clangd_opts)
		--end
		vim.lsp.enable({ 'clangd', 'lua_ls', 'pyright' })
	end
}
