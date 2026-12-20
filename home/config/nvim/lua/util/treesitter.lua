---@class util.treesitter
local M = {}

M._langs = {} ---@type table<string,boolean>
M._queries = {} ---@type table<string,boolean>

function M.have_lang(lang)
  if M._langs[lang] == nil then
    local ok, loaded = pcall(vim.treesitter.language.add, lang)
    M._langs[lang] = ok and loaded == true
  end
  return M._langs[lang]
end

---@param lang string
---@param query string
function M.have_query(lang, query)
  local key = lang .. ":" .. query
  if M._queries[key] == nil then
    local ok, q = pcall(vim.treesitter.query.get, lang, query)
    M._queries[key] = ok and q ~= nil
  end
  return M._queries[key]
end

---@param what string|number|nil buffer number or filetype
---@param query? string
---@return boolean
function M.have(what, query)
  what = what or vim.api.nvim_get_current_buf()
  what = type(what) == "number" and vim.bo[what].filetype or what
  local lang = vim.treesitter.language.get_lang(what)
  if lang == nil or not M.have_lang(lang) then
    return false
  end
  if query and not M.have_query(lang, query) then
    return false
  end
  return true
end

function M.foldexpr()
  return M.have(nil, "folds") and vim.treesitter.foldexpr() or "0"
end

function M.indentexpr()
  return M.have(nil, "indents") and require("nvim-treesitter").indentexpr() or -1
end

return M
