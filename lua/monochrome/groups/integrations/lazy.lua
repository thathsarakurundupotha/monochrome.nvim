local M = {}

function M.setup(p)
  return {
    LazyNormal = { fg = p.fg, bg = p.bg },
    LazyButton = { fg = p.secondary, bg = p.surface },
    LazyButtonActive = {
      fg = p.white,
      bg = p.border,
      bold = true,
    },

    LazyH1 = {
      fg = p.bg,
      bg = p.white,
      bold = true,
    },

    LazyH2 = { fg = p.white, bold = true },
    LazyComment = { fg = p.muted, italic = true },
    LazyCommit = { fg = p.secondary },
    LazyCommitType = { fg = p.white },
    LazyDimmed = { fg = p.muted },
    LazyDir = { fg = p.secondary },
    LazyError = { fg = p.white, bold = true },
    LazyInfo = { fg = p.secondary },
    LazyNoCond = { fg = p.muted },
    LazyProgressDone = { fg = p.white },
    LazyProgressTodo = { fg = p.border },
    LazySpecial = { fg = p.secondary },
    LazyTaskOutput = { fg = p.fg },
    LazyUrl = { fg = p.secondary, underline = true },
    LazyValue = { fg = p.fg },
  }
end

return M
