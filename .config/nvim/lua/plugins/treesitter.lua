return {
	{
		'nvim-treesitter/nvim-treesitter',
		lazy = false,
		build = ":TSUpdate",
		config = function()
			local ts = require('nvim-treesitter')
			-- Parsers are installed on first use of a filetype.
			vim.treesitter.language.register("javascript", "jsonnet")

			vim.api.nvim_create_autocmd('FileType', {
				group = vim.api.nvim_create_augroup('user_treesitter', { clear = true }),
				callback = function(args)
					local buf, lang = args.buf, vim.treesitter.language.get_lang(args.match)
					if not lang then return end

					local function enable()
						if not pcall(vim.treesitter.start, buf, lang) then return end
						vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
						for _, win in ipairs(vim.fn.win_findbuf(buf)) do
							vim.wo[win][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
							vim.wo[win][0].foldmethod = "expr"
						end
					end

					-- Parser already present (installed or bundled with Neovim).
					if vim.treesitter.language.add(lang) then
						enable()
					elseif vim.list_contains(ts.get_available(), lang) then
						ts.install(lang):await(vim.schedule_wrap(function(err)
							if not err then enable() end
						end))
					end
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
