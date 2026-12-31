local M = {}

local config = require("monochrome.config")
local palettes = require("monochrome.palette")
local compile = require("monochrome.compile")

local function apply(options)
  local variant = options.variant

  -- Transparent is a presentation mode of the dark palette.
  if variant == "transparent" then
    options.transparent_background = true
    variant = "dark"
  end

  local palette = palettes.get(variant, options.contrast)

  vim.cmd("highlight clear")

  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.background = variant == "light" and "light" or "dark"

  vim.g.colors_name = options.variant == "transparent" and "monochrome-transparent"
    or options.variant == "light" and "monochrome-light"
    or "monochrome"

  local highlights = compile.compile(palette, options)

  compile.apply(highlights)

  require("monochrome.diagnostics").setup()

  local terminal_colors = require("monochrome.core.terminal")(palette)

  for i, color in ipairs(terminal_colors) do
    vim.g["terminal_color_" .. (i - 1)] = color
  end

  return highlights
end

function M.setup(options)
  local resolved = config.setup(options)
  return apply(resolved)
end

function M.load(options)
  return M.setup(options)
end

function M.get_config()
  return config.get()
end

function M.get_palette()
  local options = config.get()

  local variant = options.variant == "transparent" and "dark" or options.variant

  return palettes.get(variant, options.contrast)
end

function M.compile()
  local options = config.get()

  local variant = options.variant == "transparent" and "dark" or options.variant

  return compile.compile(palettes.get(variant, options.contrast), options)
end

function M.check()
  return require("monochrome.diagnostics").run()
end

return M
