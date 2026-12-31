-- colorscheme config
-- Author: Rafael Cavalcanti <https://rafaelc.org/dev>

-- Use truecolors
vim.opt.termguicolors = true

vim.keymap.set("n", "<leader>cd", function ()
  vim.o.background = vim.o.background == "dark" and "light" or "dark"
end, { desc = "Toggle light/dark background" })

return {
  {
    "morhetz/gruvbox",
    init = function ()
      -- Enable italics (must precede theme setting)
      vim.g.gruvbox_italic = 1
    end,
    event = "VeryLazy",
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    event = "VeryLazy",
    opts = {
      transparent_background = false,
      dim_inactive = {
        enabled = true,
      },
    },
  },
  {
    "rebelot/kanagawa.nvim",
    event = "VeryLazy",
    opts = {
      colors = {
        -- Replace wave's yellowish text with a cooler white
        palette = { fujiWhite = "#D5D8E0" },
      },
    },
  },
  {
    "folke/tokyonight.nvim",
    event = "VeryLazy",
    init = function ()
      vim.cmd.colorscheme("tokyonight")
    end,
  },
  { "rose-pine/neovim", name = "rose-pine", event = "VeryLazy" },
}
