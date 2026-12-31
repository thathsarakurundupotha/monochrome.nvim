return function(p, options)
  return {
    ["@variable"] = { fg = p.fg },
    ["@variable.builtin"] = { fg = p.secondary, italic = true },
    ["@variable.parameter"] = { fg = p.secondary },
    ["@variable.member"] = { fg = p.fg },

    ["@constant"] = { fg = p.secondary },
    ["@constant.builtin"] = { fg = p.white },
    ["@constant.macro"] = { fg = p.secondary },

    ["@module"] = { fg = p.fg },
    ["@label"] = { fg = p.secondary },

    ["@string"] = { fg = p.secondary },
    ["@string.documentation"] = { fg = p.muted, italic = true },
    ["@string.escape"] = { fg = p.white },
    ["@string.special"] = { fg = p.secondary },

    ["@character"] = { fg = p.secondary },
    ["@number"] = { fg = p.fg },
    ["@number.float"] = { fg = p.fg },
    ["@boolean"] = { fg = p.white, bold = true },

    ["@function"] = { fg = p.white, bold = true },
    ["@function.builtin"] = { fg = p.secondary },
    ["@function.call"] = { fg = p.white },
    ["@function.method"] = { fg = p.white },
    ["@function.method.call"] = { fg = p.white },
    ["@constructor"] = { fg = p.fg, bold = true },

    ["@keyword"] = { fg = p.white, bold = true },
    ["@keyword.function"] = { fg = p.white },
    ["@keyword.operator"] = { fg = p.secondary },
    ["@keyword.return"] = { fg = p.white, bold = true },
    ["@conditional"] = { fg = p.white },
    ["@repeat"] = { fg = p.white },
    ["@exception"] = { fg = p.white },

    ["@operator"] = { fg = p.secondary },
    ["@punctuation"] = { fg = p.muted },
    ["@punctuation.bracket"] = { fg = p.secondary },
    ["@punctuation.delimiter"] = { fg = p.muted },
    ["@punctuation.special"] = { fg = p.white },

    ["@type"] = { fg = p.fg },
    ["@type.builtin"] = { fg = p.secondary },
    ["@type.definition"] = { fg = p.fg, bold = true },
    ["@attribute"] = { fg = p.secondary },
    ["@property"] = { fg = p.fg },

    ["@tag"] = { fg = p.white },
    ["@tag.attribute"] = { fg = p.secondary },
    ["@tag.delimiter"] = { fg = p.muted },

    ["@comment"] = { fg = p.muted, italic = true },
    ["@comment.todo"] = { fg = p.white, bold = true },
    ["@comment.error"] = { fg = p.white, bold = true },
    ["@comment.warning"] = { fg = p.secondary, bold = true },

    ["@markup.heading"] = { fg = p.white, bold = true },
    ["@markup.strong"] = { fg = p.white, bold = true },
    ["@markup.italic"] = { fg = p.fg, italic = true },
    ["@markup.strikethrough"] = { fg = p.muted, strikethrough = true },
    ["@markup.underline"] = { underline = true },
    ["@markup.link"] = { fg = p.secondary, underline = true },
    ["@markup.raw"] = { fg = p.secondary },
    ["@markup.list"] = { fg = p.secondary },
  }
end
