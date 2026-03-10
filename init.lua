-- 1. lazy.nvim 本体のインストール（未インストールの場合のみ実行される）
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- 2. プラグインのリストを設定
require("lazy").setup({
  -- ここに好きなプラグインを並べていく --
  
  -- カラースキーム（見た目をカッコよくする）
  { "rebelot/kanagawa.nvim", name = "kanagawa" },

  -- ステータスライン（画面下の情報をリッチに）
  { "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" } },

  -- ファイルツリー（左側にファイル一覧を出す）
  { "nvim-tree/nvim-tree.lua", dependencies = { "nvim-tree/nvim-web-devicons" } },

  -- シンタックスハイライト（コードを綺麗に色分け）
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      local configs = require("nvim-treesitter.configs")

      configs.setup({
        -- 常にインストールしておくパーサーを指定
        ensure_installed = { "lua", "vim", "vimdoc", "query", "bash", "markdown", "markdown_inline" },
        
        -- インストールを同期的に行うか（false推奨）
        sync_install = false,

        -- 新しい言語ファイルを開いたときに自動でパーサーをインストールするか
        auto_install = true,

        -- シンタックスハイライトを有効にする
        highlight = {
          enable = true,
          -- 一部の大きなファイルで重くなる場合は追加の設定が必要ですが、基本は true でOK
          additional_vim_regex_highlighting = false,
        },
      })
    end
  },
  })

-- 3. インストールしたプラグインの有効化設定
vim.cmd("colorscheme kanagawa") -- テーマを適用
require('lualine').setup()      -- ステータスライン起動
require('nvim-tree').setup()    -- ファイルツリー起動
-- スペース + e でファイルツリーを開閉
vim.g.mapleader = " "
vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>")
