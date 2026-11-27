-- GNU .mo gettext translation loader for Neovim (LuaJIT 2.1 compatible)
-- Resolves LC_ALL / LC_MESSAGES / LANG (or vim.g.nvim_lang) and loads
-- <config>/language/<lang>.mo with English fallback.

local bit = require("bit")

local M = {}
local mo_strings = {}
local en_strings = {}

local function read_u32_le(data, offset)
  local b1, b2, b3, b4 = data:byte(offset + 1, offset + 4)
  if not b4 then return 0 end
  return bit.bor(b1, bit.lshift(b2, 8), bit.lshift(b3, 16), bit.lshift(b4, 24))
end

local function load_mo(path, into)
  local f = io.open(path, "rb")
  if not f then return false end
  local data = f:read("*all")
  f:close()
  if not data or #data < 28 then return false end

  -- GNU .mo magic: 0x950412de
  local b1, b2, b3, b4 = data:byte(1, 4)
  if b1 ~= 0xde or b2 ~= 0x12 or b3 ~= 0x04 or b4 ~= 0x95 then
    return false
  end

  local num   = read_u32_le(data, 8)
  local o_off = read_u32_le(data, 12)
  local t_off = read_u32_le(data, 16)

  for i = 0, num - 1 do
    local ob = o_off + i * 8
    local o_len = read_u32_le(data, ob)
    local o_pos = read_u32_le(data, ob + 4)
    local key = data:sub(o_pos + 1, o_pos + o_len)

    local tb = t_off + i * 8
    local t_len = read_u32_le(data, tb)
    local t_pos = read_u32_le(data, tb + 4)
    into[key] = data:sub(t_pos + 1, t_pos + t_len)
  end
  return true
end

local function file_exists(path)
  local f = io.open(path, "rb")
  if f then f:close(); return true end
  return false
end

local function resolve_lang_code()
  if vim and vim.g and vim.g.nvim_lang and vim.g.nvim_lang ~= "" then
    return tostring(vim.g.nvim_lang)
  end
  local raw = os.getenv("LC_ALL")
  if not raw or raw == "" or raw == "C" or raw == "POSIX" then
    raw = os.getenv("LC_MESSAGES")
  end
  if not raw or raw == "" or raw == "C" or raw == "POSIX" then
    raw = os.getenv("LANG")
  end
  if not raw or raw == "" or raw == "C" or raw == "POSIX" then
    return "en"
  end
  local base = raw:match("^([^%.@]+)") or raw
  return base
end

local function init_catalogs()
  mo_strings = {}
  en_strings = {}

  local cfg_dir = (vim and vim.fn and vim.fn.stdpath("config"))
    or ((os.getenv("HOME") or "/root") .. "/.config/nvim")
  local lang_dir = cfg_dir .. "/language/"

  local full = resolve_lang_code()
  local short = full:match("^([^_]+)") or full:sub(1, 2)
  short = short:lower()

  local candidates = {
    lang_dir .. full .. ".mo",
    lang_dir .. short .. ".mo",
    lang_dir .. "en.mo",
  }

  local loaded_path = nil
  for _, p in ipairs(candidates) do
    if file_exists(p) and load_mo(p, mo_strings) then
      loaded_path = p
      break
    end
  end

  local en_path = lang_dir .. "en.mo"
  if loaded_path ~= en_path and file_exists(en_path) then
    load_mo(en_path, en_strings)
  end
end

function M.tr(msgid)
  if not msgid or msgid == "" then return "" end
  local s = mo_strings[msgid]
  if s ~= nil and s ~= "" then return s end
  s = en_strings[msgid]
  if s ~= nil and s ~= "" then return s end
  return msgid
end

function M.reload()
  init_catalogs()
end

init_catalogs()

_G.get_tr = M.tr
_G.nvim_tr = M.tr

return M
