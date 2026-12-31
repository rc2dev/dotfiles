-- nerdcommenter config
-- Author: Rafael Cavalcanti <https://rafaelc.org/dev>

return {
  "preservim/nerdcommenter",

  keys = {
    { "<leader>cc", "<plug>NERDCommenterToggle", mode = { "n", "x" }, desc = "Toggle comment" },
  },

  init = function ()
    vim.g.NERDCreateDefaultMappings = 0
  end
}
