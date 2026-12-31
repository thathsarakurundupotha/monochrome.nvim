local util = require("monochrome.util")

return function(p, options)
  local styles = options.styles or {}

  local function style(name)
    return styles[name] or {}
  end

  return {
    Comment = {
      fg = p.muted,
      italic = style("comments").italic or false,
    },

    Constant = { fg = p.secondary },
    String = { fg = p.secondary },
    Character = { fg = p.secondary },
    Number = { fg = p.fg },
    Boolean = { fg = p.white, bold = true },
    Float = { fg = p.fg },

    Identifier = { fg = p.fg },
    Function = {
      fg = p.white,
      bold = style("functions").bold or false,
    },

    Statement = { fg = p.fg },
    Conditional = {
      fg = p.white,
      bold = style("conditionals").bold or false,
    },
    Repeat = { fg = p.white },
    Label = { fg = p.secondary },
    Operator = { fg = p.secondary },
    Keyword = {
      fg = p.white,
      bold = style("keywords").bold or false,
    },
    Exception = { fg = p.white },

    PreProc = { fg = p.secondary },
    Include = { fg = p.white },
    Define = { fg = p.white },
    Macro = { fg = p.secondary },
    PreCondit = { fg = p.secondary },

    Type = {
      fg = p.fg,
      bold = style("types").bold or false,
    },
    StorageClass = { fg = p.white },
    Structure = { fg = p.secondary },
    Typedef = { fg = p.fg },

    Special = { fg = p.secondary },
    SpecialChar = { fg = p.secondary },
    Tag = { fg = p.white },
    Delimiter = { fg = p.muted },
    SpecialComment = { fg = p.muted, italic = true },
    Debug = { fg = p.secondary },

    Underlined = { underline = true },
    Bold = { bold = true },
    Italic = { italic = true },

    Error = { fg = p.white, bold = true },
    Todo = { fg = p.bg, bg = p.secondary, bold = true },
  }
end
