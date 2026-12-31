local M = {}

function M.setup(p)
  return {
    WhichKey = { fg = p.white, bold = true },
    WhichKeyGroup = { fg = p.secondary, bold = true },
    WhichKeyDesc = { fg = p.fg },
    WhichKeySeparator = { fg = p.muted },
    WhichKeyFloat = { fg = p.fg, bg = p.surface },
    WhichKeyBorder = { fg = p.border, bg = p.surface },
    WhichKeyTitle = { fg = p.white, bg = p.surface, bold = true },
    WhichKeyValue = { fg = p.muted },
    WhichKeyIcon = { fg = p.secondary },
    WhichKeyIconBlue = { fg = p.secondary },
    WhichKeyIconGreen = { fg = p.secondary },
    WhichKeyIconOrange = { fg = p.secondary },
    WhichKeyIconPurple = { fg = p.secondary },
    WhichKeyIconRed = { fg = p.secondary },
    WhichKeyIconYellow = { fg = p.secondary },
  }
end

return M
