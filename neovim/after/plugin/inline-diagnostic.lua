-- for setup
-- https://github.com/rachartier/tiny-inline-diagnostic.nvim?source=post_page-----c0387ddc6e63---------------------------------------

-- attempting to fix the DiagnosticWarn color, but not working apparently
-- local c = require('vscode.colors').get_colors()
-- vim.api.nvim_set_hl(1, 'DiagnosticWarn', { fg = c.vscYellow, bg = c.vscYellow })
-- vim.api.nvim_set_hl(1, 'DiagnosticError', { fg = c.vscRed, bg = c.vscRed })


require('tiny-inline-diagnostic').setup({
  -- Style preset for diagnostic messages
  -- Available options:
  -- "modern", "classic", "minimal", "powerline",
  -- "ghost", "simple", "nonerdfont", "amongus"
  preset = "classic",

  transparent_bg = false,         -- Set the background of the diagnostic to transparent
  transparent_cursorline = false, -- Set the background of the cursorline to transparent (only one the first diagnostic)

  hi = {
    error = "DiagnosticWarn", -- Highlight group for error messages
    warn = "DiagnosticWarn",  -- Highlight group for warning messages
    info = "DiagnosticInfo",  -- Highlight group for informational messages
    hint = "DiagnosticHint",  -- Highlight group for hint or suggestion messages
    arrow = "NonText",        -- Highlight group for diagnostic arrows

    -- Background color for diagnostics
    -- Can be a highlight group or a hexadecimal color (#RRGGBB)
    background = "CursorLine",

    -- Color blending option for the diagnostic background
    -- Use "None" or a hexadecimal color (#RRGGBB) to blend with another color

    mixing_color = "None",
  },

})
-- Only if needed in your configuration, if you already have native LSP diagnostics
vim.diagnostic.config({ virtual_text = false })
