local icons = require("config.icons")
local kind_filter = require("config.kinds")

vim.lsp.config("*", {
  capabilities = {
    workspace = {
      fileOperations = { didRename = true, willRename = true },
    },
  },
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      workspace = { checkThirdParty = false },
      codeLens = { enable = true },
      completion = { callSnippet = "Replace" },
      doc = { privateName = { "^_" } },
      hint = {
        enable = true,
        setType = false,
        paramType = true,
        paramName = "Disable",
        semicolon = "Disable",
        arrayIndex = "Disable",
      },
    },
  },
})

local repo = vim.fs.root(vim.fn.resolve(vim.fn.stdpath("config")), "flake.nix")
local flake = ('(builtins.getFlake "%s")'):format(repo)
local host = flake .. '.nixosConfigurations.framework'

vim.lsp.config("nixd", {
  settings = {
    nixd = {
      nixpkgs = { expr = "import " .. flake .. ".inputs.nixpkgs { }" },
      formatting = { command = { "nixfmt" } },
      options = {
        nixos = { expr = host .. ".options" },
        ["home-manager"] = { expr = host .. ".options.home-manager.users.type.getSubOptions [ ]" },
      },
    },
  },
})

vim.lsp.enable({ "bashls", "lua_ls", "marksman", "nixd" })

Util.lsp.on_keys({}, {
  {
    "<leader>cl",
    function()
      Snacks.picker.lsp_config()
    end,
    desc = "Lsp Info",
  },
  {
    "gd",
    function()
      Snacks.picker.lsp_definitions()
    end,
    desc = "Goto Definition",
    has = "definition",
  },
  {
    "gr",
    function()
      Snacks.picker.lsp_references()
    end,
    nowait = true,
    desc = "References",
  },
  {
    "gI",
    function()
      Snacks.picker.lsp_implementations()
    end,
    desc = "Goto Implementation",
  },
  {
    "gy",
    function()
      Snacks.picker.lsp_type_definitions()
    end,
    desc = "Goto T[y]pe Definition",
  },
  { "gD", vim.lsp.buf.declaration, desc = "Goto Declaration" },
  {
    "<leader>ss",
    function()
      Snacks.picker.lsp_symbols({ filter = kind_filter })
    end,
    desc = "LSP Symbols",
    has = "documentSymbol",
  },
  {
    "<leader>sS",
    function()
      Snacks.picker.lsp_workspace_symbols({ filter = kind_filter })
    end,
    desc = "LSP Workspace Symbols",
    has = "workspace/symbols",
  },
  {
    "gai",
    function()
      Snacks.picker.lsp_incoming_calls()
    end,
    desc = "C[a]lls Incoming",
    has = "callHierarchy/incomingCalls",
  },
  {
    "gao",
    function()
      Snacks.picker.lsp_outgoing_calls()
    end,
    desc = "C[a]lls Outgoing",
    has = "callHierarchy/outgoingCalls",
  },
  {
    "K",
    function()
      return vim.lsp.buf.hover()
    end,
    desc = "Hover",
  },
  {
    "gK",
    function()
      return vim.lsp.buf.signature_help()
    end,
    desc = "Signature Help",
    has = "signatureHelp",
  },
  {
    "<c-k>",
    function()
      return vim.lsp.buf.signature_help()
    end,
    mode = "i",
    desc = "Signature Help",
    has = "signatureHelp",
  },
  { "<leader>ca", vim.lsp.buf.code_action, desc = "Code Action", mode = { "n", "x" }, has = "codeAction" },
  { "<leader>cc", vim.lsp.codelens.run, desc = "Run Codelens", mode = { "n", "x" }, has = "codeLens" },
  {
    "<leader>cC",
    vim.lsp.codelens.refresh,
    desc = "Refresh & Display Codelens",
    mode = { "n" },
    has = "codeLens",
  },
  {
    "<leader>cR",
    function()
      Snacks.rename.rename_file()
    end,
    desc = "Rename File",
    mode = { "n" },
    has = { "workspace/didRenameFiles", "workspace/willRenameFiles" },
  },
  { "<leader>cr", vim.lsp.buf.rename, desc = "Rename", has = "rename" },
  { "<leader>cA", Util.lsp.action.source, desc = "Source Action", has = "codeAction" },
  {
    "]]",
    function()
      Snacks.words.jump(vim.v.count1)
    end,
    has = "documentHighlight",
    desc = "Next Reference",
    enabled = function()
      return Snacks.words.is_enabled()
    end,
  },
  {
    "[[",
    function()
      Snacks.words.jump(-vim.v.count1)
    end,
    has = "documentHighlight",
    desc = "Prev Reference",
    enabled = function()
      return Snacks.words.is_enabled()
    end,
  },
  {
    "<a-n>",
    function()
      Snacks.words.jump(vim.v.count1, true)
    end,
    has = "documentHighlight",
    desc = "Next Reference",
    enabled = function()
      return Snacks.words.is_enabled()
    end,
  },
  {
    "<a-p>",
    function()
      Snacks.words.jump(-vim.v.count1, true)
    end,
    has = "documentHighlight",
    desc = "Prev Reference",
    enabled = function()
      return Snacks.words.is_enabled()
    end,
  },
  {
    "<leader>co",
    Util.lsp.action["source.organizeImports"],
    desc = "Organize Imports",
    has = "codeAction",
    enabled = function(buf)
      local code_actions = vim.tbl_filter(function(action)
        return action:find("^source%.organizeImports%.?$")
      end, Util.lsp.code_actions({ bufnr = buf }))
      return #code_actions > 0
    end,
  },
})

Snacks.util.lsp.on({ method = "textDocument/inlayHint" }, function(buffer)
  if vim.api.nvim_buf_is_valid(buffer) and vim.bo[buffer].buftype == "" then
    vim.lsp.inlay_hint.enable(true, { bufnr = buffer })
  end
end)

Snacks.util.lsp.on({ method = "textDocument/foldingRange" }, function()
  if Util.set_default("foldmethod", "expr") then
    Util.set_default("foldexpr", "v:lua.vim.lsp.foldexpr()")
  end
end)

vim.diagnostic.config({
  underline = true,
  update_in_insert = false,
  virtual_text = {
    spacing = 4,
    source = "if_many",
    prefix = "●",
  },
  severity_sort = true,
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = icons.diagnostics.Error,
      [vim.diagnostic.severity.WARN] = icons.diagnostics.Warn,
      [vim.diagnostic.severity.HINT] = icons.diagnostics.Hint,
      [vim.diagnostic.severity.INFO] = icons.diagnostics.Info,
    },
  },
})
