local palette = vim.fs.joinpath(vim.fs.dirname(vim.fn.stdpath("config")), "stylix", "nvim-colors.lua")
if vim.uv.fs_stat(palette) then
  require("mini.base16").setup({ palette = dofile(palette) })
end
