-- Bootstrap lazy.nvim and register core plugins.
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "
vim.g.maplocalleader = " "

local lazy = package.loaded.lazy
-- --- lazyの読み込みが上手くいかずintやtrue,nullになる場合がある場合は再読み込みする
if type(lazy) ~= "table" then
  -- lazy.nvim本体の初期化ファイルを読み込む
  lazy = dofile(lazypath .. "/lua/lazy/init.lua")
  package.loaded.lazy = lazy
end

-- (MacOSの場合) `~/.local/share/nvim/lazy/`に各プラグインがインストールされる
lazy.setup({
  { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },
  { "neovim/nvim-lspconfig" },
  { "williamboman/mason.nvim" },
  { "williamboman/mason-lspconfig.nvim" },
  { "hrsh7th/nvim-cmp" },
  { "hrsh7th/cmp-nvim-lsp" },
  { "hrsh7th/cmp-buffer" },
  { "hrsh7th/cmp-path" },
  { "L3MON4D3/LuaSnip" },
  { "saadparwaiz1/cmp_luasnip" },
  { "nvim-lua/plenary.nvim" },
  {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    dependencies = { "nvim-lua/plenary.nvim" },
  },
  { "nvim-lualine/lualine.nvim" },
  { "lewis6991/gitsigns.nvim" },
  { "folke/which-key.nvim" },
}, {
  ui = { border = "rounded" },
  install = { colorscheme = { "tokyonight", "gruvbox", "habamax" } },
  checker = { enabled = true, notify = false },
})
