-- =====================================================================
-- Mellow Theme
-- =====================================================================

-- remember, autocmd is like event listener
-- this fires whenever user updated ColorScheme
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    local accent_primary = "#ACA1CF"
    local text = "#C1C0D4"
    local grey_800 = "#161617"
    local grey_700 = "#1B1B1D"
    local grey_600 = "#27272A"
    local grey_500 = "#3E3E43"
    local grey_400 = "#757581"

    -- highlight customization for barbar
    local hl = vim.api.nvim_set_hl

    hl(0, 'BufferCurrent', { fg = text, bg = grey_600, bold = false })    -- current buffer highlight
    hl(0, 'BufferCurrentSign', { fg = accent_primary })                   -- current buffer side highlight

    hl(0, 'BufferTabpageFill', { fg = text, bg = grey_800, bold = true }) -- make empty background same as buffer

    -- reset inactive buffer, I don't really use alternate buffer so its okay
    hl(0, 'BufferInactive', { fg = grey_400, bg = grey_700, bold = false })
    hl(0, 'BufferInactiveSign', { fg = grey_700, bg = grey_700, bold = false })
    hl(0, 'BufferAlternate', { fg = grey_400, bg = grey_700, bold = false })
    hl(0, 'BufferAlternateSign', { fg = grey_700, bg = grey_700, bold = false })


    -- telescope skinning, lightening the background to give it
    -- an elevated surface appearance

    hl(0, "TelescopeNormal", { bg = grey_700 })
    hl(0, "TelescopeBorder", { bg = grey_700, fg = grey_700 })

    hl(0, "TelescopePromptCounter", { bg = grey_600, fg = grey_400 })
    hl(0, "TelescopePromptNormal", { bg = grey_600 })
    hl(0, "TelescopePromptBorder", { bg = grey_600, fg = grey_600 })
    hl(0, "TelescopeResultsTitle", { bg = grey_700, fg = grey_700 })

    -- set highlight color
    hl(0, "Visual", { bg = grey_500 })

    -- lsp hover skinning
    hl(0, 'NormalFloat', { bg = grey_700 })

    -- Customize the highlight group for CursorLine
    -- hl(0, 'CursorLine', {
    --   bg = grey_600, -- Background color for GUI (hex color)
    --   ctermbg = 234,  -- Background color for terminal (256 color)
    --   cterm = 'NONE', -- Terminal attributes
    -- })

    -- local M = {}
    --
    -- M.dark = {
    --   -- Basic
    --   bg = "#161617",
    --   fg = "#c9c7cd",
    --   bg_dark = "#131314",
    --   -- Normal
    --   black = "#27272a",
    --   red = "#f5a191",
    --   green = "#90b99f",
    --   yellow = "#e6b99d",
    --   blue = "#aca1cf",
    --   magenta = "#e29eca",
    --   cyan = "#ea83a5",
    --   white = "#c1c0d4",
    --   -- Bright
    --   bright_black = "#353539",
    --   bright_red = "#ffae9f",
    --   bright_green = "#9dc6ac",
    --   bright_yellow = "#f0c5a9",
    --   bright_blue = "#b9aeda",
    --   bright_magenta = "#ecaad6",
    --   bright_cyan = "#f591b2",
    --   bright_white = "#cac9dd",
    --   -- Grays
    --   gray01 = "#1b1b1d",
    --   gray02 = "#2a2a2d",
    --   gray03 = "#3e3e43",
    --   gray04 = "#57575f",
    --   gray05 = "#757581",
    --   gray06 = "#9998a8",
    --   gray07 = "#c1c0d4",
    --   -- Special
    --   none = "NONE",
    -- }

    -- image reference
    -- https://github.com/mellow-theme/mellow.nvim/tree/716a0a70563b8b986b910e7a51f60c424fee01bc?tab=readme-ov-file#extras
    --
    -- color reference
    -- https://github.com/mellow-theme/mellow.nvim/blob/716a0a70563b8b986b910e7a51f60c424fee01bc/lua/mellow/colors.lua
    --
    local variants = require("mellow.colors")
    local cfg = require("mellow.config").config
    local c = variants[cfg.variant]

    hl(0, '@type.builtin.typescript', { link = '@type' })
    hl(0, '@tag.builtin.tsx', { link = '@tag' })
    hl(0, 'Type', { fg = c.yellow })
    hl(0, '@type.tsx', { fg = c.yellow })
    -- hl(0, '@lsp.type.interface', { fg = c.red })
    hl(0, '@lsp.type.interface', { fg = c.yellow })
    hl(0, '@namespace', { fg = c.red })

    -- hl(0, '@lsp.mod.declaration.typescriptreact', { fg = c.yellow })
    hl(0, '@lsp.typemod.parameter.declaration.typescriptreact', { fg = c.white })

    hl(0, 'Function', { fg = c.blue })
    hl(0, 'Keyword', { fg = c.cyan })

    hl(0, '@lsp.typemod.function.declaration.typescriptreact', { fg = c.bright_blue })
    hl(0, '@lsp.typemod.variable.local.typescriptreact', { fg = c.white })
    hl(0, '@property', { fg = c.bright_blue })
    hl(0, '@lsp.type.parameter.typescriptreact', { fg = c.white })
    hl(0, '@parameter', { fg = c.white })
    hl(0, '@variable', { fg = c.white })

    hl(0, '@constant.builtin', { fg = c.megenta })
    hl(0, '@boolean', { fg = c.megenta })

    hl(0, '@lsp.mod.defaultLibrary.typescriptreact', { fg = c.megenta })

    -- the context hint at the top of the buffer
    hl(0, 'TreesitterContext', { bg = grey_600 })

    -- ATTEMPT: make insertion more apparent
    vim.api.nvim_set_hl(0, "LuasnipChoiceNodeActive", { fg = "#c678dd", bg = "#3e4452", bold = true, nocombine = true })
    vim.api.nvim_set_hl(0, "LuasnipInsertNodeActive", { fg = "#98c379", bg = "#3e4452", bold = true, nocombine = true })
  end
})

vim.g.mellow_italic_functions = true
vim.g.mellow_bold_functions = true

vim.g.mellow_highlight_overrides = {
  ["NormalNC"] = { link = "Normal" }
}
vim.cmd([[colorscheme mellow]])

-- =====================================================================
-- vscode
-- =====================================================================

-- require("vscode").setup({
--
-- })
-- require("vscode").load()
-- require('lualine').setup({
--   options = {
--     theme = 'vscode',
--   },
-- })
-- -- this fixed the diagnostic color mismatch
-- vim.cmd.colorscheme "vscode"
