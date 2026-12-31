local M = {}

function M.setup(p)
  return {
    -- Gutter signs
    GitSignsAdd = { fg = p.secondary },
    GitSignsChange = { fg = p.muted },
    GitSignsDelete = { fg = p.white },

    GitSignsAddNr = { fg = p.secondary },
    GitSignsChangeNr = { fg = p.muted },
    GitSignsDeleteNr = { fg = p.white },

    GitSignsAddLn = { bg = p.surface },
    GitSignsChangeLn = { bg = p.surface },
    GitSignsDeleteLn = { bg = p.elevated },

    -- Current line blame
    GitSignsCurrentLineBlame = {
      fg = p.muted,
      italic = true,
    },

    -- Preview and word diffs
    GitSignsAddInline = { bg = p.surface },
    GitSignsChangeInline = { bg = p.elevated },
    GitSignsDeleteInline = { fg = p.white, bg = p.elevated },

    GitSignsAddPreview = { fg = p.secondary, bg = p.surface },
    GitSignsDeletePreview = { fg = p.white, bg = p.surface },
  }
end

return M
