-- You can also add or configure plugins by creating files in this `plugins/` folder
-- PLEASE REMOVE THE EXAMPLES YOU HAVE NO INTEREST IN BEFORE ENABLING THIS FILE
-- Here are some examples:

local function is_multicursor_inactive()
  local mc = package.loaded["multicursor-nvim"]

  return mc == nil or mc.numCursors() <= 1
end

---@type LazySpec
return {
  -- == Examples of Overriding Plugins ==
  ---@type LazySpec
  {
    "nvim-neo-tree/neo-tree.nvim",
    --[[ ---@module "neo-tree"
    ---@type neotree.Config ]]
    opts = {
      default_component_configs = {
        indent = {
          indent_size = 3,
          padding = 0,
        },
      },
      window = {
        position = "right",
        width = 40,
      },
      filesystem = {
        filtered_items = {
          visible = true,
          hide_hidden = false,
        },
      },
      event_handlers = {
        {
          event = "neo_tree_buffer_enter",
          handler = function()
            vim.cmd [[setlocal relativenumber]]
            vim.cmd [[setlocal number]]
          end,
        },
      },
    },
  },

  ---@type LazySpec
  {
    "akinsho/toggleterm.nvim",
    ---@module "toggleterm"
    ---@type ToggleTermConfig
    ---@diagnostic disable: missing-fields
    opts = {
      ---@param term Terminal
      ---@type number|function
      size = function(term)
        if term.direction == "horizontal" then
          return 17
        elseif term.direction == "vertical" then
          return 80
        end
      end,
      shade_terminals = false,
      shading_factor = 0,
      persist_size = true,
      shell = "nu",
    },
  },

  -- customize dashboard options
  {
    "folke/snacks.nvim",
    ---@param opts snacks.Config
    opts = function(_, opts)
      local astrocore = require "astrocore"

      local keys = opts.dashboard.preset.keys

      for i = #keys, 1, -1 do
        if keys[i].key == "s" then keys[i].action = "<Leader>S." end
      end

      keys[#keys + 1] = { icon = " ", key = "q", desc = "Quit", action = ":qa" }

      opts.dashboard = astrocore.extend_tbl(opts.dashboard, {
        preset = {
          header = table.concat({
            "███   ███████████   ",
            "███   █████████████ ",
            "███             ████",
            "███             ████",
            "███             ████",
            "███             ████",
            "███         ███████ ",
            "███   ███████████   ",
            "███   █████████████ ",
            "███             ████",
            "███             ████",
            "███             ████",
            "███             ████",
            "███         ███████ ",
            "███   ███████████   ",
          }, "\n"),
        },
      })
      opts.indent = astrocore.extend_tbl(opts.indent, {
        enabled = false,
      })
      -- opts.image = astrocore.extend_tbl(opts.image, {
      --   enabled = false,
      -- })
    end,
  },

  {
    "AstroNvim/astrolsp",
    ---@param opts AstroLSPOpts
    config = function(_, opts)
      require("astrolsp").setup(opts)

      local disabled_roots = {
        [vim.fs.normalize "D:/VisualStudioCode/"] = true,
        [vim.fs.normalize "C:/Users/sesto/Documents/Vencord/"] = true,
      }

      vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
        callback = function(args)
          local buf = args.buf
          local name = vim.api.nvim_buf_get_name(buf)
          if name == "" then return end

          local cwd = vim.fs.normalize(vim.fn.getcwd(-1, -1))
          for disabled_root in pairs(disabled_roots) do
            if cwd:find(disabled_root, 1, true) and vim.b[buf].autoformat == nil then vim.b[buf].autoformat = false end
          end
        end,
      })
    end,
  },

  {
    "max397574/better-escape.nvim",
    opts = {
      mappings = {
        c = {
          j = {
            k = "<C-c>",
            j = "<C-c>",
          },
        },
        t = {
          j = {
            k = [[<C-\><C-n>]],
          },
        },
      },
    },
  },

  {
    "folke/which-key.nvim",
    ---@module "which-key"
    ---@type wk.Opts
    opts = {
      win = {
        no_overlap = false,
      },
    },
  },

  {
    "lewis6991/gitsigns.nvim",
    ---@module "gitsigns"
    ---@type Gitsigns.Config
    opts = {
      word_diff = true,
      on_attach = function(bufnr)
        local astrocore = require "astrocore"
        local astroui = require "astroui"
        local prefix, maps = "<Leader>g", astrocore.empty_map_table()
        for _, mode in ipairs { "n", "v" } do
          maps[mode][prefix] = { desc = astroui.get_icon("Git", 1, true) .. "Git" }
        end

        maps.n[prefix .. "l"] = { function() require("gitsigns").blame_line() end, desc = "View Git blame" }
        maps.n[prefix .. "L"] =
          { function() require("gitsigns").blame_line { full = true } end, desc = "View full Git blame" }
        maps.n[prefix .. "p"] = { function() require("gitsigns").preview_hunk_inline() end, desc = "Preview Git hunk" }
        maps.n[prefix .. "r"] = { function() require("gitsigns").reset_hunk() end, desc = "Reset Git hunk" }
        maps.v[prefix .. "r"] = {
          function() require("gitsigns").reset_hunk { vim.fn.line ".", vim.fn.line "v" } end,
          desc = "Reset Git hunk",
        }
        maps.n[prefix .. "R"] = { function() require("gitsigns").reset_buffer() end, desc = "Reset Git buffer" }
        maps.n[prefix .. "s"] = { function() require("gitsigns").stage_hunk() end, desc = "Stage/Unstage Git hunk" }
        maps.v[prefix .. "s"] = {
          function() require("gitsigns").stage_hunk { vim.fn.line ".", vim.fn.line "v" } end,
          desc = "Stage Git hunk",
        }
        maps.n[prefix .. "S"] = { function() require("gitsigns").stage_buffer() end, desc = "Stage Git buffer" }
        maps.n[prefix .. "d"] = { function() require("diffview").toggle {} end, desc = "Toggle Diffview" }

        maps.n["[G"] = { function() require("gitsigns").nav_hunk "first" end, desc = "First Git hunk" }
        maps.n["]G"] = { function() require("gitsigns").nav_hunk "last" end, desc = "Last Git hunk" }
        maps.n["]g"] = { function() require("gitsigns").nav_hunk "next" end, desc = "Next Git hunk" }
        maps.n["[g"] = { function() require("gitsigns").nav_hunk "prev" end, desc = "Previous Git hunk" }
        for _, mode in ipairs { "o", "x" } do
          maps[mode]["ig"] = { ":<C-U>Gitsigns select_hunk<CR>", desc = "inside Git hunk" }
        end

        astrocore.set_mappings(maps, { buffer = bufnr })
      end,
    },
  },

  {
    "saghen/blink.cmp",
    --[[ ---@module "blink.cmp"
    ---@type blink.cmp.Config ]]
    opts = {
      completion = {
        list = {
          selection = {
            auto_insert = is_multicursor_inactive,
          },
        },
        menu = {
          -- auto_show = true,
          draw = {
            columns = {
              { "kind_icon" },
              { "label", "label_description", gap = 1 },
              { "source_name" },
            },
          },
        },
        documentation = {
          --[[ draw = function(opts)
            opts.default_implementation()
          end, ]]
        },
        ghost_text = {
          -- enabled = true,
          enabled = function() return not is_multicursor_inactive() end,
        },
      },
      cmdline = {
        completion = {
          list = {
            selection = {
              preselect = false,
              auto_insert = true,
            },
          },
          menu = {
            auto_show = true,
          },
        },
      },
    },
  },

  { -- override nvim-autopairs plugin
    "windwp/nvim-autopairs",
    config = function(plugin, opts)
      -- run default AstroNvim config
      require "astronvim.plugins.configs.nvim-autopairs"(plugin, opts)
      -- require Rule function
      local npairs = require "nvim-autopairs"
      local Rule = require "nvim-autopairs.rule"
      local cond = require "nvim-autopairs.conds"
      local ts_conds = require "nvim-autopairs.ts-conds"

      -- Add spaces between parentheses
      local brackets = { { "(", ")" }, { "[", "]" }, { "{", "}" } }
      npairs.add_rules {
        -- Rule for a pair with left-side ' ' and right side ' '
        Rule(" ", " ")
          -- Pair will only occur if the conditional function returns true
          :with_pair(function(options)
            -- We are checking if we are inserting a space in (), [], or {}
            local pair = options.line:sub(options.col - 1, options.col)
            return vim.tbl_contains({
              brackets[1][1] .. brackets[1][2],
              brackets[2][1] .. brackets[2][2],
              brackets[3][1] .. brackets[3][2],
            }, pair)
          end)
          :with_move(cond.none())
          :with_cr(cond.none())
          -- We only want to delete the pair of spaces when the cursor is as such: ( | )
          :with_del(
            function(options)
              local col = vim.api.nvim_win_get_cursor(0)[2]
              local context = options.line:sub(col - 1, col + 2)
              return vim.tbl_contains({
                brackets[1][1] .. "  " .. brackets[1][2],
                brackets[2][1] .. "  " .. brackets[2][2],
                brackets[3][1] .. "  " .. brackets[3][2],
              }, context)
            end
          ),
      }
      -- For each pair of brackets we will add another rule
      for _, bracket in pairs(brackets) do
        npairs.add_rules {
          -- Each of these rules is for a pair with left-side '( ' and right-side ' )' for each bracket type
          Rule(bracket[1] .. " ", " " .. bracket[2])
            :with_pair(cond.none())
            :with_move(function(options) return options.char == bracket[2] end)
            :with_del(cond.none())
            :use_key(bracket[2])
            -- Removes the trailing whitespace that can occur without this
            :replace_map_cr(
              function(_) return "<C-c>2xi<CR><C-c>O" end
            ),
        }
      end

      -- Move past commas and semicolons
      for _, punct in pairs { ",", ";" } do
        require("nvim-autopairs").add_rules {
          require "nvim-autopairs.rule"("", punct)
            :with_move(function(options) return options.char == punct end)
            :with_pair(function() return false end)
            :with_del(function() return false end)
            :with_cr(function() return false end)
            :use_key(punct),
        }
      end

      -- auto-pair `<>` for generics but not as greater-than/less-than operators
      npairs.add_rule(Rule("<", ">", {
        -- if you use nvim-ts-autotag, you may want to exclude these filetypes from this rule
        -- so that it doesn't conflict with nvim-ts-autotag
        "-html",
        "-javascriptreact",
        "-typescriptreact",
      }):with_pair(
        -- regex will make it so that it will auto-pair on
        -- `a<` but not `a <`
        -- The `:?:?` part makes it also
        -- work on Rust generics like `some_func::<T>()`
        cond.before_regex("%a+:?:?$", 3)
      ):with_move(function(options) return options.char == ">" end))

      -- Add trailing commas to `"'}^ inside Lua tables
      npairs.add_rules {
        Rule("{", "},", "lua")
          :with_pair(cond.not_after_regex ",")
          :with_pair(ts_conds.is_ts_node { "table_constructor" }),
        Rule("'", "',", "lua")
          :with_pair(cond.not_after_regex ",")
          :with_pair(ts_conds.is_ts_node { "table_constructor" }),
        Rule('"', '",', "lua")
          :with_pair(cond.not_after_regex ",")
          :with_pair(ts_conds.is_ts_node { "table_constructor" }),
      }
    end,
  },
}
