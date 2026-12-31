local M = {}

local function add_definition(registry, group, source)
  registry[group] = registry[group] or {}

  table.insert(registry[group], source)
end

function M.create()
  return {
    definitions = {},
    applied = {},
  }
end

function M.register(registry, groups, source)
  for group in pairs(groups) do
    add_definition(registry.definitions, group, source)
  end
end

function M.mark_applied(registry, groups)
  for group in pairs(groups) do
    registry.applied[group] = true
  end
end

function M.analyze(registry)
  local report = {
    total = 0,
    applied = 0,
    unused = {},
    duplicates = {},
  }

  for group, sources in pairs(registry.definitions) do
    report.total = report.total + 1

    if registry.applied[group] then
      report.applied = report.applied + 1
    else
      table.insert(report.unused, group)
    end

    if #sources > 1 then
      report.duplicates[group] = sources
    end
  end

  table.sort(report.unused)

  return report
end

function M.check_expected(registry, expected)
  local missing = {}

  for _, group in ipairs(expected) do
    if not registry.definitions[group] then
      table.insert(missing, group)
    end
  end

  table.sort(missing)

  return missing
end

function M.check_applied(expected)
  local missing = {}

  for _, group in ipairs(expected) do
    if vim.fn.hlexists(group) ~= 1 then
      table.insert(missing, group)
    end
  end

  table.sort(missing)

  return missing
end

return M
