local M = {}

function M.setup(p)
  return {
    -- Popup windows
    NoicePopup = { fg = p.fg, bg = p.surface },
    NoicePopupBorder = { fg = p.border, bg = p.surface },
    NoicePopupTitle = { fg = p.white, bold = true },

    -- Command line
    NoiceCmdline = { fg = p.fg, bg = p.surface },
    NoiceCmdlineIcon = { fg = p.secondary },
    NoiceCmdlinePopup = { fg = p.fg, bg = p.surface },
    NoiceCmdlinePopupBorder = { fg = p.border, bg = p.surface },
    NoiceCmdlinePopupTitle = { fg = p.white, bold = true },

    -- Messages
    NoiceConfirm = { fg = p.fg, bg = p.surface },
    NoiceConfirmBorder = { fg = p.border, bg = p.surface },
    NoiceMini = { fg = p.fg, bg = p.surface },

    -- LSP
    NoiceLspProgressTitle = { fg = p.white, bold = true },
    NoiceLspProgressClient = { fg = p.secondary },
    NoiceLspProgressSpinner = { fg = p.white },

    -- Documentation
    NoiceFormatProgressDone = { fg = p.bg, bg = p.white },
    NoiceFormatProgressTodo = { fg = p.muted, bg = p.elevated },
  }
end

return M
