local M = {}

M.variants = {
  dark = {
    bg = "#18181b",
    surface = "#202023",
    elevated = "#29292d",
    border = "#3f3f42",
    muted = "#7a7c7d",
    secondary = "#b2b2b2",
    fg = "#e5e7eb",
    white = "#ffffff",

    error = "#ffffff",
    warning = "#b2b2b2",
    info = "#b2b2b2",
    hint = "#7a7c7d",

    added = "#b2b2b2",
    changed = "#7a7c7d",
    deleted = "#ffffff",
  },

  light = {
    bg = "#ffffff",
    surface = "#f4f4f5",
    elevated = "#e4e4e7",
    border = "#d4d4d8",
    muted = "#71717a",
    secondary = "#52525b",
    fg = "#27272a",
    white = "#09090b",

    error = "#27272a",
    warning = "#52525b",
    info = "#52525b",
    hint = "#71717a",

    added = "#52525b",
    changed = "#71717a",
    deleted = "#27272a",
  },
}

local contrast_adjustments = {
  dark = {
    high = {
      muted = "#b2b2b2",
      secondary = "#e5e7eb",
      border = "#7a7c7d",
    },
  },

  light = {
    high = {
      muted = "#52525b",
      secondary = "#27272a",
      border = "#71717a",
    },
  },
}

function M.get(variant, contrast)
  variant = variant or "dark"
  contrast = contrast or "normal"

  local selected = M.variants[variant]

  assert(selected, "Monochrome: unknown palette variant '" .. variant .. "'")

  local palette = vim.deepcopy(selected)

  local adjustments = contrast_adjustments[variant]

  if contrast == "high" and adjustments then
    palette = vim.tbl_deep_extend("force", palette, adjustments.high)
  elseif contrast ~= "normal" then
    error("Monochrome: unknown contrast '" .. contrast .. "'")
  end

  return palette
end

return M
