local M = {}

function M.setup(p)
  return {
    MasonNormal = { fg = p.fg, bg = p.surface },
    MasonHeader = { fg = p.bg, bg = p.white, bold = true },
    MasonHeaderSecondary = { fg = p.white, bg = p.elevated, bold = true },

    MasonHighlight = { fg = p.white, bold = true },
    MasonHighlightBlock = { fg = p.fg, bg = p.border },
    MasonHighlightBlockBold = {
      fg = p.white,
      bg = p.border,
      bold = true,
    },

    MasonHighlightSecondary = { fg = p.secondary },
    MasonHighlightLink = { fg = p.secondary, underline = true },

    MasonMuted = { fg = p.muted },
    MasonMutedBlock = { fg = p.muted, bg = p.elevated },

    MasonError = { fg = p.white, bold = true },
    MasonWarning = { fg = p.secondary },
    MasonHeading = { fg = p.white, bold = true },
  }
end

return M
