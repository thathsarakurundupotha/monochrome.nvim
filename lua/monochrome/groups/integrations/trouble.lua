local M = {}

function M.setup(p)
  return {
    TroubleNormal = { fg = p.fg, bg = p.surface },
    TroubleNormalNC = { fg = p.secondary, bg = p.surface },

    TroubleText = { fg = p.fg },
    TroubleTextInformation = { fg = p.secondary },
    TroubleSource = { fg = p.muted },

    TroubleCount = {
      fg = p.white,
      bg = p.elevated,
      bold = true,
    },

    TroubleCode = { fg = p.muted },
    TroubleDirectory = { fg = p.muted },
    TroubleFilename = { fg = p.fg },
    TroubleBasename = { fg = p.white, bold = true },

    TroubleFoldIcon = { fg = p.secondary },
    TroubleIndent = { fg = p.border },
    TroubleSignError = { fg = p.white },
    TroubleSignWarning = { fg = p.secondary },
    TroubleSignInformation = { fg = p.secondary },
    TroubleSignHint = { fg = p.muted },
  }
end

return M
