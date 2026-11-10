return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	config = function()
		local ts = require('nvim-treesitter')
		require("nvim-treesitter.install").prefer_git = true
		ts.install({ "c", "lua", "vim", "vimdoc", "query", "java", "python", "cpp" })
		require("nvim-treesitter.config").setup({
			auto_install = true,
			highlight = { enable = true },
			indent = { enable = true },
			endwise = { enable = true }
		})
	end
}
