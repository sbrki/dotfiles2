-- since this is just an example spec, don't actually load anything here and return an empty spec
-- stylua: ignore
if true then return {
  -- add gruvbox
  {
    "sainnhe/sonokai",
    config = function()
      -- Optionally configure and load the colorscheme
      -- directly inside the plugin declaration.
      vim.g.sonokai_enable_italic = false
      -- ansi -> hex available here: https://hexdocs.pm/color_palette/color_table.html
      -- vim.g.sonokai_colors_override = {bg0 = {'#080808', '232'}, bg_dim = {'#121212', '233'}, bg1={'#1c1c1c','234'}, bg2={'#303030','236'}, bg3={'#444444', '238'}}
      vim.g.sonokai_style = "shusia"
    end,
    lazy = false,
  },
  {
    "loctvl842/monokai-pro.nvim",
    lazy = false,
  },
  {
    "metalelf0/jellybeans-nvim",
    lazy = false,
    dependencies = {"rktjmp/lush.nvim"},
  },
  {
    "zenbones-theme/zenbones.nvim",
    dependencies = "rktjmp/lush.nvim",
    lazy = false,
  },
  {
    "nyoom-engineering/oxocarbon.nvim",
    lazy=false,
  },
  {
    "ellisonleao/gruvbox.nvim",
    opts = {
      bold = false,
      contrast = "hard",
    },
    lazy = false,
  },
  {
    "sainnhe/gruvbox-material",
    lazy = false,
    config = function ()
      vim.g.gruvbox_material_background = 'hard'
      vim.g.gruvbox_material_foreground = 'mix'
      vim.g.gruvbox_material_disable_italic_comment = 1
    end
  },
  {
    "RRethy/base16-nvim",
  },
  { "catppuccin/nvim", lazy = false, name = "catppuccin", priority = 1000 },
  { 'projekt0n/github-nvim-theme' },
  { "rebelot/kanagawa.nvim", lazy = false },
  { "xiantang/darcula-dark.nvim", lazy = false },
  {
    "nickkadutskyi/jb.nvim",
  },
  -- disable noice
  {
    "folke/noice.nvim",
    enabled = false,
  },

  -- disable inlay hints
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = { enabled = false },
    },
  },

  -- tweak blink
  {
    "saghen/blink.cmp",
    opts = {
      completion = {
        ghost_text = {
          enabled = false,
        },
        list = {
          selection = {
            preselect = false,
            auto_insert = false,
          },
        },
      },
      keymap = {
        -- set to 'none' to disable the 'default' preset
        preset = 'default',

        ['<C-k>'] = { 'select_prev', 'fallback' },
        ['<C-j>'] = { 'select_next', 'fallback' },
        ['<CR>'] = { 'accept', 'fallback' },
      },
    },
  },
  -- disable indentation guides animations (annoying)
  {
    "folke/snacks.nvim",
    opts = {
      indent = {
        animate = {
          enabled = false,
        },
      },
    },
  },
  -- lualine: round corners
  {
    "nvim-lualine/lualine.nvim",
    opts = {
      options = {
        section_separators = { left = '', right = '' },
        component_separators = { left = '', right = '' }
      },
    },
  },
  -- tweak  nvim-cmp
  -- {
  --   "hrsh7th/nvim-cmp",
  --   -- end
  --   opts = {
  --     experimental = {ghost_text = false},
  --     preselect = require('cmp').PreselectMode.None, -- both this and following lines are required to disable pre selection
  --     completion = { completeopt = "menu,menuone,noselect" },
  --     mapping = {
  --       ["<CR>"] = function(fallback)
  --         require('cmp').confirm()
  --         fallback()
  --       end,
  --       ["<C-j>"] = function(_)
  --         require('cmp').select_next_item({behavior = {require('cmp').SelectBehavior.Select}})
  --       end,
  --       ["<C-k>"] = function(_)
  --         require('cmp').select_prev_item({behavior = {require('cmp').SelectBehavior.Select}})
  --       end,
  --     },
  --   },
  -- },
  -- neotree: add <C-n> toggle
  {
    "nvim-neo-tree/neo-tree.nvim",
    keys = {
      { "<C-n>", "<leader>fe", desc = "Explorer NeoTree (Root Dir)", remap = true },
    },
  },

  -- telescope Doom Emacs - like navigation
  -- {
  --   "nvim-telescope/telescope.nvim",
  --   opts = {
  --     defaults = {
  --       mappings = {
  --         i = {
  --           ["<C-j>"] = require('telescope.actions').move_selection_next,
  --           ["<C-k>"] = require('telescope.actions').move_selection_previous,
  --         },
  --       },
  --     },
  --   },
  -- },
  {
    "nvim-treesitter/nvim-treesitter-context",
    opts = {
      mode = 'topline',
    },
  },

  -- Configure LazyVim to load colorscheme
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "github_dark_dimmed",
    },
  },

} end

-- todo:
-- [x] disable git pull on editor load
-- [x] smoothscrolling smoothie
-- mason disable automatic
-- C-j C-k for telescope
-- [x] disable noice

-- every spec file under the "plugins" directory will be loaded automatically by lazy.nvim
--
-- In your plugin files, you can:
-- * add extra plugins
-- * disable/enabled LazyVim plugins
-- * override the configuration of LazyVim plugins
