-- You can also add or configure plugins by creating files in this `plugins/` folder
-- Here are some examples:

---@type LazySpec
return {

  -- == Examples of Adding Plugins ==
  {
    "karb94/neoscroll.nvim",
    event = "BufRead",
    config = function()
      require("neoscroll").setup {
        -- All these keys will be mapped to their corresponding default scrolling animation
        mappings = { "<C-u>", "<C-d>", "<C-b>", "<C-f>", "<C-y>", "<C-e>", "zt", "zz", "zb" },
        hide_cursor = true, -- Hide cursor while scrolling
        stop_eof = true, -- Stop at <EOF> when scrolling downwards
        respect_scrolloff = false, -- Stop scrolling when the cursor reaches the scrolloff margin of the file
        cursor_scrolls_alone = true, -- The cursor will keep on scrolling even if the window cannot scroll further
        easing_function = nil, -- Default easing function
        pre_hook = nil, -- Function to run before the scrolling animation starts
        post_hook = nil, -- Function to run after the scrolling animation ends
        performance_mode = false, -- Disable "Performance Mode" on all buffers.
      }
    end,
  },

  -- Interactive Vim motion trainers (terminal Neovim only)
  {
    "ThePrimeagen/vim-be-good",
    cmd = "VimBeGood",
  },
  {
    "tris203/precognition.nvim",
    event = "VeryLazy",
    opts = {
      startVisible = false, -- Toggle on/off anytime with :Precognition toggle
    },
  },

  -- Keep AstroNvim's default Telescope UI, load native C fzf sorter, and filter in Rust (rg) instead of Lua
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make",
      },
    },
    opts = {
      defaults = {
        preview = {
          filesize_limit = 1, -- MB: don't freeze previewing huge data/table files
        },
      },
      pickers = {
        find_files = {
          find_command = {
            "rg",
            "--files",
            "--glob",
            "!**/.git/*",
            "--glob",
            "!**/__pycache__/*",
            "--glob",
            "!**/.mypy_cache/*",
            "--glob",
            "!**/*.{fits,h5,hdf5,npy,npz,pkl,pdf,png,jpg,jpeg}",
          },
        },
      },
    },
    config = function(plugin, opts)
      require("astronvim.plugins.configs.telescope")(plugin, opts)
      require("telescope").load_extension "fzf"
    end,
  },

  --[[ Inline Image Previews (hologram.nvim) - Minimal setup for you to configure[
  -- {
    "edluffy/hologram.nvim",
    config = function()
      require("hologram").setup({})
    end,
  },
  --]]

  -- == Examples of Overriding Plugins ==
  { "AstroNvim/astrotheme", commit = "7a52efdd9a5bd302445d284a424467f92e4b1d44" },
  {
    "rcarriga/nvim-notify",
    opts = {
      timeout = 5000,
      stages = "slide",
      fps = 144,
      max_width = 80,
    },
  },

  -- You can disable default plugins as follows:
  { "max397574/better-escape.nvim", enabled = false },
  -- { "goolord/alpha-nvim", enabled = false }, -- Re-enabling alpha-nvim

  -- Dashboard
  {
    "goolord/alpha-nvim",
    enabled = true,
    opts = function(_, opts)
      local dashboard = require("alpha.themes.dashboard")
      dashboard.section.header.val = [[
              _             _   ___      ___
    /\       | |           | \ | \ \    / (_)          
   /  \   ___| |_ _ __ ___ |  \| |\ \  / / _ _ __ ___  
  / /\ \ / __| __| '__/ _ \| . ` | \ \/ / | | '_ ` _ \ 
 / ____ \\__ \ |_| | | (_) | |\  |  \  /  | | | | | | |
/_/    \_\___/\__|_|  \___/|_| \_|   \/   |_|_|_| |_| |_|
      ]]
      dashboard.section.buttons.val = {
        dashboard.button("f", "  Find File", ":Telescope find_files <CR>"),
        dashboard.button("n", "  New File", ":enew <CR>"),
        dashboard.button("r", "  Recent Files", ":Telescope oldfiles <CR>"),
        dashboard.button("g", "  Find Text", ":Telescope live_grep <CR>"),
        dashboard.button("c", "  Config", ":e $MYVIMRC <CR>"),
        dashboard.button("q", "  Quit", ":qa <CR>"),
      }
      return opts
    end,
  },

  -- You can also easily customize additional setup of plugins that is outside of the plugin's setup call
  {
    "L3MON4D3/LuaSnip",
    config = function(plugin, opts)
      require "astronvim.plugins.configs.luasnip"(plugin, opts) -- include the default astronvim config that calls the setup call
      -- add more custom luasnip configuration such as filetype extend or custom snippets
      local luasnip = require "luasnip"
      luasnip.filetype_extend("javascript", { "javascriptreact" })
    end,
  },

  -- Note: AstroNvim already configures nvim-autopairs cleanly by default.
}

