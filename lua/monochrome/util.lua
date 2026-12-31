local M = {}

function M.set_highlights(groups)
  for group, properties in pairs(groups) do
    vim.api.nvim_set_hl(0, group, properties)
  end
end

function M.merge(...)
  return vim.tbl_deep_extend("force", {}, ...)
end

function M.is_plugin_available(path)
  return #vim.api.nvim_get_runtime_file(path, false) > 0
end

function M.has_style(options, name, property)
  local styles = options.styles or {}
  local style = styles[name] or {}

  if type(style) == "string" then
    return style == property
  end

  if type(style) == "table" then
    return vim.tbl_contains(style, property)
  end

  return false
end

return M
