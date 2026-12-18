-- =============================================================================
-- Global Variables
-- =============================================================================

-- Set both leaders before registering mappings.
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

-- =============================================================================
-- Editor Options
-- =============================================================================

-- Hide the command line until needed
vim.opt.cmdheight = 0

-- Make line numbers default
vim.opt.number = true

-- Relative line numbers, to help with jumping
vim.opt.relativenumber = true

-- Enable mouse mode, can be useful for resizing splits for example
vim.opt.mouse = "a"

-- Don't show the mode, since it's already in status line
vim.opt.showmode = false

-- Use a single global statusline
vim.opt.laststatus = 3

-- Enable auto-write for certain commands and buffer switches
vim.opt.autowrite = true

-- Use the system clipboard locally and leave unnamed registers alone over SSH.
vim.opt.clipboard = vim.env.SSH_CONNECTION and "" or "unnamedplus"

-- Disable swap files. Persistent undo only covers changes saved to disk.
vim.opt.swapfile = false

-- Keep undo history across sessions.
vim.opt.undofile = true
vim.opt.undolevels = 10000

-- Ignore case unless the pattern contains uppercase letters or \C.
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.opt.signcolumn = "yes"

-- Decrease update time
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
vim.opt.timeoutlen = 300

-- Command-line completion mode
vim.opt.wildmode = "longest:full,full"

-- Use 4 spaces instead of tabs by default
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4

-- Auto-indentation
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.shiftround = true
vim.opt.smarttab = true

-- Preview substitutions live, without opening a split
vim.opt.inccommand = "nosplit"

-- Sets how neovim will display certain whitespace characters in the editor
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Show which line your cursor is on
vim.opt.cursorline = true

-- Enable true color support
vim.opt.termguicolors = true

-- Show vertical ruler and soft wrap
vim.opt.colorcolumn = "80"
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true

-- Put new horizontal splits below and vertical splits to the right
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Keep sessions focused on file buffers instead of transient editor layouts
vim.opt.sessionoptions:remove({
  "blank",
  "help",
  "tabpages",
  "terminal",
  "winsize",
})

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 4
vim.opt.sidescrolloff = 8

-- Prompt to save when unsaved changes would otherwise block a command.
vim.opt.confirm = true
