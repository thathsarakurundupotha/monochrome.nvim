# Configuration reference

This document is generated from the Monochrome.nvim configuration modules.

## Basic setup

```lua
require("monochrome").setup({
  variant = "dark",
  contrast = "normal",
  style_preset = "default",
})
```

## Configuration options

| Option | Default | Description |
|---|---|---|
| `contrast` | `"normal"` | Controls the contrast level of the selected palette. |
| `custom_highlights` | `{}` | Adds custom highlight groups or overrides existing ones. |
| `integrations` | `{   auto = true }` | Controls automatic and manual plugin integrations. |
| `style_preset` | `"default"` | Selects the syntax highlighting style preset. |
| `styles` | `{}` | Overrides individual syntax highlighting styles. |
| `transparent_background` | `false` | Enables a transparent editor background. |
| `variant` | `"dark"` | Selects the palette variant: dark, light, or transparent. |

## Palette variants

### dark

| Color | Value |
|---|---|
| `added` | `#b2b2b2` |
| `bg` | `#18181b` |
| `border` | `#3f3f42` |
| `changed` | `#7a7c7d` |
| `deleted` | `#ffffff` |
| `elevated` | `#29292d` |
| `error` | `#ffffff` |
| `fg` | `#e5e7eb` |
| `hint` | `#7a7c7d` |
| `info` | `#b2b2b2` |
| `muted` | `#7a7c7d` |
| `secondary` | `#b2b2b2` |
| `surface` | `#202023` |
| `warning` | `#b2b2b2` |
| `white` | `#ffffff` |

### light

| Color | Value |
|---|---|
| `added` | `#52525b` |
| `bg` | `#ffffff` |
| `border` | `#d4d4d8` |
| `changed` | `#71717a` |
| `deleted` | `#27272a` |
| `elevated` | `#e4e4e7` |
| `error` | `#27272a` |
| `fg` | `#27272a` |
| `hint` | `#71717a` |
| `info` | `#52525b` |
| `muted` | `#71717a` |
| `secondary` | `#52525b` |
| `surface` | `#f4f4f5` |
| `warning` | `#52525b` |
| `white` | `#09090b` |

### transparent

Uses the dark palette with a transparent editor background.

## Style presets

| Preset | Description |
|---|---|
| `default` | Balanced syntax emphasis with selected bold and italic groups. |
| `expressive` | More prominent syntax emphasis using bold and italic styles. |
| `minimal` | Reduced syntax emphasis for a restrained appearance. |

## Plugin integrations

| Integration | Module | Detection path |
|---|---|---|
| `blink` | `monochrome.groups.integrations.blink` | `lua/blink/cmp/init.lua` |
| `flash` | `monochrome.groups.integrations.flash` | `lua/flash/init.lua` |
| `gitsigns` | `monochrome.groups.integrations.gitsigns` | `lua/gitsigns.lua` |
| `lazy` | `monochrome.groups.integrations.lazy` | `lua/lazy/init.lua` |
| `mason` | `monochrome.groups.integrations.mason` | `lua/mason/init.lua` |
| `noice` | `monochrome.groups.integrations.noice` | `lua/noice/init.lua` |
| `notify` | `monochrome.groups.integrations.notify` | `lua/notify/init.lua` |
| `snacks` | `monochrome.groups.integrations.snacks` | `lua/snacks/init.lua` |
| `telescope` | `monochrome.groups.integrations.telescope` | `lua/telescope/init.lua` |
| `trouble` | `monochrome.groups.integrations.trouble` | `lua/trouble/init.lua` |
| `which_key` | `monochrome.groups.integrations.which-key` | `lua/which-key/init.lua` |

## Custom highlights

Custom groups can be supplied through `custom_highlights`.

```lua
require("monochrome").setup({
  custom_highlights = {
    Normal = { fg = "#ffffff" },
    Comment = { fg = "#7a7c7d", italic = true },
  },
})
```

Custom highlights are applied after core and integration groups.
