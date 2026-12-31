local M = {}

M.presets = {
  default = {
    comments = { "italic" },
    conditionals = { "bold" },
    functions = { "bold" },
    keywords = { "bold" },
    strings = {},
    variables = {},
    types = { "bold" },
  },

  minimal = {
    comments = { "italic" },
    conditionals = {},
    functions = {},
    keywords = {},
    strings = {},
    variables = {},
    types = {},
  },

  expressive = {
    comments = { "italic" },
    conditionals = { "bold" },
    functions = { "bold", "italic" },
    keywords = { "bold" },
    strings = { "italic" },
    variables = {},
    types = { "bold", "italic" },
  },
}

M.descriptions = {
  default = "Balanced syntax emphasis with selected bold and italic groups.",

  minimal = "Reduced syntax emphasis for a restrained appearance.",

  expressive = "More prominent syntax emphasis using bold and italic styles.",
}

function M.get(preset, overrides)
  preset = preset or "default"

  local selected = M.presets[preset]

  assert(selected, "Monochrome: unknown style preset '" .. preset .. "'")

  return vim.tbl_deep_extend("force", vim.deepcopy(selected), overrides or {})
end

return M
