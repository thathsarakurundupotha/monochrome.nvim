local M = {}

local integrations = {
  blink = {
    module = "monochrome.groups.integrations.blink",
    path = "lua/blink/cmp/init.lua",
  },

  telescope = {
    module = "monochrome.groups.integrations.telescope",
    path = "lua/telescope/init.lua",
  },

  snacks = {
    module = "monochrome.groups.integrations.snacks",
    path = "lua/snacks/init.lua",
  },

  which_key = {
    module = "monochrome.groups.integrations.which-key",
    path = "lua/which-key/init.lua",
  },

  gitsigns = {
    module = "monochrome.groups.integrations.gitsigns",
    path = "lua/gitsigns.lua",
  },

  lazy = {
    module = "monochrome.groups.integrations.lazy",
    path = "lua/lazy/init.lua",
  },

  mason = {
    module = "monochrome.groups.integrations.mason",
    path = "lua/mason/init.lua",
  },

  trouble = {
    module = "monochrome.groups.integrations.trouble",
    path = "lua/trouble/init.lua",
  },

  flash = {
    module = "monochrome.groups.integrations.flash",
    path = "lua/flash/init.lua",
  },

  noice = {
    module = "monochrome.groups.integrations.noice",
    path = "lua/noice/init.lua",
  },

  notify = {
    module = "monochrome.groups.integrations.notify",
    path = "lua/notify/init.lua",
  },
}

local function is_available(path)
  return #vim.api.nvim_get_runtime_file(path, false) > 0
end

local function should_load(name, integration, options)
  local settings = options.integrations or {}
  local setting = settings[name]

  -- Explicit false always disables an integration.
  if setting == false then
    return false
  end

  -- Explicit true always enables an integration.
  if setting == true then
    return true
  end

  -- Otherwise, use automatic detection.
  return settings.auto ~= false and is_available(integration.path)
end

local function get_highlights(module, palette, options)
  -- Support integration modules that return a function.
  if type(module) == "function" then
    return module(palette, options)
  end

  -- Also support modules that return a setup table.
  if type(module) == "table" then
    if type(module.setup) == "function" then
      return module.setup(palette, options)
    end

    return module
  end

  error("Integration must return a function or highlight table")
end

function M.compile(palette, options, registry)
  local highlights = {}

  for name, integration in pairs(integrations) do
    if should_load(name, integration, options) then
      local ok, module = pcall(require, integration.module)

      if ok then
        local success, groups = pcall(get_highlights, module, palette, options)

        if success and type(groups) == "table" then
          if registry then
            require("monochrome.diagnostics.coverage").register(registry, groups, "integration/" .. name)
          end

          highlights = vim.tbl_deep_extend("force", highlights, groups)
        else
          vim.notify("Monochrome: failed to compile " .. name .. ": " .. tostring(groups), vim.log.levels.WARN)
        end
      else
        vim.notify("Monochrome: failed to load " .. name .. ": " .. tostring(module), vim.log.levels.WARN)
      end
    end
  end

  return highlights
end

function M.available()
  local result = {}

  for name, integration in pairs(integrations) do
    result[name] = {
      module = integration.module,
      path = integration.path,
    }
  end

  return result
end

return M
