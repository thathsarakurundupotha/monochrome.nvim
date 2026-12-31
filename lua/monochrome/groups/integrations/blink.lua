local M = {}

function M.setup(p)
  return {
    -- Completion menu
    BlinkCmpMenu = {
      fg = p.fg,
      bg = p.surface,
    },

    BlinkCmpMenuBorder = {
      fg = p.border,
      bg = p.surface,
    },

    BlinkCmpMenuSelection = {
      fg = p.white,
      bg = p.border,
      bold = true,
    },

    -- Completion labels
    BlinkCmpLabel = {
      fg = p.fg,
    },

    BlinkCmpLabelMatch = {
      fg = p.white,
      bold = true,
    },

    BlinkCmpLabelDetail = {
      fg = p.muted,
    },

    BlinkCmpLabelDescription = {
      fg = p.muted,
      italic = true,
    },

    -- Completion kinds
    BlinkCmpKind = {
      fg = p.secondary,
    },

    BlinkCmpKindClass = {
      fg = p.secondary,
    },

    BlinkCmpKindFunction = {
      fg = p.white,
      bold = true,
    },

    BlinkCmpKindVariable = {
      fg = p.fg,
    },

    BlinkCmpKindKeyword = {
      fg = p.white,
      bold = true,
    },

    -- Documentation window
    BlinkCmpDoc = {
      fg = p.fg,
      bg = p.surface,
    },

    BlinkCmpDocBorder = {
      fg = p.border,
      bg = p.surface,
    },

    -- Signature help
    BlinkCmpSignatureHelp = {
      fg = p.fg,
      bg = p.surface,
    },

    BlinkCmpSignatureHelpBorder = {
      fg = p.border,
      bg = p.surface,
    },

    -- Source information
    BlinkCmpSource = {
      fg = p.muted,
    },

    BlinkCmpGhostText = {
      fg = p.muted,
      italic = true,
    },
  }
end

return M
