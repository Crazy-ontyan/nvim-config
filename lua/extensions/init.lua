require('packer').startup{
  function()
  use 'wbthomason/packer.nvim'

  --各種プラグインの読み込み
  use {
    'nvim-treesitter/nvim-treesitter',
    run = ':TSUpdate',
  }

  use {
    'rmehri01/onenord.nvim',
    config = function() require 'extensions.onenord' end,
  }

  use {
    'nvim-lualine/lualine.nvim',
    config = function() require 'extensions.lualine' end,
    requires = {
      'nvim-tree/nvim-web-devicons', 'rmehri01/onenord.nvim', 'lewis6991/gitsigns.nvim',
    },
  }


  use {
  'kevinhwang91/nvim-hlslens',
  config = function() require 'extensions.nvim-hlslens' end,
  }

  use {
  'lewis6991/gitsigns.nvim',
  config = function() require 'extensions.gitsigns' end,
  }

  use {
    'petertriho/nvim-scrollbar',
    config = function() require 'extensions.nvim-scrollbar' end,
    requires = {
      'kevinhwang91/nvim-hlslens', 'lewis6991/gitsigns.nvim',
    },
  }

  use {
    'nvim-telescope/telescope.nvim',
    branch = '0.1.x',-- or... tag = '0.1.1'
    config = function() require 'extensions.telescope' end,
    requires = {
      'nvim-tree/nvim-web-devicons', 'nvim-lua/plenary.nvim',
      { 'nvim-telescope/telescope-fzf-native.nvim', run = 'make' },
      {
        'prochri/telescope-all-recent.nvim',
        config = function() require('telescope-all-recent').setup {} end,
        after = 'telescope.nvim',
        requires = 'kkharji/sqlite.lua',
      }
    },
  }
  use {
    'nvim-tree/nvim-tree.lua',
    config = function() require 'extensions.nvim-tree' end,
    requires = {'nvim-tree/nvim-web-devicons','nvim-telescope/telescope.nvim'}
  }

  use {
    'neovim/nvim-lspconfig',
    config = function() require 'extensions.nvim-lspconfig' end,
  }

  use {
    'williamboman/mason.nvim',
    config = function() require 'extensions.mason' end,
    requires = {
     'williamboman/mason-lspconfig.nvim',
    }
  }



end,
  config = {
    display = {
      open_fn = function()
        return require('packer.util').float { border = 'single' }
      end,
    }
  }
}
