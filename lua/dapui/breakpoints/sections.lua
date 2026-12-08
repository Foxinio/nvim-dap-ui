--- Extra breakpoint groups without a source line (data, function,
--- instruction breakpoints...), registered by other plugins and shown after
--- the per-file groups in the Breakpoints element.
local M = {}

---@type { name: string, section: dapui.breakpoints.Section }[]
local registered = {}

local function index_of(name)
  for i, item in ipairs(registered) do
    if item.name == name then
      return i
    end
  end
end

--- Add a section, or replace the one with the same name in place.
function M.add(name, section)
  assert(type(name) == "string", "Section name must be a string")
  assert(type(section) == "table", "Section must be a table")
  assert(type(section.title) == "string", "Section title must be a string")
  assert(type(section.list) == "function", "Section list must be a function")
  local i = index_of(name)
  if i then
    registered[i].section = section
  else
    registered[#registered + 1] = { name = name, section = section }
  end
end

function M.remove(name)
  local i = index_of(name)
  if i then
    table.remove(registered, i)
  end
end

--- Sections in registration order, each with its `name` set.
---@return dapui.breakpoints.Section[]
function M.all()
  return vim.tbl_map(function(item)
    return vim.tbl_extend("force", item.section, { name = item.name })
  end, registered)
end

return M
