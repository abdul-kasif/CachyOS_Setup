return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "mocha",
      transparent_background = false,
      styles = {
        comments = { "italic" },
        conditionals = { "bold" }, -- bolds `if`, `match`, `else`
        keywords = { "bold" },     -- bolds `fn`, `let`, `pub`, `use`
        functions = {},            -- keeps function names in SemiBold
      },
      integrations = {
        cmp = true,
        fzf = true,
        gitsigns = true,
        harpoon = true,
        mason = true,
        neotree = true,
        noice = true,
        notify = true,
        treesitter = true,
        treesitter_context = true,
        which_key = true,
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
    },
  },
}
