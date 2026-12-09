-- Run with the configured Neovim, after :Lazy sync and Mason installation.
local function check()
  local plugins = require("lazy.core.config").plugins
  for _, name in ipairs { "overseer.nvim", "neogen", "rustaceanvim", "crates.nvim", "neotest-python" } do
    assert(plugins[name], "Missing plugin: " .. name)
  end
  assert(vim.fn.exists ":OverseerRun" == 2, "Missing task runner command")
  assert(vim.fn.exists ":Neogen" == 2, "Missing annotation command")
  assert(vim.fn.maparg("<Leader>Mr", "n") ~= "", "Missing task runner map")
  assert(vim.fn.maparg("<Leader>af", "n") ~= "", "Missing annotation map")
  require("lazy").load { plugins = { "overseer.nvim", "neogen" } }
  local task = require("overseer").new_task { cmd = { vim.v.progpath, "--clean", "--headless", "+qa" } }
  task:start()
  assert(vim.wait(10000, function() return task:is_complete() end), "Task did not finish")
  assert(task.status == "SUCCESS", "Task did not succeed: " .. task.status)
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_set_current_buf(buf)
  vim.bo[buf].filetype = "lua"
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, { "local function add(a, b)", "  return a + b", "end" })
  vim.api.nvim_win_set_cursor(0, { 1, 15 })
  vim.treesitter.start(buf, "lua")
  require("neogen").generate { type = "func" }
  local text = table.concat(vim.api.nvim_buf_get_lines(buf, 0, -1, false), "\n")
  assert(text:find("---", 1, true), "Neogen did not generate documentation")
  local yaml = vim.fn.tempname() .. ".yaml"
  vim.fn.writefile({ "name: test", "enabled: true" }, yaml)
  vim.cmd("edit! " .. vim.fn.fnameescape(yaml))
  assert(
    vim.wait(15000, function() return #vim.lsp.get_clients { bufnr = 0, name = "yamlls" } > 0 end),
    "YAML language server did not attach"
  )
  local client = vim.lsp.get_clients({ bufnr = 0, name = "yamlls" })[1]
  assert(client.config.settings.yaml.schemas and next(client.config.settings.yaml.schemas), "YAML schemas missing")
  vim.fn.delete(yaml)
  print "Workflow smoke checks passed"
end
local ok, err = xpcall(check, debug.traceback)
if not ok then
  io.stderr:write(err .. "\n")
  vim.cmd.cquit()
end
vim.cmd "qa!"
