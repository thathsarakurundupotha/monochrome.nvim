# Monochrome.nvim

<p align="center">
  <strong>A monochrome colorscheme for Neovim.</strong>
  <br>
  Minimal colors. Consistent interfaces. Distraction-free coding.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Neovim-0.9%2B-18181b?style=for-the-badge&logo=neovim&logoColor=white" alt="Neovim">
  <img src="https://img.shields.io/badge/Palette-Monochrome-29292d?style=for-the-badge" alt="Monochrome palette">
  <img src="https://img.shields.io/badge/License-MIT-3f3f42?style=for-the-badge" alt="MIT">
</p>

---

## Overview

**Monochrome.nvim** is a minimalist, monochromatic colorscheme for Neovim, designed to bring visual consistency to the editor and its surrounding ecosystem.

Built around a carefully selected grayscale palette, it removes unnecessary color distractions while preserving visual hierarchy through contrast, typography, and subtle tonal differences.

The goal is simple:

> If it can be customised, it can be monochromed.

Monochrome.nvim aims to provide a consistent visual experience across Neovim's built-in features, syntax highlighting, language servers, and third-party plugins.

## Preview

<p align="center">
  <sub>Default</sub>
</p>

<p align="center">
  <img src="screenshots/monochrome.png" alt="Monochrome.nvim dark theme preview" width="900">
</p>

<p align="center">
  <sub>Monochrome Light</sub>
</p>


<p align="center">
  <img src="screenshots/monochrome-light.png" alt="Monochrome.nvim dark theme preview" width="900">
</p>

<p align="center">
  <sub>Monochrome Transparent</sub>
</p>

<p align="center">
  <img src="screenshots/monochrome-transparent.png" alt="Monochrome.nvim dark theme preview" width="900">
</p>

## Features

- **Monochromatic palette** — carefully selected grayscale tones.
- **Multiple variants** — dark, light, and transparent modes.
- **Contrast options** — normal and high-contrast configurations.
- **Style presets** — default, minimal, and expressive syntax styles.
- **Treesitter support** — consistent syntax highlighting.
- **LSP support** — diagnostics, references, semantic tokens, and inlay hints.
- **Plugin integrations** — dedicated highlight groups for popular plugins.
- **Custom highlights** — override or extend existing highlight definitions.
- **Diagnostics** — inspect highlight coverage and missing groups.
- **Modular architecture** — separated palette, core groups, and integrations.

## Palette

The theme is built around a neutral grayscale palette.

| Color | Hex | Purpose |
|:--|:--|:--|
| Background | `#18181b` | Main editor background |
| Surface | `#202023` | Secondary surfaces |
| Elevated | `#29292d` | Elevated elements |
| Border | `#3f3f42` | Borders and separators |
| Muted | `#7a7c7d` | Subdued elements |
| Secondary | `#b2b2b2` | Secondary text |
| Foreground | `#e5e7eb` | Primary text |
| White | `#ffffff` | High-emphasis elements |

## Installation

### lazy.nvim

```lua
{
  "thathsarakurundupotha/monochrome.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("monochrome").setup({
      variant = "dark",
      contrast = "normal",
      style_preset = "default",
    })

    vim.cmd.colorscheme("monochrome")
  end,
}
```

### Manual installation

Clone the repository into your Neovim package directory:

```bash
git clone https://github.com/thathsarakurundupotha/monochrome.nvim \
  ~/.local/share/nvim/site/pack/plugins/start/monochrome.nvim
```

Then add:

```lua
require("monochrome").setup()
vim.cmd.colorscheme("monochrome")
```

## Configuration

Monochrome.nvim provides a flexible configuration interface.

### Basic configuration

```lua
require("monochrome").setup({
  variant = "dark",
  contrast = "normal",
  style_preset = "default",
})
```

### Variants

| Variant | Description |
|:--|:--|
| `dark` | Default dark monochrome palette |
| `light` | Light monochrome palette |
| `transparent` | Dark palette with transparent editor background |

You can also load variants through their colorscheme names:

```vim
:colorscheme monochrome
:colorscheme monochrome-light
:colorscheme monochrome-transparent
```

### Contrast

```lua
require("monochrome").setup({
  contrast = "high",
})
```

Available options:

- `normal`
- `high`

### Style presets

Choose how syntax elements are visually emphasised.

| Preset | Description |
|:--|:--|
| `default` | Balanced bold and italic emphasis |
| `minimal` | Reduced syntax emphasis |
| `expressive` | More prominent bold and italic styling |

