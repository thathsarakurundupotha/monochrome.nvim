local M = {}

function M.setup(p)
  return {
    TelescopeNormal = {
      fg = p.fg,
      bg = p.surface,
    },

    TelescopeBorder = {
      fg = p.border,
      bg = p.surface,
    },

    TelescopeTitle = {
      fg = p.white,
      bg = p.surface,
      bold = true,
    },

    TelescopePromptNormal = {
      fg = p.white,
      bg = p.elevated,
    },

    TelescopePromptBorder = {
      fg = p.border,
      bg = p.elevated,
    },

    TelescopePromptTitle = {
      fg = p.white,
      bg = p.elevated,
      bold = true,
    },

    TelescopeSelection = {
      fg = p.white,
      bg = p.border,
      bold = true,
    },

    TelescopeMatching = {
      fg = p.white,
      bold = true,
    },

    TelescopeResultsTitle = {
      fg = p.secondary,
      bg = p.surface,
    },

    TelescopePreviewTitle = {
      fg = p.white,
      bg = p.surface,
      bold = true,
    },
  }
end

return M
