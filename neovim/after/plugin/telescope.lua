-- Telescope setup
require("telescope").setup {
  defaults = {
    sorting_strategy = "ascending",
    layout_config = {
      horizontal = {
        prompt_position = "top",
        preview_width = 0.5,
      },
    },
  },
}

local builtin = require('telescope.builtin')

vim.keymap.set('n', '<leader> ', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>/', builtin.live_grep, { desc = 'Telescope live grep' })

vim.keymap.set('n', '<C-p>', builtin.git_files, { desc = 'Find in git files' })
vim.keymap.set('n', '<leader>ps', function()
  builtin.grep_string({ search = vim.fn.input("Grep > ") });
end, { desc = 'Find in git files' })



require("telescope").load_extension "frecency"
