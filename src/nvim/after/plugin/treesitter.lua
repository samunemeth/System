--- Configuration for Treesitter ---

local treesitter = SafeRequire("nvim-treesitter")

if treesitter then
	treesitter.setup({
		parser_install_dir = "/dev/null",
		sync_install = false,
		auto_install = false,
		highlight = {
			enable = true,
			disable = { "latex" },
			additional_vim_regex_highlighting = false,
		},
	})

	vim.api.nvim_create_autocmd("FileType", {
		callback = function(args)
			local ft = vim.bo[args.buf].filetype
			if ft == "latex" or ft == "tex" then
				return
			end
			if pcall(vim.treesitter.start, args.buf) then
				if ft == "python" then
					vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end
		end,
	})
end
