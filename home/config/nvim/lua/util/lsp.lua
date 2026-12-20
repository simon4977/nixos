---@class util.lsp
local M = {}

M.action = setmetatable({}, {
  __index = function(_, action)
    return function()
      vim.lsp.buf.code_action({
        apply = true,
        context = { only = { action }, diagnostics = {} },
      })
    end
  end,
})

---@param filter? vim.lsp.get_clients.Filter
function M.code_actions(filter)
  filter = filter or {}
  local ret = {} ---@type string[]
  for _, client in ipairs(vim.lsp.get_clients(filter)) do
    vim.list_extend(ret, vim.tbl_get(client, "server_capabilities", "codeActionProvider", "codeActionKinds") or {})
    local regs = client.dynamic_capabilities:get("codeActionProvider", filter)
    for _, reg in ipairs(regs or {}) do
      vim.list_extend(ret, vim.tbl_get(reg, "registerOptions", "codeActionKinds") or {})
    end
  end
  return Util.dedup(ret)
end

---@param filter vim.lsp.get_clients.Filter
---@param spec table[]
function M.on_keys(filter, spec)
  for _, keys in ipairs(spec) do
    local filters = {} ---@type table[]
    if keys.has then
      local methods = type(keys.has) == "string" and { keys.has } or keys.has
      for _, method in ipairs(methods) do
        method = method:find("/") and method or ("textDocument/" .. method)
        filters[#filters + 1] = vim.tbl_extend("force", vim.deepcopy(filter), { method = method })
      end
    else
      filters[#filters + 1] = filter
    end

    for _, f in ipairs(filters) do
      Snacks.keymap.set(keys.mode or "n", keys[1], keys[2], {
        desc = keys.desc,
        nowait = keys.nowait,
        silent = keys.silent ~= false,
        expr = keys.expr,
        lsp = f,
        enabled = keys.enabled,
      })
    end
  end
end

return M
