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
