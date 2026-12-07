vim.g.mapleader = " "

local opt = vim.opt

opt.number = true
opt.relativenumber = true
-- opt.tabstop = 2
-- opt.shiftwidth = 2
-- opt.expandtab = true

-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- optionally enable 24-bit colour
vim.opt.termguicolors = true

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local bufnr = args.buf
		local opts = { remap = false, silent = true }
		opts.buffer = bufnr
		local builtin = require "telescope.builtin"

		opts.desc = "Show LSP references"
		vim.keymap.set("n", "gR", function() builtin.lsp_references() end, opts) --show definition, references

		opts.desc = "Go to declaration"
		vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts) --go to declaration

		opts.desc = "Show LSP definition"
		vim.keymap.set("n", "gd", function() builtin.lsp_definitions() end, opts) --show lsp definitions

		opts.desc = "Show LSP implementations"
		vim.keymap.set("n", "gi", function() builtin.lsp_implementations() end, opts) --show lsp implementations

		opts.desc = "Show LSP type definitions"
		vim.keymap.set("n", "gt", function() builtin.lsp_type_definitions() end, opts) --show lsp type definitions

		opts.desc = "See available code actions"
		vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts) --see available code actions, in visual mode will apply

		opts.desc = "Smart rename"
		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts) --smart rename

		opts.desc = "Show buffer diagnostics"
		vim.keymap.set("n", "<leader>D", function() builtin.diagnostics({bufnr = 0}) end, opts) --show diagnostics for file

		opts.desc = "Show line diagnostics"
		vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts) --show diagnostics for line

		opts.desc = "Go to previous diagnostic"
		vim.keymap.set("n", "[d", function() vim.diagnostic.jump({count = -1, float = true}) end, opts) --jump to previous diagnostic in buffer

		opts.desc = "Go to next diagnostic"
		vim.keymap.set("n", "]d", function() vim.diagnostic.jump({count = 1, float = true}) end, opts) --jump to next diagnostic in buffer

		opts.desc = "Show documentation for what is under cursor"
		vim.keymap.set("n", "K", vim.lsp.buf.hover, opts) --show documentation for what is under cursor

		opts.desc = "Restart LSP"
		vim.keymap.set("n", "<leader>rs", ":LspRestart<CR>", opts) --mapping to restart lsp if necessary
	end
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "*" },
  callback = function(args)
    local ft = vim.bo[args.buf].filetype
    local lang = vim.treesitter.language.get_lang(ft)

    if not vim.treesitter.language.add(lang) then
      local available = vim.g.ts_available
        or require("nvim-treesitter").get_available()
      if not vim.g.ts_available then
        vim.g.ts_available = available
      end
      if vim.tbl_contains(available, lang) then
        require("nvim-treesitter").install(lang)
      end
    end

    if vim.treesitter.language.add(lang) then
      vim.treesitter.start(args.buf, lang)
      -- vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()" -- experimental
      -- vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
      -- vim.wo[0][0].foldmethod = "expr"
    end
  end,
})

require("config/keymappings").load_defaults()
