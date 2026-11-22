-- ==============================================================================
-- Deprecated Neovim API javítások (pl. bufferline, luasnip, stb.)
-- Neovim 0.12 kompatibilitás: vim.F teljes polyfill
-- ==============================================================================

local F = vim.F or {}
F.if_nil = function(val, default)
  if val == nil then
    return default
  end
  return val
end

F.ok_or_nil = function(status, ...)
  if not status then
    return
  end
  return ...
end

F.npcall = function(fn, ...)
  local status, val = pcall(fn, ...)
  if status then
    return val
  end
end

vim.F = F
package.loaded["vim.F"] = F

-- vim.deprecate szűrése a zajmentes működésért
local orig_deprecate = vim.deprecate
if orig_deprecate then
  vim.deprecate = function(name, alt, ver, ...)
    if name and name:find("vim.F") then
      return
    end
    return orig_deprecate(name, alt, ver, ...)
  end
end
