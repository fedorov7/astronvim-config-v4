---@type LazySpec
return {
  "stevearc/overseer.nvim",
  version = "^2",
  cmd = { "OverseerRun", "OverseerToggle", "OverseerShell", "OverseerTaskAction" },
  keys = {
    { "<Leader>Mr", "<Cmd>OverseerRun<CR>", desc = "Run task" },
    { "<Leader>Mt", "<Cmd>OverseerToggle<CR>", desc = "Toggle tasks" },
    { "<Leader>Mc", "<Cmd>OverseerShell<CR>", desc = "Run shell command" },
    { "<Leader>Ma", "<Cmd>OverseerTaskAction<CR>", desc = "Task action" },
  },
  opts = {},
}
