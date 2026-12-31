-- telescope config
-- Author: Rafael Cavalcanti <https://rafaelc.org/dev>

return {
  'nvim-telescope/telescope.nvim',
  cmd = {'Telescope'},
  branch = '0.1.x',
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find files" },
    { "<leader>fy", "<cmd>Telescope find_files prompt_title=Dotfiles cwd=$HOME find_command=dotfiles,ls-files<CR>", desc = "Find dotfiles" },
    { "<leader>fg", "<cmd>Telescope live_grep<CR>", desc = "Live grep" },
    { "<leader>fh", "<cmd>Telescope oldfiles<CR>", desc = "Recent files" },
    { "<leader>st", "<cmd>Telescope filetypes<CR>", desc = "Set filetype" },
    { "<leader>bb", "<cmd>Telescope buffers<CR>", desc = "Buffers" },
    { "<leader>cs", "<cmd>Telescope colorscheme<CR>", desc = "Colorschemes" },
    { "<leader>rr", "<cmd>Telescope registers<CR>", desc = "Registers" },
    { "<leader>hh", "<cmd>Telescope help_tags<CR>", desc = "Help tags" },
    { "<leader>kk", "<cmd>Telescope keymaps<CR>", desc = "Keymaps" },
  },
  dependencies = {
    { 'nvim-lua/plenary.nvim' },

    -- Extension to use fzf as fuzzy finder
    { 
      'nvim-telescope/telescope-fzf-native.nvim', 
      build = 'make' 
    }
  },


  config = function()
    local actions = require('telescope.actions')

    require('telescope').setup({
      defaults = {
        file_ignore_patterns =  { '.git/' },
        layout_config = {
          prompt_position = 'top',
        },
        path_display = { 'smart' },
        sorting_strategy = 'ascending',
        mappings = {
          i = {
            ['<C-j>'] = actions.move_selection_next,
            ['<C-k>'] = actions.move_selection_previous,
            ['<C-u>'] = false,  -- clear input
            ['<esc>'] = actions.close,

            -- Send selected to quickfix list and open
            ["<C-o>"] = function(p_bufnr) require("telescope.actions").send_selected_to_qflist(p_bufnr) vim.cmd.cfdo("edit") end,
          },
        },
      },
      pickers = {
        find_files = {
          hidden = true,
        },
      },
    })

    -- Extensions
    require('telescope').load_extension('fzf')
  end
}
