local M = {}

function M.setup(p)
  return {
    -- General windows
    SnacksNormal = { fg = p.fg, bg = p.surface },
    SnacksBorder = { fg = p.border, bg = p.surface },
    SnacksTitle = { fg = p.white, bold = true },
    SnacksFooter = { fg = p.muted },
    SnacksBackdrop = { bg = p.bg },
    SnacksDim = { fg = p.muted },

    -- Picker
    SnacksPickerNormal = { fg = p.fg, bg = p.surface },
    SnacksPickerBorder = { fg = p.border, bg = p.surface },
    SnacksPickerTitle = { fg = p.white, bold = true },
    SnacksPickerPrompt = { fg = p.white, bg = p.elevated },
    SnacksPickerPromptBorder = { fg = p.border, bg = p.elevated },
    SnacksPickerPromptTitle = { fg = p.white, bg = p.elevated, bold = true },
    SnacksPickerInput = { fg = p.fg, bg = p.elevated },
    SnacksPickerList = { fg = p.fg, bg = p.surface },
    SnacksPickerPreview = { fg = p.fg, bg = p.bg },
    SnacksPickerPreviewBorder = { fg = p.border, bg = p.bg },
    SnacksPickerMatch = { fg = p.white, bold = true },
    SnacksPickerSelected = { fg = p.white, bg = p.border, bold = true },
    SnacksPickerDir = { fg = p.muted },
    SnacksPickerFile = { fg = p.fg },
    SnacksPickerKeymap = { fg = p.secondary },
    SnacksPickerToggle = { fg = p.secondary },

    -- Dashboard
    SnacksDashboardNormal = { fg = p.fg, bg = p.bg },
    SnacksDashboardTitle = { fg = p.white, bold = true },
    SnacksDashboardHeader = { fg = p.secondary },
    SnacksDashboardIcon = { fg = p.secondary },
    SnacksDashboardDesc = { fg = p.fg },
    SnacksDashboardKey = { fg = p.white, bold = true },
    SnacksDashboardFooter = { fg = p.muted, italic = true },

    -- Notifications
    SnacksNotifierNormal = { fg = p.fg, bg = p.surface },
    SnacksNotifierBorder = { fg = p.border, bg = p.surface },
    SnacksNotifierTitle = { fg = p.white, bold = true },
    SnacksNotifierIcon = { fg = p.secondary },
    SnacksNotifierTime = { fg = p.muted },

    -- Indentation
    SnacksIndent = { fg = p.border },
    SnacksIndentScope = { fg = p.secondary },
    SnacksIndentChunk = { fg = p.secondary },
    SnacksIndentBlank = { fg = p.border },

    -- Input
    SnacksInputNormal = { fg = p.fg, bg = p.surface },
    SnacksInputBorder = { fg = p.border, bg = p.surface },
    SnacksInputTitle = { fg = p.white, bold = true },
  }
end

return M
