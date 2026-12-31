return function(p, options)
  local bg = options.transparent_background and "NONE" or p.bg

  return {
    Normal = { fg = p.fg, bg = bg },
    NormalNC = { fg = p.secondary, bg = bg },
    NormalFloat = { fg = p.fg, bg = p.surface },
    FloatBorder = { fg = p.border, bg = p.surface },
    FloatTitle = { fg = p.white, bg = p.surface, bold = true },

    ColorColumn = { bg = p.surface },
    Cursor = { fg = p.bg, bg = p.white },
    CursorLine = { bg = p.surface },
    CursorColumn = { bg = p.surface },
    CursorLineNr = { fg = p.white, bold = true },
    LineNr = { fg = p.muted },

    SignColumn = { fg = p.muted, bg = bg },
    FoldColumn = { fg = p.muted, bg = bg },
    Folded = { fg = p.secondary, bg = p.surface },

    VertSplit = { fg = p.border },
    WinSeparator = { fg = p.border },

    StatusLine = { fg = p.fg, bg = p.surface },
    StatusLineNC = { fg = p.muted, bg = p.surface },

    TabLine = { fg = p.muted, bg = p.surface },
    TabLineFill = { bg = p.bg },
    TabLineSel = { fg = p.white, bg = p.elevated, bold = true },

    Pmenu = { fg = p.fg, bg = p.surface },
    PmenuSel = { fg = p.white, bg = p.elevated, bold = true },
    PmenuSbar = { bg = p.elevated },
    PmenuThumb = { bg = p.muted },

    Search = { fg = p.bg, bg = p.secondary },
    IncSearch = { fg = p.bg, bg = p.white, bold = true },
    CurSearch = { fg = p.bg, bg = p.white, bold = true },
    Substitute = { fg = p.bg, bg = p.secondary },

    Visual = { bg = p.elevated },
    VisualNOS = { bg = p.elevated },

    MatchParen = { fg = p.white, bg = p.border, bold = true },

    NonText = { fg = p.border },
    Whitespace = { fg = p.border },
    SpecialKey = { fg = p.muted },

    Directory = { fg = p.fg, bold = true },
    Title = { fg = p.white, bold = true },
    Question = { fg = p.secondary },
    MoreMsg = { fg = p.secondary },
    ModeMsg = { fg = p.secondary },
    MsgArea = { fg = p.fg },
    MsgSeparator = { fg = p.border, bg = p.surface },

    ErrorMsg = { fg = p.white, bold = true },
    WarningMsg = { fg = p.secondary },
    WildMenu = { fg = p.bg, bg = p.white },
  }
end
