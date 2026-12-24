local M = {}

M.config = function()
	vim.filetype.add({
		filename = {
			["kitty.conf"] = "kitty",
			[".gitignore"] = "conf",
			-- Neovim maps ".env" to "env" by name, which beats any pattern.
			[".env"] = "sh",
		},
		pattern = {
			[".clang*"] = "yaml",
			[".*%.env"] = "sh",
			-- Outrank Neovim's own "^%.env%." rule.
			["%.env%..*"] = { "sh", { priority = 10 } },
			[".*ignore"] = "conf",
		},
		extension = {
			tf = "terraform",
			tfvars = "terraform",
			hcl = "hcl",
			tfstate = "json",
			eslintrc = "json",
			prettierrc = "json",
			mdx = "markdown",
			eta = "html",
		},
	})
end

-- config.lua only requires this module, so apply the rules on load.
M.config()

return M
