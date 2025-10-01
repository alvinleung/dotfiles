require("neo-tree").setup({
  source_selector = {
    windbar = false,
    statusline = false
  },
  mappings = {
    ["<esc>"] = "cancel",
    ["<2-LeftMouse>"] = "open",
  },
  filesystem = {
    filtered_items = {
      hide_dotfiles = false,
      hide_gitignore = false,
    },
    hijack_netrw_behavior = "open_default",
    follow_current_file = {
      enabled = true,
      leave_dirs_open = true,
    },
    window = {
      mappings = {
        ["o"] = "system_open",
      },
    },
  },
  window = {
    border = "none",
  },
  default_component_configs = {
    git_status = {
      symbols = {
        -- Change type
        added     = "✚", -- NOTE: you can set any of these to an empty string to not show them
        deleted   = "✖",
        modified  = "",
        renamed   = "",
        -- Status type
        untracked = "",
        ignored   = "",
        unstaged  = "",
        staged    = "",
        conflict  = "",
      },
      align = "right",
    },
  },
  commands = {
    system_open = function(state)
      local node = state.tree:get_node()
      local path = node:get_id()
      -- macOs: open file in default application in the background.
      vim.fn.jobstart({ "open", path }, { detach = true })
    end,
  }
})

vim.keymap.set('n', '<leader>e', '<Cmd>Neotree toggle<CR>')
-- vim.keymap.set('n', '<leader>fr', ':Neotree reveal<CR>', {})

-- Auto open Neo-tree when opening Neovim
local function open_neotree(data)
  -- Check if the buffer is a real file
  local real_file = vim.fn.filereadable(data.file) == 1

  -- Check if the buffer is [No Name]
  local no_name = data.file == "" and vim.bo[data.buf].buftype == ""

  -- Only proceed if it's a real file or [No Name]
  if not real_file and not no_name then
    return
  end

  -- Open Neo-tree, left side, don't focus
  vim.cmd("Neotree show left")
end

vim.api.nvim_create_autocmd("VimEnter", {
  callback = open_neotree
})
