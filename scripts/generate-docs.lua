-- scripts/generate-docs.lua

local root = vim.fn.getcwd()
vim.opt.rtp:prepend(root)

local config = require("monochrome.config")
local styles = require("monochrome.styles")
local groups = require("monochrome.groups")
local palette = require("monochrome.palette")

local function write_file(path, content)
  local directory = vim.fn.fnamemodify(path, ":h")
  vim.fn.mkdir(directory, "p")

  local file = assert(io.open(path, "w"))
  file:write(content)
  file:close()

  print("Generated: " .. path)
end

local function sorted_keys(tbl)
  local result = {}

  for key in pairs(tbl) do
    table.insert(result, key)
  end

  table.sort(result)
  return result
end

local function escape_markdown(value)
  return tostring(value):gsub("|", "\\|"):gsub("\n", " ")
end

local function markdown()
  local lines = {
    "# Configuration reference",
    "",
    "This document is generated from the Monochrome.nvim configuration modules.",
    "",
    "## Basic setup",
    "",
    "```lua",
    'require("monochrome").setup({',
    '  variant = "dark",',
    '  contrast = "normal",',
    '  style_preset = "default",',
    "})",
    "```",
    "",
    "## Configuration options",
    "",
    "| Option | Default | Description |",
    "|---|---|---|",
  }

  for _, key in ipairs(sorted_keys(config.defaults)) do
    local default = vim.inspect(config.defaults[key])
    local description = config.option_docs[key] or "No description available."

    table.insert(
      lines,
      string.format("| `%s` | `%s` | %s |", key, escape_markdown(default), escape_markdown(description))
    )
  end

  table.insert(lines, "")
  table.insert(lines, "## Palette variants")
  table.insert(lines, "")

  for _, variant in ipairs({ "dark", "light" }) do
    local colors = palette.variants[variant]

    if colors then
      table.insert(lines, "### " .. variant)
      table.insert(lines, "")
      table.insert(lines, "| Color | Value |")
      table.insert(lines, "|---|---|")

      for _, color in ipairs(sorted_keys(colors)) do
        table.insert(lines, string.format("| `%s` | `%s` |", color, colors[color]))
      end

      table.insert(lines, "")
    end
  end

  table.insert(lines, "### transparent")
  table.insert(lines, "")
  table.insert(lines, "Uses the dark palette with a transparent editor background.")
  table.insert(lines, "")

  table.insert(lines, "## Style presets")
  table.insert(lines, "")
  table.insert(lines, "| Preset | Description |")
  table.insert(lines, "|---|---|")

  for _, name in ipairs(sorted_keys(styles.presets)) do
    local description = styles.descriptions[name] or "No description available."

    table.insert(lines, string.format("| `%s` | %s |", name, escape_markdown(description)))
  end

  table.insert(lines, "")
  table.insert(lines, "## Plugin integrations")
  table.insert(lines, "")
  table.insert(lines, "| Integration | Module | Detection path |")
  table.insert(lines, "|---|---|---|")

  local integrations = groups.available()

  for _, name in ipairs(sorted_keys(integrations)) do
    local integration = integrations[name]

    table.insert(lines, string.format("| `%s` | `%s` | `%s` |", name, integration.module, integration.path))
  end

  table.insert(lines, "")
  table.insert(lines, "## Custom highlights")
  table.insert(lines, "")
  table.insert(lines, "Custom groups can be supplied through `custom_highlights`.")
  table.insert(lines, "")
  table.insert(lines, "```lua")
  table.insert(lines, 'require("monochrome").setup({')
  table.insert(lines, "  custom_highlights = {")
  table.insert(lines, '    Normal = { fg = "#ffffff" },')
  table.insert(lines, '    Comment = { fg = "#7a7c7d", italic = true },')
  table.insert(lines, "  },")
  table.insert(lines, "})")
  table.insert(lines, "```")
  table.insert(lines, "")
  table.insert(lines, "Custom highlights are applied after core and integration groups.")
  table.insert(lines, "")

  return table.concat(lines, "\n")
end

local function vim_help()
  local lines = {
    "*monochrome.txt*  Monochrome.nvim",
    "",
    "MONOCHROME.NVIM                                      *monochrome*",
    "",
    "A minimal monochrome colorscheme for Neovim.",
    "",
    "CONTENTS                                                  *monochrome-contents*",
    "",
    "  1. Setup ........................ |monochrome-setup|",
    "  2. Configuration ................ |monochrome-config|",
    "  3. Variants ..................... |monochrome-variants|",
    "  4. Style presets ................ |monochrome-styles|",
    "  5. Integrations ................. |monochrome-integrations|",
    "  6. Diagnostics .................. |monochrome-diagnostics|",
    "",
    "1. SETUP                                                  *monochrome-setup*",
    "",
    "    :colorscheme monochrome",
    "",
    "Or configure the theme using Lua:",
    "",
    "    require('monochrome').setup({",
    "      variant = 'dark',",
    "      contrast = 'normal',",
    "      style_preset = 'default',",
    "    })",
    "",
    "2. CONFIGURATION                                         *monochrome-config*",
    "",
  }

  for _, key in ipairs(sorted_keys(config.defaults)) do
    table.insert(lines, "    " .. key)
    table.insert(lines, "        " .. (config.option_docs[key] or "No description available."))
    table.insert(lines, "")
  end

  vim.list_extend(lines, {
    "3. VARIANTS                                              *monochrome-variants*",
    "",
    "    dark         Dark monochrome palette.",
    "    light        Light monochrome palette.",
    "    transparent  Dark palette with transparent background.",
    "",
    "4. STYLE PRESETS                                          *monochrome-styles*",
    "",
  })

  for _, name in ipairs(sorted_keys(styles.presets)) do
    table.insert(lines, "    " .. name)
    table.insert(lines, "        " .. (styles.descriptions[name] or "No description available."))
    table.insert(lines, "")
  end

  vim.list_extend(lines, {
    "5. INTEGRATIONS                                      *monochrome-integrations*",
    "",
  })

  for _, name in ipairs(sorted_keys(groups.available())) do
    table.insert(lines, "    " .. name)
  end

  vim.list_extend(lines, {
    "",
    "6. DIAGNOSTICS                                        *monochrome-diagnostics*",
    "",
    "Run the highlight diagnostics:",
    "",
    "    :MonochromeHealth",
    "",
    "Or:",
    "",
    "    require('monochrome').check()",
    "",
    " vim:tw=78:ts=8:noet:ft=help:norl:",
  })

  return table.concat(lines, "\n")
end

-- Validate that the palette module is available.
assert(palette.get("dark", "normal"))

write_file(root .. "/docs/generated/configuration.md", markdown())

write_file(root .. "/doc/monochrome.txt", vim_help())

print("Documentation generation complete.")
