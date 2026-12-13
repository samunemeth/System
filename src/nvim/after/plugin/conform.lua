--- Configuration for Conform ---

local conform = SafeRequire("conform")

if conform then
	conform.setup({
		formatters_by_ft = {
			nix = { "nixfmt" },
			sh = { "beautysh" },
			lua = { "stylua" },
			haskell = { "ormolu" },
			tex = { "tex-fmt" },
			python = { "autopep8" },
			rust = { "rustfmt" },
			java = { "astyle" },
			c = { "clang-format" },
		},
	})

	conform.formatters.astyle = {
		append_args = { "-xC100", "-xe", "--squeeze-lines=1" },
	}

	-- BUG: Overwriting the setting for VSCode. Add a way to check if already set.
	vim.keymap.set("n", "=", function()
		conform.format({ async = true }, function(err, did_edit)
			if err then
				print(err)
			else
				if did_edit then
					print("Formatted file.")
				else
					print("Nothing to format.")
				end
			end
		end)
	end)
end
