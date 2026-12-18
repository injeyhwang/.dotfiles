-- =============================================================================
-- Plugin Manager
-- =============================================================================

-- Clone lazy.nvim on first launch.
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    lazyrepo,
    lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Load plugin specifications from lua/plugins.
require("lazy").setup({
  spec = {
    { import = "plugins" },
  },
  rocks = { enabled = false },
  -- Match the terminal background during installation.
  install = {
    colorscheme = {
      vim.o.background == "light" and "tokyonight-day" or "tokyonight-night",
    },
  },
  checker = { enabled = true },
})
