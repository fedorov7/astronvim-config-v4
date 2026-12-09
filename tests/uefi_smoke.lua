-- Run after VimEnter in an empty Neovim instance with plugins installed.
local root = vim.fn.tempname()
vim.fn.mkdir(root, "p")
local function check()
  local snippets_first = vim.env.UEFI_SMOKE_PLUGIN_FIRST ~= "1"
  local ls = snippets_first and require "luasnip" or nil
  local plugins = require("lazy.core.config").plugins
  assert(not plugins["vim-uefi"]._.loaded, "vim-uefi should load on demand")

  local function open(name, lines)
    local path = vim.fs.joinpath(root, name)
    vim.fn.writefile(lines, path)
    vim.cmd.edit(vim.fn.fnameescape(path))
  end

  open("sample.h", { "class Example {};", "EFI_STATUS status;" })
  assert(vim.bo.filetype == "cpp" or vim.bo.filetype == "c", "Unexpected header filetype")
  assert(plugins["vim-uefi"]._.loaded, "vim-uefi did not load for a header")
  ls = ls or require "luasnip"

  open("sample.uni", { '#string STR_EXAMPLE #language en-US "Hello"' })
  assert(vim.bo.filetype == "uni" and vim.bo.syntax == "uni", "UNI detection failed")
  local triggers = {}
  for _, snippet in ipairs(ls.get_snippets "uni") do
    triggers[snippet.trigger] = true
  end
  assert(triggers.uni and triggers["#str"], "UNI snippets missing")

  open("sample.inf", { "[Defines]", "BASE_NAME = Example" })
  assert(vim.bo.filetype == "uefi" and vim.bo.syntax == "uefi", "INF detection failed")
  assert(vim.bo.commentstring == "# %s", "UEFI commentstring missing")
  open("sample.vfr", { "form", "endform" })
  assert(vim.bo.filetype == "vfr" and vim.bo.syntax == "vfr", "VFR detection failed")
  print("vim-uefi integration passed (" .. (snippets_first and "LuaSnip first" or "plugin first") .. ")")
end
local ok, err = xpcall(check, debug.traceback)
vim.fn.delete(root, "rf")
if not ok then
  io.stderr:write(err .. "\n")
  vim.cmd.cquit()
end
vim.cmd "qa!"
