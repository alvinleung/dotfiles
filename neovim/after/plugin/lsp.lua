-- NOTE: to make any of this work you need a language server.
-- If you don't know what that is, watch this 5 min video:
-- https://www.youtube.com/watch?v=LaS32vctfOY

-- Reserve a space in the gutter
-- vim.opt.signcolumn = 'yes:2' -- 2 columns for warning AND git
vim.opt.signcolumn = 'yes:2'

-- local lsp_util = require('vim.lsp.util')
-- lsp_util.open_floating_preview = function(contents, syntax, opts)
--   opts = opts or {}
--   opts.width = opts.width or 64   -- Setting the width to 64 if not already set
--   opts.height = opts.height or 20 -- You can also set height or other options similarly
--   return lsp_util.open_floating_preview(contents, syntax, opts)
-- end

-- Add cmp_nvim_lsp capabilities settings to lspconfig
-- This should be executed before you configure any language server
local lspconfig_defaults = require('lspconfig').util.default_config
lspconfig_defaults.capabilities = vim.tbl_deep_extend(
  'force',
  lspconfig_defaults.capabilities,
  require('cmp_nvim_lsp').default_capabilities()
)

-- contrain the floating preview
local orig_util_open_floating_preview = vim.lsp.util.open_floating_preview
function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
  opts = opts or {}
  opts.max_width = opts.max_width or 80
  opts.max_height = opts.max_height or 20
  return orig_util_open_floating_preview(contents, syntax, opts, ...)
end

-- This is where you enable features that only work
-- if there is a language server active in the file
vim.api.nvim_create_autocmd('LspAttach', {
  desc = 'LSP actions',
  callback = function(event)
    local opts = { buffer = event.buf }
    -- code information
    vim.keymap.set('n', '<C-k>', '<cmd>lua vim.lsp.buf.hover()<cr>', opts)
    vim.keymap.set('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<cr>', opts)
    vim.keymap.set('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<cr>', opts)
    vim.keymap.set('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<cr>', opts)
    vim.keymap.set('n', 'go', '<cmd>lua vim.lsp.buf.type_definition()<cr>', opts)
    vim.keymap.set('n', 'gr', '<cmd>lua vim.lsp.buf.references()<cr>', opts)
    vim.keymap.set('n', 'gs', '<cmd>lua vim.lsp.buf.signature_help()<cr>', opts)
    vim.keymap.set('n', '<leader>rn', '<cmd>lua vim.lsp.buf.rename()<cr>', opts)
    vim.keymap.set({ 'n', 'x' }, '<F3>', '<cmd>lua vim.lsp.buf.format({async = true})<cr>', opts)
    vim.keymap.set('n', '<leader>ca', '<cmd>lua vim.lsp.buf.code_action()<cr>', opts)
  end,
})

-- Installing lsp via mason
-- https://lsp-zero.netlify.app/docs/guide/integrate-with-mason-nvim.html#integrate-with-mason-nvim
require('mason').setup({})
require('mason-lspconfig').setup({
  -- Replace the language servers listed here
  -- with the ones you want to install
  ensure_installed = { 'lua_ls', 'rust_analyzer', 'glsl_analyzer' },
  handlers = {
    function(server_name)
      require('lspconfig')[server_name].setup({})
    end,
  },
})

-- setup glsl
require 'lspconfig'.glsl_analyzer.setup {}
vim.filetype.add({
  extension = {
    frag = "glsl",
    vert = "glsl",
  },
})


-- conform for formatting
require('conform').setup({
  formatters_by_ft = {
    -- in future nvim install, make sure "prettierd" is installed on your system
    -- prettierd uses the daemon verson of prettier to reduce the startup timeout
    -- to improve performance
    javascript = { "prettierd" },
    typescript = { "prettierd" },
    javascriptreact = { "prettierd" },
    typescriptreact = { "prettierd" },
    css = { "prettierd" },
    html = { "prettierd" },
  },

  -- Format on save configuration
  format_on_save = {
    lsp_fallback = true,
    timeout_ms = 500,
  },
})

-- auto complete
local cmp = require('cmp')

cmp.setup({
  sources = {
    { name = "nvim_lsp", priority = 1000 }, -- highest priority for snippets
    { name = "luasnip",  priority = 750 },
    { name = "buffer",   priority = 500 },
  },
  snippet = {
    expand = function(args)
      -- You need Neovim v0.10 to use vim.snippet
      vim.snippet.expand(args.body)

      -- automatically jumps to the first one when expanded
      local luasnip = require("luasnip")
      if luasnip.jumpable(1) then
        luasnip.jump(1)
      end
    end,
  },
  -- pre-select the first item
  preselect = 'item',
  completion = {
    completeopt = 'menu,menuone,noinsert'
  },
  -- use enter key to select
  mapping = cmp.mapping.preset.insert({
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
    ["<Tab>"] = cmp.mapping(function(fallback)
      local luasnip = require("luasnip")
      if luasnip.expand_or_locally_jumpable() then
        luasnip.expand_or_jump()
      else
        fallback()
      end
    end, { "i", "s" }),
    ["<S-Tab>"] = cmp.mapping(function(fallback)
      local luasnip = require("luasnip")
      if luasnip.locally_jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end, { "i", "s" }),
  }),
})

-- setup LuaSnip for for snippet
local ls = require("luasnip")
ls.config.set_config({
  history = true,
  update_events = "TextChanged,TextChangedI",
})

-- Key mappings for snippet expansion and navigation
vim.keymap.set({ "i" }, "<C-K>", function() ls.expand() end, { silent = true })

-- luasnip next option
-- vim.keymap.set({ "i", "s" }, "<Tab>", function()
--   if require("luasnip").expand_or_jumpable() then
--     return "<Cmd>lua require'luasnip'.jump(1)<CR>"
--   end
--   return "<Tab>" -- pass control to the next plugin
-- end, { expr = true, silent = true })

-- vim.keymap.set({ "i", "s" }, "<Tab>", function()
--   if not ls.jumpable(1) then
--     return vim.api.nvim_feedkeys(
--       vim.api.nvim_replace_termcodes("<Tab>", true, false, true), "n", true
--     )
--   end
--   ls.jump(1)
-- end, { silent = true })

-- luasnip prev option
-- vim.keymap.set({ "i", "s" }, "<S-Tab>", function()
--   if not ls.jumpable(-1) then
--     return vim.api.nvim_feedkeys(
--       vim.api.nvim_replace_termcodes("<S-Tab>", true, false, true), "n", true
--     )
--   end
--   ls.jump(-1)
-- end, { silent = true })

vim.keymap.set({ "i", "s" }, "<C-E>", function()
  if not ls.choice_active() then return end
  ls.change_choice(1)
end, { silent = true })


-- vscode style pictogram for lsp provider
require("lspkind").setup()

-- setup for renaming across files
require("lsp-file-operations").setup({
  -- how long to wait (in milliseconds) for file rename information before cancelling
  timeout_ms = 10000,
})
