local monochrome = require("monochrome")

local passed = 0

local function test(name, callback)
  local ok, err = pcall(callback)

  if ok then
    passed = passed + 1
    print("PASS: " .. name)
  else
    print("FAIL: " .. name)
    print(err)
    vim.cmd("cquit 1")
  end
end

test("loads the palette", function()
  local palette = monochrome.get_palette()

  assert(palette.bg == "#18181b")
  assert(palette.white == "#ffffff")
end)

test("loads default configuration", function()
  local options = monochrome.get_config()

  assert(options.transparent_background == false)
  assert(options.integrations.auto == true)
end)

test("compiles core highlights", function()
  local highlights = monochrome.compile()

  assert(highlights.Normal ~= nil)
  assert(highlights.Comment ~= nil)
  assert(highlights.Function ~= nil)
  assert(highlights.DiagnosticError ~= nil)
end)

test("loads the colorscheme", function()
  monochrome.setup({
    integrations = {
      auto = false,
    },
  })

  assert(vim.g.colors_name == "monochrome")

  local normal = vim.api.nvim_get_hl(0, {
    name = "Normal",
    link = false,
  })

  assert(normal.fg ~= nil)
  assert(normal.bg ~= nil)
end)

test("applies custom highlights", function()
  monochrome.setup({
    integrations = {
      auto = false,
    },

    custom_highlights = {
      MonochromeTest = {
        fg = "#ffffff",
        bold = true,
      },
    },
  })

  local group = vim.api.nvim_get_hl(0, {
    name = "MonochromeTest",
    link = false,
  })

  assert(group.fg ~= nil)
  assert(group.bold == true)
end)

test("preserves configuration when reloaded", function()
  monochrome.setup({
    integrations = {
      auto = false,
    },

    custom_highlights = {
      MonochromeTest = {
        bold = true,
      },
    },
  })

  monochrome.load()

  assert(monochrome.get_config().integrations.auto == false)

  assert(monochrome.get_config().custom_highlights.MonochromeTest.bold == true)
end)

test("loads dark palette", function()
  local palette = require("monochrome.palette").get("dark")

  assert(palette.bg == "#18181b")
end)

test("loads light palette", function()
  local palette = require("monochrome.palette").get("light")

  assert(palette.bg == "#ffffff")
end)

test("loads high contrast palette", function()
  local palette = require("monochrome.palette").get("dark", "high")

  assert(palette.muted == "#b2b2b2")
end)

test("loads minimal style preset", function()
  local styles = require("monochrome.styles").get("minimal")

  assert(#styles.functions == 0)
end)

test("loads expressive style preset", function()
  local styles = require("monochrome.styles").get("expressive")

  assert(vim.tbl_contains(styles.functions, "italic"))
end)

test("loads light colorscheme", function()
  monochrome.setup({
    variant = "light",
    integrations = { auto = false },
  })

  assert(vim.g.colors_name == "monochrome-light")
  assert(vim.o.background == "light")
end)

test("loads transparent colorscheme", function()
  monochrome.setup({
    variant = "transparent",
    integrations = { auto = false },
  })

  assert(vim.g.colors_name == "monochrome-transparent")

  local normal = vim.api.nvim_get_hl(0, {
    name = "Normal",
    link = false,
  })

  assert(normal.bg == nil)
end)

print("")
print("Monochrome.nvim: " .. passed .. " tests passed.")
vim.cmd("qa!")
