-- if true then return {} end

-- AstroCore provides a central place to modify mappings, vim options, autocommands, and more!
-- Configuration documentation can be found with `:h astrocore`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

---Places the cursor line at specified fraction of the screen. TODO: improve this to detect codelens extra lines lol
---@param fraction number
local function place_line_at_fraction(fraction)
  local height = vim.api.nvim_win_get_height(0) - 2
  local target_row = math.max(1, math.floor(height * fraction + 0.5))

  local current_line = vim.fn.line "."
  local topline = math.max(1, current_line - target_row + 1)

  vim.fn.winrestview { topline = topline }
end

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    -- Configure core features of AstroNvim
    -- features = {
    --   large_buf = { size = 1024 * 256, lines = 10000 }, -- set global limits for large files for disabling features like treesitter
    --   autopairs = true, -- enable autopairs at start
    --   cmp = true, -- enable completion at start
    --   diagnostics = { virtual_text = true, virtual_lines = false }, -- diagnostic settings on startup
    --   highlighturl = true, -- highlight URLs at start
    --   notifications = true, -- enable notifications at start
    -- },
    -- -- Diagnostics configuration (for vim.diagnostics.config({...})) when diagnostics are on
    -- diagnostics = {
    --   virtual_text = true,
    --   underline = true,
    -- },
    -- passed to `vim.filetype.add`
    filetypes = {
      -- see `:h vim.filetype.add` for usage
      extension = {
        -- foo = "fooscript",
        nuon = "json",
      },
      -- filename = {
      --   [".foorc"] = "fooscript",
      -- },
      pattern = {
        -- [".*/etc/foo/.*"] = "fooscript",
        [".*/%.github/workflows/.*%.ya?ml"] = "yaml.ghactions",
      },
    },
    -- vim options can be configured here
    options = {
      opt = { -- vim.opt.<key>
        relativenumber = true, -- sets vim.opt.relativenumber
        number = true, -- sets vim.opt.number
        spell = false, -- sets vim.opt.spell
        signcolumn = "yes", -- sets vim.opt.signcolumn to yes
        wrap = true, -- sets vim.opt.wrap
        -- shiftwidth = 8,
        tabstop = 8,
        list = true,
        exrc = true,
        secure = true,
        formatoptions = "jcq",
      },
      g = { -- vim.g.<key>
        -- configure global vim variables (vim.g)
        -- NOTE: `mapleader` and `maplocalleader` must be set in the AstroNvim opts or before `lazy.setup`
        -- This can be found in the `lua/lazy_setup.lua` file
        rust_recommended_style = false,
      },
    },
    -- Mappings can be configured through AstroCore as well.
    -- NOTE: keycodes follow the casing in the vimdocs. For example, `<Leader>` must be capitalized
    mappings = {
      -- first key is the mode
      n = {
        -- second key is the lefthand side of the map

        -- navigate buffer tabs
        ["]b"] = { function() require("astrocore.buffer").nav(vim.v.count1) end, desc = "Next buffer" },
        ["[b"] = { function() require("astrocore.buffer").nav(-vim.v.count1) end, desc = "Previous buffer" },

        -- mappings seen under group name "Buffer"
        ["<Leader>bd"] = {
          function()
            require("astroui.status.heirline").buffer_picker(
              function(bufnr) require("astrocore.buffer").close(bufnr) end
            )
          end,
          desc = "Close buffer from tabline",
        },

        ["<Leader>N"] = {
          function() require("snacks").notifier.show_history() end,
          desc = "Show Notifications History",
        },

        ["<Leader>u°"] = {
          ":set list!<CR>",
          desc = "Toggle invisible chars",
        },

        ["zh"] = {
          function() place_line_at_fraction(0.25) end,
          desc = "1/4 screen",
        },
        ["zl"] = {
          function() place_line_at_fraction(0.75) end,
          desc = "3/4 screen",
        },

        -- tables with just a `desc` key will be registered with which-key if it's installed
        -- this is useful for naming menus
        -- ["<Leader>b"] = { desc = "Buffers" },

        -- setting a mapping to false will disable it
        -- ["<C-S>"] = false,

        ["<Leader>gd"] = {
          function() require("diffview").toggle {} end,
          desc = "Toggle Diffview",
        },

        ["<Leader>th"] = {
          "<Cmd>ToggleTerm direction=horizontal<CR>",
          desc = "ToggleTerm horizontal split",
        },
        ["<Leader>tv"] = {
          "<Cmd>ToggleTerm direction=vertical<CR>",
          desc = "ToggleTerm vertical split",
        },

        ["<Leader>O"] = {
          function() require("precognition").peek() end,
          desc = "Peek Precognition Hints",
        },
        ["<Leader>P"] = {
          function() require("precognition").toggle() end,
          desc = "Toggle Precognition Hints",
        },
      },

      x = {
        ["<Leader>("] = {
          "gb",
          remap = true,
          desc = "Toggle comment block",
        },
      },
    },
  },
}
