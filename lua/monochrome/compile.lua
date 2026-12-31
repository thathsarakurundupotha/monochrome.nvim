local util = require("monochrome.util")
local groups = require("monochrome.groups")
local coverage = require("monochrome.diagnostics.coverage")

local M = {}

local core_modules = {
  "editor",
  "syntax",
  "treesitter",
  "lsp",
}

function M.compile(palette, options)
  local highlights = {}
  local registry = coverage.create()

  -- Compile core modules.
  for _, name in ipairs(core_modules) do
    local module = require("monochrome.core." .. name)
    local result = module(palette, options)

    coverage.register(registry, result, "core/" .. name)

    highlights = util.merge(highlights, result)
  end

  -- Compile plugin integrations.
  local integration_highlights = groups.compile(palette, options, registry)

  highlights = util.merge(highlights, integration_highlights)

  -- User-defined highlights.
  local custom = options.custom_highlights or {}

  coverage.register(registry, custom, "custom")

  highlights = util.merge(highlights, custom)

  M.last_registry = registry
  M.last_highlights = highlights

  return highlights
end

function M.apply(highlights)
  util.set_highlights(highlights)

  if M.last_registry then
    coverage.mark_applied(M.last_registry, highlights)
  end
end

function M.get_coverage()
  if not M.last_registry then
    return nil
  end

  return coverage.analyze(M.last_registry)
end

function M.get_registry()
  return M.last_registry
end

return M
