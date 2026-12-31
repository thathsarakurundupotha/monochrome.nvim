return function(p, options)
  return {
    DiagnosticError = { fg = p.white },
    DiagnosticWarn = { fg = p.secondary },
    DiagnosticInfo = { fg = p.secondary },
    DiagnosticHint = { fg = p.muted },
    DiagnosticOk = { fg = p.fg },

    DiagnosticVirtualTextError = {
      fg = p.secondary,
      bg = p.surface,
    },
    DiagnosticVirtualTextWarn = {
      fg = p.secondary,
      bg = p.surface,
    },
    DiagnosticVirtualTextInfo = {
      fg = p.muted,
      bg = p.surface,
    },
    DiagnosticVirtualTextHint = {
      fg = p.muted,
      bg = p.surface,
    },

    DiagnosticUnderlineError = { undercurl = true, sp = p.white },
    DiagnosticUnderlineWarn = { undercurl = true, sp = p.secondary },
    DiagnosticUnderlineInfo = { undercurl = true, sp = p.muted },
    DiagnosticUnderlineHint = { undercurl = true, sp = p.muted },

    DiagnosticFloatingError = { fg = p.white },
    DiagnosticFloatingWarn = { fg = p.secondary },
    DiagnosticFloatingInfo = { fg = p.secondary },
    DiagnosticFloatingHint = { fg = p.muted },

    LspReferenceText = { bg = p.elevated },
    LspReferenceRead = { bg = p.elevated },
    LspReferenceWrite = { bg = p.border },

    LspInlayHint = { fg = p.muted, italic = true },
    LspCodeLens = { fg = p.muted },
    LspCodeLensSeparator = { fg = p.border },

    LspSignatureActiveParameter = {
      fg = p.white,
      bold = true,
      underline = true,
    },

    ["@lsp.type.class"] = { fg = p.fg },
    ["@lsp.type.function"] = { fg = p.white },
    ["@lsp.type.method"] = { fg = p.white },
    ["@lsp.type.variable"] = { fg = p.fg },
    ["@lsp.type.parameter"] = { fg = p.secondary },
    ["@lsp.type.property"] = { fg = p.fg },
    ["@lsp.type.keyword"] = { fg = p.white },
    ["@lsp.type.type"] = { fg = p.fg },
    ["@lsp.type.enum"] = { fg = p.secondary },
  }
end
