vim.g.mapleader = " "

-- for navigating between file explorer and screen
local function is_netrw_open()
  -- Function to check if netrw is open
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.bo[buf].filetype == "netrw" then
      return true
    end
  end
  return false
end

vim.keymap.set("n", "<leader>pv", function()
  if (is_netrw_open()) then
    vim.api.nvim_command("b #")
    return
  end

  vim.cmd.Ex()
end)

-- for closing the nwtree panel via escape
vim.keymap.set("n", "<Esc>", function()
  if (is_netrw_open()) then
    vim.api.nvim_command("b #")
    return
  end
end)

-- make capital W writes as well so it won't bark at me
vim.api.nvim_create_user_command('W', 'write', {})
vim.api.nvim_create_user_command('Wq', 'wq', {})
vim.api.nvim_create_user_command('WQ', 'wq', {})
-- and Q as well
vim.api.nvim_create_user_command('Q', 'quit', {})
vim.api.nvim_create_user_command('Qa', 'qa', {})

-- change buffers hotkeys
vim.keymap.set("n", "<C-h>", "<C-W>h")
vim.keymap.set("n", "<C-l>", "<C-W>l")
vim.keymap.set("n", "<C-k>", "<C-W>k")
vim.keymap.set("n", "<C-j>", "<C-W>j")

-- termianl — quick ways to exit terminal
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>")

-- exit terminal and go to other panels
vim.keymap.set("t", "<C-k>", "<C-\\><C-n><C-W>k")
vim.keymap.set("t", "<C-j>", "<C-\\><C-n><C-W>j")
vim.keymap.set("t", "<C-h>", "<C-\\><C-n><C-W>h")
vim.keymap.set("t", "<C-l>", "<C-\\><C-n><C-W>l")

-- move lines
-- crrently conflicting with some other plugins, couldn't figure out, use mini.move instead
-- vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
-- vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")
-- Use tmux sessionizer
-- Problem I have with move down, use mini.move
-- https://www.reddit.com/r/neovim/comments/17776xa/moving_blocks_of_code_up_and_down/


-- This is going to get me cancelled
vim.keymap.set("i", "<C-c>", "<Esc>")

vim.keymap.set("n", "Q", "<nop>")
vim.keymap.set("n", "<leader>tf", "<cmd>silent !tmux neww tmux-sessionizer<CR>")


-- ==============================================================================================
-- MY QUICK FIX JUMP SYSTEM
--
-- idea:
-- - quick fix is going to be temporary, it clear the list when the panel closes
-- - use the same ergonormics
-- ==============================================================================================
local function is_quick_fix_list_opened()
  for _, win in ipairs(vim.fn.getwininfo()) do
    if win["quickfix"] == 1 then
      return true
    end
  end
  return false
end

local function quick_fix_next()
  local qf = vim.fn.getqflist({ idx = 0, size = 0 })

  if qf.size == 0 or not is_quick_fix_list_opened() then
    vim.diagnostic.goto_next()
    return
  end

  if qf.idx < qf.size then
    vim.cmd("cnext | normal! zz")
  else
    vim.cmd("cfirst | normal! zz") -- Loop back to the first item
  end
end

local function quick_fix_prev()
  local qf = vim.fn.getqflist({ idx = 0, size = 0 })

  if qf.size == 0 or not is_quick_fix_list_opened() then
    vim.diagnostic.goto_prev()
    return
  end

  if qf.idx > 1 then
    vim.cmd("cprev | normal! zz")
  else
    vim.cmd("clast | normal! zz") -- Loop back to last item
  end
end

local function quick_fix_add()
  local filename = vim.fn.expand("%:p")
  local lnum = vim.fn.line(".")
  local text = vim.fn.getline(".")
  vim.fn.setqflist({
    { filename = filename, lnum = lnum, col = 1, text = text }
  }, 'a')

  if is_quick_fix_list_opened() then
    return
  end
  vim.cmd("copen")    -- open quickfix panel
  vim.cmd("wincmd p") -- go back to previous window
end

function quick_fix_toggle()
  if is_quick_fix_list_opened() then
    -- quick_fix_clear()
    vim.cmd("cclose")
    return
  end

  -- set the diagonistic errors to quick fix list
  --
  -- TODO: DISABLE FOR TRIAL
  -- vim.diagnostic.setqflist({ open = false })

  vim.cmd("copen")
end

local function quick_fix_delete()
  local qf = vim.fn.getqflist({ idx = 0, items = 1 })
  local idx = qf.idx
  local items = qf.items
  if idx < 1 or idx > #items then
    -- print("Invalid quickfix index")
    return
  end

  table.remove(items, idx)
  vim.fn.setqflist(items, 'r') -- replace list with updated one
end

local function quick_fix_reset()
  -- clear quick fix when the panel toggle close
  vim.fn.setqflist({}, 'r')
end

-- vim.keymap.set("n", "<leader>dj", vim.diagnostic.goto_next)
-- vim.keymap.set("n", "<leader>dk", vim.diagnostic.goto_prev)

vim.keymap.set("n", "<leader>j", quick_fix_next)
vim.keymap.set("n", "<leader>k", quick_fix_prev)
vim.keymap.set("n", "<C-q>", quick_fix_add)
vim.keymap.set("n", "<leader>qa", quick_fix_add)
vim.keymap.set("n", "<leader>qd", quick_fix_delete)
vim.keymap.set("n", "<leader>qr", quick_fix_reset)
vim.keymap.set("n", "<leader>qq", quick_fix_toggle)

