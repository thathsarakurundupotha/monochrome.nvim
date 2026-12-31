local M = {}

function M.setup(p)
  return {
    FlashBackdrop = { fg = p.muted },
    FlashMatch = { fg = p.white, bg = p.border },
    FlashCurrent = {
      fg = p.bg,
      bg = p.white,
      bold = true,
    },
    FlashLabel = {
      fg = p.bg,
      bg = p.white,
      bold = true,
    },
    FlashPrompt = { fg = p.fg, bg = p.surface },
  }
end

return M
