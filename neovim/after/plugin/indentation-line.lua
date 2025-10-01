-- FURTHER CONFIGURATIONS
--
-- https://github.com/lukas-reineke/indent-blankline.nvim

local highlight_emphasized = {
  "RainbowYellow",
  "RainbowViolet",
  "RainbowBlue",
}

local highlight_default = {
  "LineSubtle",
  "LineSubtle",
  "LineSubtle",
}

local hooks = require "ibl.hooks"
-- create the highlight groups in the highlight setup hook, so they are reset
-- every time the colorscheme changes
hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
  -- custom
  vim.api.nvim_set_hl(0, "LineSubtle", { fg = "#27272A" })
  vim.api.nvim_set_hl(0, "LineHighlightPrimary", { fg = "#ACA1CF" })
  vim.api.nvim_set_hl(0, "LineHighlight", { fg = "#3E3E43" })

  -- preset
  vim.api.nvim_set_hl(0, "RainbowRed", { fg = "#E06C75" })
  vim.api.nvim_set_hl(0, "RainbowYellow", { fg = "#E5C07B" })
  vim.api.nvim_set_hl(0, "RainbowBlue", { fg = "#61AFEF" })
  vim.api.nvim_set_hl(0, "RainbowOrange", { fg = "#D19A66" })
  vim.api.nvim_set_hl(0, "RainbowGreen", { fg = "#98C379" })
  vim.api.nvim_set_hl(0, "RainbowViolet", { fg = "#C678DD" })
  vim.api.nvim_set_hl(0, "RainbowCyan", { fg = "#56B6C2" })
end)

require("ibl").setup {
  -- indent = { highlight = { "LineSubtle" }, char = "▏" },
  -- scope = { highlight = { "RainbowYellow" }, char = "▏" }
  indent = { highlight = highlight_default, char = "▏" },
  scope = { highlight = highlight_emphasized, char = "▏" }
}

hooks.register(hooks.type.SCOPE_HIGHLIGHT, hooks.builtin.scope_highlight_from_extmark)