-- vim.keymap.set("n", "<C-k>", "<cmd>cnext<CR>zz")
-- vim.keymap.set("n", "<C-j>", "<cmd>cprev<CR>zz")
-- vim.keymap.set("n", "<leader>k", "<cmd>lnext<CR>zz")
-- vim.keymap.set("n", "<leader>j", "<cmd>lprev<CR>zz")

-- reset quick fix list on save
vim.api.nvim_create_autocmd("BufWritePost", {
  callback = function()
    -- DISABLE FOR TRIAL
    -- vim.diagnostic.setqflist({ open = false }) -- don't open each time
  end,
})


-- =========================================================================================

-- replace current word
vim.keymap.set("n", "rr", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
-- find all word instance and replace with following
vim.keymap.set("v", "rr", function()
  -- Yank the selected text to a temporary register
  vim.cmd([[normal! "vy]])

  -- Get the yanked text
  local raw = vim.fn.getreg("v")

  -- Escape for search
  if not raw or raw:match("^%s*$") then return nil end

  -- Normalize and escape dangerous characters
  local cleaned = raw
      :gsub("\r", "")     -- Remove carriage returns
      :gsub("\t", "    ") -- Convert tabs to spaces
      :gsub("\n", "\\n")  -- Represent newlines as literal \n

  -- Escape backslashes and special characters for Vim regex
  cleaned = cleaned:gsub("\\", "\\\\")
  cleaned = vim.fn.escape(cleaned, [[\/.*$^~\]\[]])

  -- Simulate typing :%s/selected_text/selected_text
  local cmd = ":%s/" .. cleaned .. "/" .. cleaned
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes(cmd, true, false, true), "c", false)
end, { desc = "Substitute visual selection", silent = true })

-- exit terminal???
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })


-- Indent and Outdent selection with <Tab>
-- note: being handled by gomove
-- vim.api.nvim_set_keymap('v', '<Tab>', '>gv', { noremap = true, silent = true })
-- vim.api.nvim_set_keymap('v', '>', '>gv', { noremap = true, silent = true })
-- vim.api.nvim_set_keymap('v', '<S-Tab>', '<gv', { noremap = true, silent = true })
-- vim.api.nvim_set_keymap('v', '<', '<gv', { noremap = true, silent = true })



-- Post yank highlight
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})


-- for yanking to system, make clipboard the same as sys
vim.keymap.set('n', 'y', '"+y')
vim.keymap.set('n', 'yy', '"+yy')
vim.keymap.set('n', 'Y', '"+Y')
vim.keymap.set('x', 'y', '"+y')
vim.keymap.set('x', 'Y', '"+Y')


-- Yanking and pasting utility with system
vim.keymap.set("x", "<leader>p", [["_dP]], { desc = "Paste without replacing clipboard" })

vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank to system clipboard" })
vim.keymap.set("n", "<leader>yy", [["+yy]], { desc = "Yank line to system clipboard" })
vim.keymap.set("n", "<leader>Y", [["+Y]], { desc = "Yank until the end of line to system clipboard" })

vim.keymap.set({ "n", "v" }, "<leader>d", "\"_d", { desc = "Delete without affecting clipboard" })




-- ======================================
--
-- VSCode style terminal panel
--
-- ======================================

-- customize terminal visuals
vim.api.nvim_create_autocmd("TermOpen", {
  group = vim.api.nvim_create_augroup("custom-term-open", { clear = true }),
  callback = function()
    -- style the terminal
    vim.opt.number = false
    vim.opt.relativenumber = false
  end
})

-- when user focus on a temrinal, put them into insert mode
vim.api.nvim_create_autocmd({ "WinEnter", "BufWinEnter" }, {
  group = vim.api.nvim_create_augroup("custom-term-focus", { clear = true }),
  callback = function()
    local buftype = vim.api.nvim_buf_get_option(vim.api.nvim_get_current_buf(), "buftype")
    if buftype == "terminal" then
      vim.cmd("startinsert")
    end
  end,
})

-- toggle a terminal
local term_winid = nil
local term_bufnr = nil

function toggle_terminal()
  -- If terminal is open and focused, close it
  if term_winid then
    vim.api.nvim_win_close(term_winid, true)
    term_winid = nil
    return
  end

  -- If terminal window is hidden but buffer still exists → reopen it
  if term_bufnr and vim.api.nvim_buf_is_valid(term_bufnr) then
    vim.cmd.vsplit() -- or use vnew/split/tabnew as preferred
    vim.cmd.wincmd("J")
    vim.api.nvim_win_set_height(0, 15)
    vim.api.nvim_win_set_buf(0, term_bufnr)
    term_winid = vim.api.nvim_get_current_win()
    vim.cmd("startinsert")
    return
  end

  -- Otherwise, create a new terminal
  vim.cmd.vnew()
  vim.cmd.term()
  vim.cmd.wincmd("J")
  vim.cmd("startinsert")
  vim.api.nvim_win_set_height(0, 15)

  term_bufnr = vim.api.nvim_get_current_buf()
  term_winid = vim.api.nvim_get_current_win()
end

vim.keymap.set("n", "<C-t>", toggle_terminal)
vim.keymap.set("t", "<C-t>", toggle_terminal)
vim.keymap.set("t", "<Esc>", toggle_terminal)
