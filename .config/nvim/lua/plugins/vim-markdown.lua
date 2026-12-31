-- vim-markdown config
-- Author: Rafael Cavalcanti <https://rafaelc.org/dev>

return {
  "preservim/vim-markdown",
  ft = "markdown",

  dependencies = {
    "godlygeek/tabular", -- Needed by :TableFormat
  },

  -- With ft, these are buffer-local
  keys = {
    { "]]", "<Plug>Markdown_MoveToNextHeader", ft = "markdown" },
    { "[[", "<Plug>Markdown_MoveToPreviousHeader", ft = "markdown" },
    { "][", "<Plug>Markdown_MoveToNextSiblingHeader", ft = "markdown" },
    { "[]", "<Plug>Markdown_MoveToPreviousSiblingHeader", ft = "markdown" },
    { "]u", "<Plug>Markdown_MoveToParentHeader", ft = "markdown" },
    { "]h", "<Plug>Markdown_MoveToCurHeader", ft = "markdown" },

    -- Custom, not a plugin default
    { "<leader>tf", "<cmd>TableFormat<CR>", ft = "markdown", desc = "Format markdown table" },
  },

  init = function ()
    vim.g.vim_markdown_toc_autofit = 1
    vim.g.vim_markdown_frontmatter = 1
    vim.g.vim_markdown_auto_insert_bullets = 0
    vim.g.vim_markdown_new_list_item_indent = 0

    -- Try to fix automatic toggling of folding while typing on insert mode
    vim.g.vim_markdown_folding_style_pythonic = 1

    -- Don't set default mappings, as plugin's gx doesn't work.
    -- We manually defined them above on keys, excluding gx and ge.
    vim.g.vim_markdown_no_default_key_mappings = 1
  end
}
