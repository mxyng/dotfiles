return {
	{
		'nvim-treesitter/nvim-treesitter',
		lazy = false,
		build = ":TSUpdate",
		opts = {
			'astro',
			'bash',
			'c',
			'dockerfile',
			'go',
			'gotmpl',
			'javascript',
			'json',
			'jsonnet',
			'lua',
			'make',
			'python',
			'rust',
			'toml',
			'typescript',
			'vim',
			'yaml',
			'zig',
		},
		config = function(_, opts)
			require('nvim-treesitter').install(opts)
			vim.treesitter.language.register("javascript", "jsonnet")
			vim.api.nvim_create_autocmd('FileType', {
				pattern = opts,
				callback = function()
					vim.treesitter.start()
					vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
					vim.opt.foldmethod = "expr"
				end,
			})
		end,
	},
	{
		'nvim-treesitter/nvim-treesitter-context',
		event = { "BufReadPost", "BufNewFile" },
		dependencies = {
			'nvim-treesitter/nvim-treesitter',
		},
	},
}
