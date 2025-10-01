vim.keymap.set('n', 'gt', function()
  local api = require('Comment.api')
  local line = vim.api.nvim_get_current_line()

  if line:match('^%s*$') then
    -- Empty or whitespace-only line, use linewise.eol
    api.insert.linewise.eol()
  else
    -- Non-empty line, use standard toggle
    api.toggle.linewise.current()
  end
end, { desc = 'Toggle comment on current line or EOL if empty' })

vim.keymap.set('n', 'gt', function()
  local api = require('Comment.api')
  local line = vim.api.nvim_get_current_line()

  if line:match('^%s*$') then
    -- Empty or whitespace-only line, use linewise.eol
    api.insert.linewise.eol()
  else
    -- Non-empty line, use standard toggle
    api.toggle.linewise.current()
  end
end, { desc = 'Toggle comment on current line or EOL if empty' })


-- Visual mode commenting for selected text
-- vim.keymap.set('x', 'gt', function()
--   local esc = vim.api.nvim_replace_termcodes('<ESC>', true, false, true)
--   vim.api.nvim_feedkeys(esc, 'nx', false)
--   require('Comment.api').toggle.linewise(vim.fn.visualmode())
-- end, { desc = 'Toggle comment on selection' })
--

vim.keymap.set('x', 'gt', function()
  local esc = vim.api.nvim_replace_termcodes('<ESC>', true, false, true)
  vim.api.nvim_feedkeys(esc, 'nx', false)

  local api = require('Comment.api')
  local ts_utils = require('nvim-treesitter.ts_utils')

  local mode = vim.fn.visualmode()
  local node = ts_utils.get_node_at_cursor()

  -- Walk up to find if inside a JSX tag
  while node do
    local type = node:type()
    if
        type == "jsx_element" or
        type == "jsx_opening_element" or
        type == "jsx_self_closing_element"
    then
      api.toggle.blockwise(mode)
      return
    end
    node = node:parent()
  end

  -- Default fallback
  api.toggle.linewise(mode)
end, { desc = 'Toggle comment on TSX tag (blockwise) or text (linewise)' })
