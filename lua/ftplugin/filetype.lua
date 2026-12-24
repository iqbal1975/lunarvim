local M = {}

M.config = function()
	vim.filetype.add({
		filename = {
			["kitty.conf"] = "kitty",
			[".gitignore"] = "conf",
		},
		pattern = {
			[".clang*"] = "yaml",
			[".*%.env.*"] = "sh",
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
