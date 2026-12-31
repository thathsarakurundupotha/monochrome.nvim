local M = {}

local coverage = require("monochrome.diagnostics.coverage")
local expected = require("monochrome.diagnostics.expected")
local report = require("monochrome.diagnostics.report")
local compile = require("monochrome.compile")

function M.run()
  local registry = compile.get_registry()

  if not registry then
    vim.notify("Monochrome: load the colorscheme first.", vim.log.levels.WARN)
    return
  end

  local result = coverage.analyze(registry)

  result.missing = coverage.check_expected(registry, expected)

  result.missing_applied = coverage.check_applied(expected)

  local lines = report.format(result)

  local buf = vim.api.nvim_create_buf(false, true)

  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)

  vim.bo[buf].buftype = "nofile"
  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].swapfile = false
  vim.bo[buf].filetype = "text"

  vim.cmd("botright 16split")

  local win = vim.api.nvim_get_current_win()

  vim.api.nvim_win_set_buf(win, buf)

  vim.wo[win].number = false
  vim.wo[win].relativenumber = false
  vim.wo[win].wrap = false
  vim.wo[win].cursorline = true
end

function M.setup()
  pcall(vim.api.nvim_create_user_command, "MonochromeHealth", function()
    M.run()
  end, {
    desc = "Show Monochrome highlight diagnostics",
  })
end

return M
