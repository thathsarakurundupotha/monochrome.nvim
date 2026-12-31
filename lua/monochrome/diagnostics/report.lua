local M = {}

local function section(title, items)
  local lines = {
    "",
    title,
    string.rep("-", #title),
  }

  if #items == 0 then
    table.insert(lines, "  None")
  else
    for _, item in ipairs(items) do
      table.insert(lines, "  " .. item)
    end
  end

  return lines
end

function M.format(report)
  local lines = {
    "Monochrome.nvim - Highlight Coverage",
    string.rep("=", 42),
    "",
    "Defined groups: " .. report.total,
    "Applied groups: " .. report.applied,
    "Unused groups: " .. #report.unused,
    "Duplicate definitions: " .. #report.duplicates,
    "Missing expected definitions: " .. #report.missing,
    "Missing applied groups: " .. #report.missing_applied,
  }

  vim.list_extend(lines, section("Missing definitions", report.missing))

  vim.list_extend(lines, section("Missing applied groups", report.missing_applied))

  vim.list_extend(lines, section("Unused groups", report.unused))

  vim.list_extend(lines, section("Duplicate definitions", report.duplicates))

  return lines
end

return M
