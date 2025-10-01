-- go move is responsible for moving lines

require("gomove").setup {
  -- whether or not to map default key bindings, (true/false)
  map_defaults = false,
  -- whether or not to reindent lines moved vertically (true/false)
  reindent = true,
  -- whether or not to undojoin same direction moves (true/false)
  undojoin = true,
  -- whether to not to move past end column when moving blocks horizontally, (true/false)
  move_past_end_col = false,
}


local map = vim.api.nvim_set_keymap

-- reference
-- https://github.com/booperlv/nvim-gomove

-- move horizontally in visual mode
map("v", "<", "<Plug>GoVSMLeft", {})
map("v", ">", "<Plug>GoVSMRight", {})
map("v", "<S-Tab>", "<Plug>GoVSMLeft", {})
map("v", "<Tab>", "<Plug>GoVSMRight", {})

-- move vertically in normal mode
map("n", "<S-k>", "<Plug>GoNSMUp", {})
map("n", "<S-j>", "<Plug>GoNSMDown", {})

-- move vertically in visual mode (block selected)
map("v", "<S-k>", "<Plug>GoVSMUp", {})
map("v", "<S-j>", "<Plug>GoVSMDown", {})
