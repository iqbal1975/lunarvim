-- Run from the repo root: nvim --headless -l tests/filetype_spec.lua
local root = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h:h")
vim.opt.runtimepath:prepend(root)

-- config.lua loads this module by name. Its reload() helper only exists inside LunarVim.
require("ftplugin.filetype")

local actual = vim.filetype.match({ filename = "notes.mdx" })

if actual ~= "markdown" then
	io.stderr:write("FAIL notes.mdx: expected markdown, got " .. tostring(actual) .. "\n")
	os.exit(1)
end

print("ok notes.mdx is markdown")

for _, name in ipairs({ ".env", ".env.local", "prod.env" }) do
	local filetype = vim.filetype.match({ filename = name })

	if filetype ~= "sh" then
		io.stderr:write("FAIL " .. name .. ": expected sh, got " .. tostring(filetype) .. "\n")
		os.exit(1)
	end

	print("ok " .. name .. " is sh")
end

for _, name in ipairs({ "app.environment.ts", "config.env.ts" }) do
	if vim.filetype.match({ filename = name }) == "sh" then
		io.stderr:write("FAIL " .. name .. ": should not be sh\n")
		os.exit(1)
	end

	print("ok " .. name .. " is not sh")
end
