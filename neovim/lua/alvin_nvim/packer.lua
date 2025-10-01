-- This file can be loaded by calling `lua require('plugins')` from your init.vim

-- Only required if you have packer configured as `opt`
vim.cmd [[packadd packer.nvim]]

return require('packer').startup(function(use)
  -- Packer can manage itself
  use 'wbthomason/packer.nvim'
  use({
    'nvim-telescope/telescope.nvim',
    tag = '0.1.8',
    -- or                            , branch = '0.1.x',
    requires = { { 'nvim-lua/plenary.nvim' } }
  })



  use {
    "nvim-telescope/telescope-frecency.nvim",
    -- install any compatible version of 0.9.x
    version = "^0.9.0",
  }

  -- for it to work with tmux
  -- use("christoomey/vim-tmux-navigator")
  use({
    'mrjones2014/smart-splits.nvim',
  })

  -- theme
  use 'Mofiqul/vscode.nvim'
  use("mellow-theme/mellow.nvim")

  use('nvim-treesitter/nvim-treesitter', { run = ':TSUpdate' })
  use('nvim-treesitter/playground')

  -- vscode style function context at the top of the buffer
  use("nvim-treesitter/nvim-treesitter-context")

  -- These optional plugins should be loaded directly because of a bug in Packer lazy loading
  use 'nvim-tree/nvim-web-devicons' -- OPTIONAL: for file icons
  use 'lewis6991/gitsigns.nvim'     -- OPTIONAL: for git status
  use 'romgrk/barbar.nvim'

  use('tpope/vim-fugitive')

  -- for highlighting color base on the color code
  use('brenoprata10/nvim-highlight-colors')

  -- LSP setup
  use({ 'neovim/nvim-lspconfig' })
  use({ 'hrsh7th/nvim-cmp' })
  use({ 'hrsh7th/cmp-nvim-lsp' })
  use({
    "stevearc/conform.nvim",
    config = function()
      require("conform").setup()
    end,
  })

  use({ "williamboman/mason.nvim" })
  use({ "williamboman/mason-lspconfig.nvim" })

  use({
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    requires = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
      "MunifTanjim/nui.nvim",
      -- "3rd/image.nvim",              -- Optional image support in preview window: See `# Preview Mode` for more information
    }
  })


  -- for swift ios macos dev
  use {
    "wojciech-kulik/xcodebuild.nvim",
    requires = {
      "nvim-telescope/telescope.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-neo-tree/neo-tree.nvim"
    },
  }


  -- for debugging, both nvim-dap-ui and nvim-dap work together
  use {
    "mfussenegger/nvim-dap",
    -- setup that is relevent for swift ios dev, xcodebuild is not a part of nvim-dap
    requires = { "wojciech-kulik/xcodebuild.nvim" },
  }

  use {
    "rcarriga/nvim-dap-ui",
    requires = {
      "mfussenegger/nvim-dap",
      "nvim-neotest/nvim-nio"
    },
  }


  -- vscode style pictogram for lsp provider
  use("onsails/lspkind.nvim")

  -- inline virtual diagnostics
  use "rachartier/tiny-inline-diagnostic.nvim"

  -- for vscode style renaming or relocating file references auto updates
  use {
    "antosha417/nvim-lsp-file-operations",
    requires = {
      "nvim-lua/plenary.nvim",
      -- Uncomment whichever supported plugin(s) you use
      -- "nvim-tree/nvim-tree.lua",
      -- "simonmclean/triptych.nvim"
      "nvim-neo-tree/neo-tree.nvim",
    },
  }


  -- move line
  use 'booperlv/nvim-gomove'

  -- auto close tag
  use('m4xshen/autoclose.nvim');

  -- auto tag
  use {
    'windwp/nvim-ts-autotag',
    config = function()
      require("nvim-ts-autotag").setup()
    end
  }

  -- status bar
  use {
    'nvim-lualine/lualine.nvim',
    requires = { 'nvim-tree/nvim-web-devicons', opt = true }
  }

  -- Snippet support
  use({
    "L3MON4D3/LuaSnip",
    -- follow latest release.
    tag = "v2.*", -- Replace <CurrentMajor> by the latest released major (first number of latest release)
    -- install jsregexp (optional!:).
    run = "make install_jsregexp",
    after = 'nvim-cmp',
  })
  use { 'saadparwaiz1/cmp_luasnip' }

  -- comment for jsx
  use {
    -- for commenting jsx
    'JoosepAlviste/nvim-ts-context-commentstring',
    config = function()
      require('ts_context_commentstring').setup({
        -- disabled to listen tothe comment.nvim hoook
        enable_autocmd = false,
        javascript = {
          __default = '// %s',
          jsx_element = '{/* %s */}',
          jsx_fragment = '{/* %s */}',
          jsx_attribute = '// %s',
          comment = '// %s',
        }
      })
    end
  }
  -- comment for everything
  use {
    'numToStr/Comment.nvim',
    config = function()
      -- require('Comment').setup()
      -- altered baseed on this instruction:
      -- https://github.com/JoosepAlviste/nvim-ts-context-commentstring/wiki/Integrations#commentnvim
      require('Comment').setup {
        pre_hook = require('ts_context_commentstring.integrations.comment_nvim').create_pre_hook(),
      }
    end
  }


  -- vs code style indentation line
  use { "lukas-reineke/indent-blankline.nvim" }

  -- vscode style bracker highlighting
  -- use { "HiPhish/nvim-ts-rainbow2" }

  use { "HiPhish/rainbow-delimiters.nvim" }

  -- for todo comments
  use({
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
  })

  -- copilot uses
  use {
    "supermaven-inc/supermaven-nvim",
    config = function()
      require("supermaven-nvim").setup({
        keymaps = {
          accept_suggestion = "<Tab>",
          clear_suggestion = "<C-]>",
          accept_word = "<C-j>",
        },
        ignore_filetypes = { markdown = true }
      })
    end,
  }
end)
