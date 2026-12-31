local M = {}

function M.setup(p)
  local groups = {}

  local levels = {
    ERROR = p.white,
    WARN = p.secondary,
    INFO = p.secondary,
    DEBUG = p.muted,
    TRACE = p.muted,
  }

  for level, color in pairs(levels) do
    groups["Notify" .. level .. "Border"] = {
      fg = p.border,
      bg = p.surface,
    }

    groups["Notify" .. level .. "Icon"] = {
      fg = color,
    }

    groups["Notify" .. level .. "Title"] = {
      fg = color,
      bold = true,
    }

    groups["Notify" .. level .. "Body"] = {
      fg = p.fg,
    }
  end

  return groups
end

return M
