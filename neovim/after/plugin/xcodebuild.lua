-- ========================================================================
--
-- Setup for swift and mac xcode project in neovim
-- https://wojciechkulik.pl/ios/the-complete-guide-to-ios-macos-development-in-neovim
--
-- ========================================================================
require("xcodebuild").setup({
  code_coverage = {
    enabled = true,
  },
  integrations = {
    neo_tree = {
      enabled = true
    }
  }
})

vim.keymap.set("n", "<leader>xl", "<cmd>XcodebuildToggleLogs<cr>", { desc = "Toggle Xcodebuild Logs" })
vim.keymap.set("n", "<leader>xb", "<cmd>XcodebuildBuild<cr>", { desc = "Build Project" })
vim.keymap.set("n", "<leader>xr", "<cmd>XcodebuildBuildRun<cr>", { desc = "Build & Run Project" })
vim.keymap.set("n", "<leader>xt", "<cmd>XcodebuildTest<cr>", { desc = "Run Tests" })
vim.keymap.set("n", "<leader>xT", "<cmd>XcodebuildTestClass<cr>", { desc = "Run This Test Class" })
vim.keymap.set("n", "<leader>X", "<cmd>XcodebuildPicker<cr>", { desc = "Show All Xcodebuild Actions" })
vim.keymap.set("n", "<leader>xd", "<cmd>XcodebuildSelectDevice<cr>", { desc = "Select Device" })
vim.keymap.set("n", "<leader>xp", "<cmd>XcodebuildSelectTestPlan<cr>", { desc = "Select Test Plan" })
vim.keymap.set("n", "<leader>xc", "<cmd>XcodebuildToggleCodeCoverage<cr>", { desc = "Toggle Code Coverage" })
vim.keymap.set("n", "<leader>xC", "<cmd>XcodebuildShowCodeCoverageReport<cr>", { desc = "Show Code Coverage Report" })
vim.keymap.set("n", "<leader>xq", "<cmd>Telescope quickfix<cr>", { desc = "Show QuickFix List" })


-- lsp and completion
require("lspconfig")["sourcekit"].setup({
  capabilities = capabilities,
  on_attach = on_attach,
})

--
-- function setupNeotreeIntegrationManually()
--   -- local isEnabled = require("xcodebuild.core.config").options.integrations.neo_tree.enabled
--   -- if not isEnabled then
--   --   return
--   -- end
--
--   local success, events = pcall(require, "neo-tree.events")
--   if not success then
--     return
--   end
--
--   local projectManagerConfig = require("xcodebuild.core.config").options.project_manager
--   local projectManager = require("xcodebuild.project.manager")
--   local projectConfig = require("xcodebuild.project.config")
--   local cwd = vim.fn.getcwd()
--
--   local function isProjectFile(path)
--     return (projectConfig.is_app_configured() or projectConfig.is_library_configured())
--         and vim.startswith(path, cwd)
--   end
--
--   local function shouldUpdateProject(path)
--     return isProjectFile(path) and projectManagerConfig.should_update_project(path)
--   end
--
--   local function moveOrRename(data)
--     if not shouldUpdateProject(data.source) then
--       return
--     end
--
--     local isDir = vim.fn.isdirectory(data.destination) == 1
--     if isDir then
--       projectManager.move_or_rename_group(data.source, data.destination)
--     else
--       projectManager.move_file(data.source, data.destination)
--     end
--   end
--
--   events.subscribe({
--     event = "file_added",
--     handler = function(path)
--       vim.notify("triggered")
--       if not shouldUpdateProject(path) then
--         return
--       end
--
--       local isDir = vim.fn.isdirectory(path) == 1
--
--       if isDir then
--         projectManager.add_group(path)
--       else
--         projectManager.add_file(path, nil, { createGroups = true })
--       end
--     end,
--   })
--
--   events.subscribe({
--     event = "file_deleted",
--     handler = function(path)
--       if not shouldUpdateProject(path) then
--         return
--       end
--
--       local extension = vim.fn.fnamemodify(path, ":e")
--       local isDir = extension == ""
--
--       if isDir then
--         projectManager.delete_group(path)
--       else
--         projectManager.delete_file(path)
--       end
--     end,
--   })
--
--   events.subscribe({
--     event = "file_moved",
--     handler = moveOrRename,
--   })
--
--   events.subscribe({
--     event = "file_renamed",
--     handler = moveOrRename,
--   })
-- end
--
-- setupNeotreeIntegrationManually()

-- ========================================================================
--
-- The following is Debugger integrations, require nvim-dap and nvim-dap-ui
-- But this is not necessary for xcodebuild to work
--
-- ========================================================================


local xcodebuild = require("xcodebuild.integrations.dap")

-- TODO: change it to your local codelldb path
local codelldbPath = os.getenv("HOME") ..
    "/.config/nvim/__codelldb_for_xcodebuild_dap/codelldb-darwin-arm64/extension/adapter/codelldb"

xcodebuild.setup(codelldbPath)


-- custom hotkey for debug
vim.keymap.set("n", "<leader>dd", xcodebuild.build_and_debug, { desc = "Build & Debug" })
vim.keymap.set("n", "<leader>dr", xcodebuild.debug_without_build, { desc = "Debug Without Building" })
vim.keymap.set("n", "<leader>dt", xcodebuild.debug_tests, { desc = "Debug Tests" })
vim.keymap.set("n", "<leader>dT", xcodebuild.debug_class_tests, { desc = "Debug Class Tests" })
vim.keymap.set("n", "<leader>b", xcodebuild.toggle_breakpoint, { desc = "Toggle Breakpoint" })
vim.keymap.set("n", "<leader>B", xcodebuild.toggle_message_breakpoint, { desc = "Toggle Message Breakpoint" })
vim.keymap.set("n", "<leader>dx", xcodebuild.terminate_session, { desc = "Terminate Debugger" })



--
-- dapui needs to be init after dap
--
require("dapui").setup({
  controls = {
    element = "repl",
    enabled = true,
  },
  floating = {
    border = "single",
    mappings = {
      close = { "q", "<Esc>" },
    },
  },
  icons = { collapsed = "", expanded = "", current_frame = "" },
  layouts = {
    {
      elements = {
        { id = "stacks",      size = 0.25 },
        { id = "scopes",      size = 0.25 },
        { id = "breakpoints", size = 0.25 },
        { id = "watches",     size = 0.25 },
      },
      position = "left",
      size = 60,
    },
    {
      elements = {
        { id = "repl",    size = 0.35 },
        { id = "console", size = 0.65 },
      },
      position = "bottom",
      size = 10,
    },
  },
})

local dap, dapui = require("dap"), require("dapui")

dap.listeners.after.event_initialized["dapui_config"] = function()
  dapui.open()
end
dap.listeners.before.event_terminated["dapui_config"] = function()
  dapui.close()
end
dap.listeners.before.event_exited["dapui_config"] = function()
  dapui.close()
end
