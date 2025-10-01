--
-- https://github.com/mrjones2014/smart-splits.nvim

require('smart-splits').setup({
  default_amount = 10
})

local split = require('smart-splits')

-- recommended mappings
-- resizing splits
-- these keymaps will also accept a range,
-- for example `10<A-h>` will `resize_left` by `(10 * config.default_amount)`
vim.keymap.set({ "n", "t" }, '<C-b>h', function()
  split.resize_left()
  split.resize_left()
end)
vim.keymap.set({ "n", "t" }, '<C-b>j', split.resize_down)
vim.keymap.set({ "n", "t" }, '<C-b>k', split.resize_up)
vim.keymap.set({ "n", "t" }, '<C-b>l', function()
  split.resize_right()
  split.resize_right()
end)

-- moving between splits
vim.keymap.set({ "n", "t" }, '<C-h>', split.move_cursor_left)
vim.keymap.set({ "n", "t" }, '<C-j>', split.move_cursor_down)
vim.keymap.set({ "n", "t" }, '<C-k>', split.move_cursor_up)
vim.keymap.set({ "n", "t" }, '<C-l>', split.move_cursor_right)


-- I don't really use this
-- vim.keymap.set({"n","t"}, '<C-\\>', require('smart-splits').move_cursor_previous)

-- interferes with telescope, disable
-- swapping buffers between windows
-- vim.keymap.set({"n","t"}, '<leader><leader>h', require('smart-splits').swap_buf_left)
-- vim.keymap.set({"n","t"}, '<leader><leader>j', require('smart-splits').swap_buf_down)
-- vim.keymap.set({"n","t"}, '<leader><leader>k', require('smart-splits').swap_buf_up)
-- vim.keymap.set({"n","t"}, '<leader><leader>l', require('smart-splits').swap_buf_right)
