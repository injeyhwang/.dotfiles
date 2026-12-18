-- =============================================================================
-- Snacks
-- =============================================================================

-- Search from the current Git root, falling back to the working directory
local function project_root()
  local cwd = vim.uv.cwd() or "."
  return Snacks.git.get_root() or Snacks.git.get_root(cwd) or cwd
end

local function root_terminal()
  Snacks.terminal(nil, { cwd = project_root() })
end

-- Conform checks both switches before formatting on save.
local function autoformat_toggle(scope, name)
  return Snacks.toggle({
    name = name,
    get = function()
      return scope.autoformat ~= false
    end,
    set = function(enabled)
      scope.autoformat = enabled
    end,
  })
end

-- Provide the startup dashboard and interactive pickers
return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  config = function(_, opts)
    require("snacks").setup(opts)

    autoformat_toggle(vim.g, "Autoformat (Global)"):map("<leader>uf")
    autoformat_toggle(vim.b, "Autoformat (Buffer)"):map("<leader>uF")
    Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
    Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
    Snacks.toggle.line_number():map("<leader>ul")
    Snacks.toggle
      .option("relativenumber", { name = "Relative Numbers" })
      :map("<leader>ur")
    Snacks.toggle.diagnostics():map("<leader>ud")
    Snacks.toggle.inlay_hints():map("<leader>uh")
  end,
  keys = {
    -- Navigate files, buffers, and picker history
    {
      "<leader><space>",
      function()
        Snacks.picker.smart({ cwd = project_root() })
      end,
      desc = "Smart Find Files",
    },
    {
      "<leader>,",
      function()
        Snacks.picker.buffers()
      end,
      desc = "Buffers",
    },
    {
      "<leader>/",
      function()
        Snacks.picker.grep({ cwd = project_root() })
      end,
      desc = "Grep",
    },
    {
      "<leader>:",
      function()
        Snacks.picker.command_history()
      end,
      desc = "Command History",
    },
    {
      "<leader>e",
      function()
        Snacks.explorer({ cwd = project_root() })
      end,
      desc = "File Explorer",
    },

    -- Open a shell in the working directory or at the project root
    {
      "<leader>fT",
      function()
        Snacks.terminal()
      end,
      desc = "Terminal (cwd)",
    },
    {
      "<leader>ft",
      root_terminal,
      desc = "Terminal (Project Root)",
    },
    {
      "<C-/>",
      root_terminal,
      desc = "Terminal (Project Root)",
    },
    {
      "<C-_>",
      root_terminal,
      desc = "which_key_ignore",
    },

    -- Find files
    {
      "<leader>ff",
      function()
        Snacks.picker.files({ cwd = project_root() })
      end,
      desc = "Find Files",
    },
    {
      "<leader>fc",
      function()
        Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
      end,
      desc = "Find Config File",
    },
    {
      "<leader>fr",
      function()
        Snacks.picker.recent()
      end,
      desc = "Recent Files",
    },

    -- Search editor and project state
    {
      "<leader>sb",
      function()
        Snacks.picker.lines()
      end,
      desc = "Buffer Lines",
    },
    {
      "<leader>sg",
      function()
        Snacks.picker.grep({ cwd = project_root() })
      end,
      desc = "Grep",
    },
    {
      "<leader>sw",
      function()
        Snacks.picker.grep_word({ cwd = project_root() })
      end,
      mode = { "n", "x" },
      desc = "Visual Selection or Word",
    },
    {
      "<leader>sd",
      function()
        Snacks.picker.diagnostics({ cwd = project_root() })
      end,
      desc = "Diagnostics",
    },
    {
      "<leader>sD",
      function()
        Snacks.picker.diagnostics_buffer()
      end,
      desc = "Buffer Diagnostics",
    },
    {
      "<leader>sh",
      function()
        Snacks.picker.help()
      end,
      desc = "Help Pages",
    },
    {
      "<leader>sC",
      function()
        Snacks.picker.commands()
      end,
      desc = "Commands",
    },
    {
      "<leader>su",
      function()
        Snacks.picker.undo()
      end,
      desc = "Undo History",
    },
    {
      '<leader>s"',
      function()
        Snacks.picker.registers()
      end,
      desc = "Registers",
    },
    {
      "<leader>sk",
      function()
        Snacks.picker.keymaps()
      end,
      desc = "Keymaps",
    },
    {
      "<leader>sR",
      function()
        Snacks.picker.resume()
      end,
      desc = "Resume",
    },

    -- Browse changed files in the current repository
    {
      "<leader>gg",
      function()
        Snacks.picker.git_status({ cwd = project_root() })
      end,
      desc = "Git Status",
    },
  },
  opts = {
    bigfile = { enabled = true },
    dashboard = { enabled = true },
    explorer = { enabled = true },
    indent = { enabled = true },
    input = { enabled = true },
    picker = {
      enabled = true,
      sources = {
        -- Include dotfiles while keeping Git's ignore rules.
        grep = { hidden = true },
        grep_word = { hidden = true },
        files = {
          hidden = true,
          config = function(opts)
            local config_dir = vim.fn.stdpath("config")
            if opts.cwd == config_dir then
              local init = vim.uv.fs_realpath(config_dir .. "/init.lua")
              if init then
                opts.cwd = vim.fs.dirname(init)
              end
            end
          end,
        },
      },
      win = {
        input = {
          keys = {
            ["<A-s>"] = { "flash", mode = { "n", "i" } },
            ["s"] = { "flash" },
          },
        },
      },
      actions = {
        ---@param picker snacks.Picker
        flash = function(picker)
          require("flash").jump({
            pattern = "^",
            label = { after = { 0, 0 } },
            search = {
              mode = "search",
              exclude = {
                function(window)
                  return vim.bo[vim.api.nvim_win_get_buf(window)].filetype
                    ~= "snacks_picker_list"
                end,
              },
            },
            action = function(match)
              picker.list:view(picker.list:row2idx(match.pos[1]))
            end,
          })
        end,
      },
    },
    statuscolumn = { enabled = true },
    words = { enabled = true },
  },
}
