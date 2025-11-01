local M = {}

-- add extra plugins here
M.plugins = {
  -- { "Shatur/neovim-ayu" },
  {
    "darianmorat/gruvdark.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
  },
  {
    "mikavilpas/yazi.nvim",
    event = "VeryLazy",
    keys = {
      -- 👇 in this section, choose your own keymappings!
      {
        "<leader>a",
        "<cmd>Yazi<cr>",
        desc = "Open yazi at the current file",
      },
      {
        -- Open in the current working directory
        "<leader>cw",
        "<cmd>Yazi cwd<cr>",
        desc = "Open the file manager in nvim's working directory",
      },
      {
        -- NOTE: this requires a version of yazi that includes
        -- https://github.com/sxyazi/yazi/pull/1305 from 2024-07-18
        "<c-up>",
        "<cmd>Yazi toggle<cr>",
        desc = "Resume the last yazi session",
      },
    },
    opts = {
      -- if you want to open yazi instead of netrw, see below for more info
      open_for_directories = false,
      keymaps = {
        show_help = "<f1>",
      },
      yazi_floating_window_border = "none"
    },
  },
  {
    "lervag/vimtex",
    lazy = false, -- we don't want to lazy load VimTeX
    -- tag = "v2.15", -- uncomment to pin to a specific release
    init = function()
      -- VimTeX configuration goes here, e.g.
      vim.g.vimtex_view_method = "skim"
      vim.g.vimtex_view_skim_sync = 1
      vim.g.vimtex_view_skim_activate = 1
      vim.g.vimtex_quickfix_mode = 0
      -- vim.g.tex_conceal = "abdmg"
    end,
  },
  {
    {
      "kdheepak/cmp-latex-symbols",
    },
    {
      "saghen/blink.cmp",
      dependencies = {
        {
          "L3MON4D3/LuaSnip",
          version = "v2.*",
          config = function()
            local luasnip = require("luasnip")

            luasnip.add_snippets("tex", require("snippets.latex"))
          end
        },
      },
      version = "1.*",

      ---@module 'blink.cmp'
      opts = {
        keymap = {
          ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
          ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
          ["<CR>"] = { "select_and_accept", "fallback" },
          ["<C-e>"] = { "hide", "fallback" },
        },

        appearance = {
          nerd_font_variant = "mono",
        },
        signature = {
          enabled = true,
          window = {
            show_documentation = false,
          },
        },
        completion = {
          trigger = {
            show_on_insert_on_trigger_character = false,
            show_on_accept_on_trigger_character = false,
            show_on_blocked_trigger_characters = { "{", "(", "}", ")" },
          },
          documentation = {
            auto_show = true,
            auto_show_delay_ms = 0,
          },
          menu = {
            scrollbar = false,
            draw = {
              columns = {
                { "kind_icon" },
                { "label",             "label_description", gap = 1 },
                { "kind",              gap = 1 },
                { "label_description", gap = 1 },
                { "source_name",       gap = 1 },
              },
              components = {
                kind_icon = {
                  ellipsis = false,
                  width = { fill = true },
                  text = function(ctx)
                    local kind_icons = {
                      Function = "λ", -- Lambda symbol for functions
                      Method = "∂", -- Lambda symbol for methods
                      Field = "󰀫", -- Lambda symbol for methods
                      Variable = "󰀫", -- Lambda symbol for methods
                      Property = "󰀫", -- Lambda symbol for methods
                      Keyword = "k", -- Lambda symbol for methods
                      Struct = "Π", -- Lambda symbol for methods
                      Enum = "τ", -- Lambda symbol for methods
                      EnumMember = "τ", -- Lambda symbol for methods
                      Snippet = "⊂",
                      Text = "τ",
                      Module = "⌠",
                      Constructor = "∑",
                    }

                    local icon = kind_icons[ctx.kind]
                    if icon == nil then
                      icon = ctx.kind_icon
                    end
                    return icon
                  end,
                },
              },
            },
          },
        },
        snippets = {
          preset = "luasnip",
          -- Function to use when expanding LSP provided snippets
          expand = function(snippet)
            vim.snippet.expand(snippet)
          end,
          -- Function to use when checking if a snippet is active
          active = function(filter)
            return vim.snippet.active(filter)
          end,
          -- Function to use when jumping between tab stops in a snippet, where direction can be negative or positive
          jump = function(direction)
            vim.snippet.jump(direction)
          end,
        },
        sources = {
          default = { "lsp", "path", "snippets", "buffer" },
        },
        fuzzy = { implementation = "prefer_rust_with_warning" },
      },
      opts_extend = { "sources.default" },
    },
  }, {
  "goolord/alpha-nvim",
  dependencies = {
    "echasnovski/mini.icons",
  },

  config = function()
    local alpha = require("alpha")
    local dashboard = require("alpha.themes.dashboard")

    dashboard.section.buttons.val = {
      -- dashboard.button("e", "  > New file", ":ene <BAR> startinsert <CR>"),
      dashboard.button("b", "λ  > Browse files", ":Yazi<CR>"),
      dashboard.button("f", "λ  > Find file", ":Telescope find_files<CR>"),
      dashboard.button("r", "λ  > Recent", ":Telescope oldfiles<CR>"),
    }

    alpha.setup(dashboard.opts)
  end,
},
  {
    "rose-pine/neovim",
    name = "rose-pine",
    config = function()
      vim.cmd("colorscheme rose-pine")
    end
  },
  {
    "f-person/auto-dark-mode.nvim",
    config = {
      update_interval = 1000,
      set_dark_mode = function()
        vim.cmd.colorscheme('gruvdark')
      end,
      set_light_mode = function()
        vim.cmd.colorscheme('rose-pine')
      end,
    },
  }
}

-- add extra configuration options here, like extra autocmds etc.
-- feel free to create your own separate files and require them in here
M.configs = function()
  require('lualine').setup {
    options = {
      -- Set the theme to gruvbox
      theme = 'gruvbox',
      -- Add icon support (requires nvim-web-devicons)
      icons_enabled = true,
    },
    -- For a simple, flat look, you can also remove separators
    -- options = {
    --   theme = 'gruvbox',
    --   icons_enabled = true,
    --   component_separators = '',
    --   section_separators = '',
    -- },
    sections = {
      -- Standard components
      lualine_a = { 'mode' },
      lualine_b = { 'branch', 'diff', 'diagnostics' },
      lualine_c = { 'filename' },
      lualine_x = { 'filetype' },
      lualine_y = { 'progress' },
      lualine_z = { 'location' }
    }
  }
  require('rose-pine').setup({
    variant = "dawn",
    styles = {
      bold = true,
      italic = true,
      transparency = true,
    },
  })
end

-- add servers to be used for auto formatting here
M.formatting_servers = {
  rust_analyzer = {},
  lua_ls = {},
}

-- add Tree-sitter to auto-install
M.ensure_installed = { "toml" }

-- add any null-ls sources you want here
M.setup_sources = function(b)
  return {
    b.formatting.autopep8,
    b.formatting.prettier.with {
      extra_filetypes = { "toml" },
      extra_args = { "--no-semi", "--single-quote", "--jsx-single-quote" },
    },
    b.formatting.black.with {
      extra_args = { "--fast" },
    },
    b.formatting.stylua,
  }
end

return M
