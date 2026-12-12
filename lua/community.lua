local utils = require "utils"
-- if true then return {} end

-- AstroCommunity: import any community modules here
-- We import this file in `lazy_setup.lua` before the `plugins/` folder.
-- This guarantees that the specs are processed before any user plugins.

---@type LazySpec
return {
  "AstroNvim/astrocommunity",
  -- import/override with your plugins folder

  { import = "astrocommunity.colorscheme" },
  -- { import = "astrocommunity.colorscheme.bluloco-nvim" },
  -- { import = "astrocommunity.colorscheme.catppuccin" },
  {
    "nyoom-engineering/oxocarbon.nvim",
    enabled = false,
  },

  { import = "astrocommunity.diagnostics.tiny-inline-diagnostic-nvim" },
  {
    "rachartier/tiny-inline-diagnostic.nvim",
    opts = {
      options = {
        multilines = {
          enabled = true,
        },
        show_source = {
          enabled = true,
        },
      },
    },
  },
  { import = "astrocommunity.diagnostics.trouble-nvim" },
  {
    "folke/trouble.nvim",
    ---@module "trouble"
    ---@type trouble.Config
    opts = {
      ---@type trouble.Window.opts
      win = {
        type = "split",
        position = "right",
        size = 40,
      },
    },
  },

  -- { import = "astrocommunity.editing-support.camouflage-nvim" },
  -- { import = "astrocommunity.editing-support.multiple-cursors-nvim" },
  { import = "astrocommunity.editing-support.neogen" },
  { import = "astrocommunity.editing-support.nvim-treesitter-endwise" },
  { import = "astrocommunity.editing-support.rainbow-delimiters-nvim" },
  {
    "HiPhish/rainbow-delimiters.nvim",
    ---@module "rainbow-delimiters"
    ---@type rainbow_delimiters.config
    opts = {
      highlight = utils.highlight,
    },
  },
  { import = "astrocommunity.editing-support.refactoring-nvim" },
  { import = "astrocommunity.editing-support.vim-move" },

  { import = "astrocommunity.git.diffview-plus-nvim" },
  -- { import = "astrocommunity.git.git-blame-nvim" },

  -- { import = "astrocommunity.media.codesnap-nvim" },
  -- { import = "astrocommunity.media.cord-nvim" },
  -- { import = "astrocommunity.media.pets-nvim" },

  { import = "astrocommunity.pack.cmake" },
  { import = "astrocommunity.pack.cpp" },
  { import = "astrocommunity.pack.cs-omnisharp" },
  -- { import = "astrocommunity.pack.eslint" },
  { import = "astrocommunity.pack.godot" },
  { import = "astrocommunity.pack.golangci-lint" },
  { import = "astrocommunity.pack.html-css" },
  { import = "astrocommunity.pack.java" },
  { import = "astrocommunity.pack.json" },
  { import = "astrocommunity.pack.just" },
  -- { import = "astrocommunity.pack.kotlin" },
  { import = "astrocommunity.pack.lua" },
  { import = "astrocommunity.pack.markdown" },
  { import = "astrocommunity.pack.nushell" },
  { import = "astrocommunity.pack.odin" },
  { import = "astrocommunity.pack.oxlint" },
  { import = "astrocommunity.pack.ps1" },
  { import = "astrocommunity.pack.python.base" },
  { import = "astrocommunity.pack.python.ruff" },
  { import = "astrocommunity.pack.python.ty" },
  { import = "astrocommunity.pack.rust" },
  -- { import = "astrocommunity.pack.sql" },
  { import = "astrocommunity.pack.svelte" },
  { import = "astrocommunity.pack.toml" },
  -- { import = "astrocommunity.pack.typescript-all-in-one" },
  { import = "astrocommunity.pack.typescript" },
  { import = "astrocommunity.pack.yaml" },

  -- { import = "astrocommunity.recipes.diagnostic-virtual-lines-current-line" },
  { import = "astrocommunity.recipes.heirline-mode-text-statusline" },
  { import = "astrocommunity.recipes.heirline-vscode-winbar" },
  { import = "astrocommunity.recipes.picker-lsp-mappings" },

  { import = "astrocommunity.scrolling.neoscroll-nvim" },
  { import = "astrocommunity.scrolling.nvim-scrollbar" },

  { import = "astrocommunity.terminal-integration.flatten-nvim" },

  { import = "astrocommunity.workflow.hardtime-nvim" },
  {
    "m4xshen/hardtime.nvim",
    opts = {
      disable_mouse = false,
      disabled_keys = {
        ["<Esc>"] = { "i" },
      },
      -- hints = {
      --   ["<Esc>"] = {
      --     message = function() return "Use jk instead of <Esc>" end,
      --     length = 1,
      --   },
      -- },
    },
  },
  { import = "astrocommunity.workflow.precognition-nvim" },
  {
    "tris203/precognition.nvim",
    branch = "feat/multiple-cursor-support",
    ---@module "precognition"
    ---@type Precognition.Config
    ---@diagnostic disable: missing-fields
    opts = {
      startVisible = false,
    },
  },
}
