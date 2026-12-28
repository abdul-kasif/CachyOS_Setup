return {
  {
    "akinsho/bufferline.nvim",
    enabled = false,
  },
  {
    "nvim-lualine/lualine.nvim",
    init = function()
      vim.opt.laststatus = 0
      vim.opt.cmdheight = 0
      -- Render lualine on Row 1 (tabline) and reserve Row 2 (winbar) as a clean empty spacer
      vim.opt.showtabline = 2
      vim.opt.winbar = " "
    end,
    opts = function(_, opts)
      local C = require("catppuccin.palettes").get_palette("mocha")

      -- Make the Row 2 spacer completely invisible (#1e1e2e)
      vim.api.nvim_set_hl(0, "WinBar", { bg = C.base })
      vim.api.nvim_set_hl(0, "WinBarNC", { bg = C.base })

      -- Sleek, low-profile pill colors (colored text on subtle #313244 surface)
      local sleek_pills = {
        normal = {
          a = { bg = C.surface0, fg = C.blue, gui = "bold" },
          b = { bg = C.surface0, fg = C.mauve },
          c = { bg = C.base, fg = C.text },
        },
        insert = {
          a = { bg = C.surface0, fg = C.green, gui = "bold" },
          b = { bg = C.surface0, fg = C.mauve },
          c = { bg = C.base, fg = C.text },
        },
        visual = {
          a = { bg = C.surface0, fg = C.mauve, gui = "bold" },
          b = { bg = C.surface0, fg = C.mauve },
          c = { bg = C.base, fg = C.text },
        },
        replace = {
          a = { bg = C.surface0, fg = C.red, gui = "bold" },
          b = { bg = C.surface0, fg = C.mauve },
          c = { bg = C.base, fg = C.text },
        },
        command = {
          a = { bg = C.surface0, fg = C.peach, gui = "bold" },
          b = { bg = C.surface0, fg = C.mauve },
          c = { bg = C.base, fg = C.text },
        },
        inactive = {
          a = { bg = C.base, fg = C.overlay0 },
          b = { bg = C.base, fg = C.overlay0 },
          c = { bg = C.base, fg = C.overlay0 },
        },
      }

      local gap = {
        function()
          return " "
        end,
        color = { bg = C.base },
        padding = 0,
      }

      opts.options = vim.tbl_deep_extend("force", opts.options or {}, {
        theme = sleek_pills,
        section_separators = { left = "", right = "" },
        component_separators = { left = "", right = "" },
      })

      local top_bar = {
        lualine_a = {
          { "mode", icon = "", separator = { left = "", right = "" }, padding = { left = 1, right = 1 } },
          gap,
        },
        lualine_b = {
          { "branch", icon = "", separator = { left = "", right = "" }, padding = { left = 1, right = 1 } },
          gap,
        },
        lualine_c = {
          {
            "filename",
            path = 1,
            symbols = { modified = " ●", readonly = " ", unnamed = "[No Name]" },
            color = { fg = C.subtext1, bg = C.base },
          },
        },
        lualine_x = {
          {
            "diagnostics",
            symbols = { error = " ", warn = " ", info = " ", hint = " " },
          },
        },
        lualine_y = {
          { "filetype", separator = { left = "", right = "" }, padding = { left = 1, right = 1 } },
          gap,
        },
        lualine_z = {
          { "location", icon = "", separator = { left = "", right = "" }, padding = { left = 1, right = 1 } },
        },
      }

      -- Put lualine into the top tabline so Row 2 remains a permanent empty buffer gap
      opts.tabline = top_bar
      opts.winbar = {}
      opts.inactive_winbar = {}
      opts.sections = {}
      opts.inactive_sections = {}
    end,
  },
}
