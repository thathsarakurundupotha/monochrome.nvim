local styles = require("monochrome.styles")

local M = {}

M.defaults = {
  variant = "dark",
  contrast = "normal",
  style_preset = "default",

  transparent_background = false,

  styles = {},

  integrations = {
    auto = true,
  },

  custom_highlights = {},
}

M.options = vim.deepcopy(M.defaults)

M.option_docs = {
  variant = "Selects the palette variant: dark, light, or transparent.",
  contrast = "Controls the contrast level of the selected palette.",
  style_preset = "Selects the syntax highlighting style preset.",
  transparent_background = "Enables a transparent editor background.",
  styles = "Overrides individual syntax highlighting styles.",
  integrations = "Controls automatic and manual plugin integrations.",
  custom_highlights = "Adds custom highlight groups or overrides existing ones.",
}

function M.setup(options)
  M.options = vim.tbl_deep_extend("force", vim.deepcopy(M.defaults), M.options, options or {})

  local resolved = vim.deepcopy(M.options)

  resolved.styles = styles.get(resolved.style_preset, resolved.styles)

  return resolved
end

function M.get()
  local resolved = vim.deepcopy(M.options)

  resolved.styles = styles.get(resolved.style_preset, resolved.styles)

  return resolved
end

function M.reset()
  M.options = vim.deepcopy(M.defaults)
  return M.options
end

return M