```lua
require("monochrome").setup({
  style_preset = "minimal",
})
```

### Custom styles

Individual syntax styles can be overridden:

```lua
require("monochrome").setup({
  styles = {
    comments = { "italic" },
    functions = { "bold", "italic" },
    keywords = { "bold" },
    strings = {},
    variables = {},
    types = { "bold" },
  },
})
```

### Custom highlights

You can define your own highlight groups or override existing ones:

```lua
require("monochrome").setup({
  custom_highlights = {
    Normal = {
      fg = "#ffffff",
    },

    Comment = {
      fg = "#7a7c7d",
      italic = true,
    },
  },
})
```

## Plugin integrations

Monochrome.nvim includes dedicated highlight definitions for the following plugins:

| Plugin | Integration |
|:--|:--|
| [blink.cmp](https://github.com/Saghen/blink.cmp) | Completion |
| [Telescope](https://github.com/nvim-telescope/telescope.nvim) | Fuzzy finder |
| [Snacks.nvim](https://github.com/folke/snacks.nvim) | UI components |
| [which-key.nvim](https://github.com/folke/which-key.nvim) | Keybinding hints |
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | Git indicators |
| [lazy.nvim](https://github.com/folke/lazy.nvim) | Plugin manager |
| [mason.nvim](https://github.com/mason-org/mason.nvim) | LSP tool installer |
| [trouble.nvim](https://github.com/folke/trouble.nvim) | Diagnostics and lists |
| [flash.nvim](https://github.com/folke/flash.nvim) | Navigation |
| [noice.nvim](https://github.com/folke/noice.nvim) | UI and messages |
| [nvim-notify](https://github.com/rcarriga/nvim-notify) | Notifications |

Integrations are automatically detected by default.

You can also control them individually:

```lua
require("monochrome").setup({
  integrations = {
    auto = true,

    blink = true,
    telescope = true,
    snacks = true,
    which_key = true,
    gitsigns = true,
  },
})
```

Set an integration to `false` to disable it.

## Diagnostics

Monochrome.nvim includes a built-in highlight diagnostics system.

Run:

```vim
:MonochromeHealth
```

Or access it through Lua:

```lua
require("monochrome").check()
```

The diagnostics system provides information about:

- Defined highlight groups.
- Applied highlight groups.
- Missing expected highlight groups.
- Duplicate highlight definitions.

## Documentation

For the complete configuration reference, see:

- [Configuration reference](docs/generated/configuration.md)
- [Neovim help documentation](doc/monochrome.txt)

Inside Neovim:

```vim
:help monochrome
```

## Project structure

```text
monochrome.nvim/
├── colors/
├── lua/
│   └── monochrome/
│       ├── core/
│       ├── groups/
│       │   └── integrations/
│       └── diagnostics/
├── scripts/
├── docs/
│   └── generated/
├── doc/
├── tests/
├── README.md
├── LICENSE
└── stylua.toml
```

The project follows a modular architecture:

- `core/` — built-in Neovim highlight groups.
- `groups/` — third-party plugin integrations.
- `diagnostics/` — highlight coverage and reporting.
- `palette.lua` — palette variants and contrast adjustments.
- `styles.lua` — syntax style presets.
- `compile.lua` — combines highlight definitions.
- `config.lua` — user configuration.

## Development

Clone the repository:

```bash
git clone https://github.com/thathsarakurundupotha/monochrome.nvim
cd monochrome.nvim
```

### Generate documentation

```bash
nvim --headless -u NONE -l scripts/generate-docs.lua
```

### Run tests

```bash
nvim --headless -u tests/minimal_init.lua -l tests/run.lua
```

### Formatting

The project uses [StyLua](https://github.com/JohnnyMorganz/StyLua) for Lua formatting.

```bash
stylua .
```

## Contributing

Contributions, suggestions, and improvements are welcome.

If you would like to add an integration or improve an existing one:

1. Keep highlight definitions modular.
2. Follow the existing monochromatic palette.
3. Avoid unnecessary accent colours.
4. Maintain consistency across plugin interfaces.
5. Include appropriate tests where possible.

## License

Monochrome.nvim is licensed under the [MIT License](LICENSE).

You are free to use, modify, distribute, and adapt this project, subject to the conditions of the MIT License.

---

<p align="center">
  <strong>MONOCHROME.NVIM</strong>
  <br>
  <sub>Less colour. More focus.</sub>
</p>
