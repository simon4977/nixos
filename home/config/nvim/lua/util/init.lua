---@class Util
---@field root util.root
---@field lualine util.lualine
---@field treesitter util.treesitter
---@field mini util.mini
---@field lsp util.lsp
---@field cmp util.cmp
local M = {}

setmetatable(M, {
  __index = function(t, k)
    t[k] = require("util." .. k)
    return t[k]
  end,
})

---@param msg string|string[]
---@param opts? table
function M.notify(msg, level, opts)
  msg = type(msg) == "table" and table.concat(msg, "\n") or msg
  vim.notify(msg, level, vim.tbl_extend("keep", opts or {}, { title = "Config" }))
end

function M.error(msg, opts)
  M.notify(msg, vim.log.levels.ERROR, opts)
end

function M.warn(msg, opts)
  M.notify(msg, vim.log.levels.WARN, opts)
end

function M.info(msg, opts)
  M.notify(msg, vim.log.levels.INFO, opts)
end

function M.is_win()
  return vim.uv.os_uname().sysname:find("Windows") ~= nil
end

---@param path string
---@return string
function M.norm(path)
  if path:sub(1, 1) == "~" then
    local home = vim.uv.os_homedir() or ""
    if home:sub(-1) == "\\" or home:sub(-1) == "/" then
      home = home:sub(1, -2)
    end
    path = home .. path:sub(2)
  end
  path = path:gsub("\\", "/"):gsub("/+", "/")
  return path:sub(-1) == "/" and path:sub(1, -2) or path
end

---@param mode string|string[]
---@param lhs string
---@param rhs string|function
---@param opts? vim.keymap.set.Opts
function M.map(mode, lhs, rhs, opts)
  vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", { silent = true }, opts or {}))
end

function M.pick(source, opts)
  return function()
    local o = vim.deepcopy(opts or {})
    if o.root ~= false and not o.cwd then
      o.cwd = M.root()
    end
    o.root = nil
    Snacks.picker.pick(source, o)
  end
end

---@generic T
---@param list T[]
---@return T[]
function M.dedup(list)
  local ret, seen = {}, {}
  for _, v in ipairs(list) do
    if not seen[v] then
      table.insert(ret, v)
      seen[v] = true
    end
  end
  return ret
end

local _defaults = {} ---@type table<string, boolean>

---@param option string
---@param value string|number|boolean
---@return boolean was_set
function M.set_default(option, value)
  local l = vim.api.nvim_get_option_value(option, { scope = "local" })
  local g = vim.api.nvim_get_option_value(option, { scope = "global" })

  _defaults[("%s=%s"):format(option, value)] = true

  if l ~= g and not _defaults[("%s=%s"):format(option, l)] then
    local info = vim.api.nvim_get_option_info2(option, { scope = "local" })
    local scriptinfo = vim.tbl_filter(function(e)
      return e.sid == info.last_set_sid
    end, vim.fn.getscriptinfo())
    local by_rtp = #scriptinfo == 1 and vim.startswith(scriptinfo[1].name, vim.fn.expand("$VIMRUNTIME"))
    if not by_rtp then
      return false
    end
  end

  vim.api.nvim_set_option_value(option, value, { scope = "local" })
  return true
end

return M
