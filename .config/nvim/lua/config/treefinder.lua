-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- optionally enable 24-bit colour
vim.opt.termguicolors = true

-- OR setup with some options
require("nvim-tree").setup({
  sort = {
    sorter = "case_sensitive",
  },
  view = {
    width = 30,
  },
  renderer = {
    group_empty = true,
  },
  filters = {
    dotfiles = true,
  },
})
local api = require("nvim-tree.api")

local function edit_or_open()
  local node = api.tree.get_node_under_cursor()

  if node.nodes ~= nil then
    -- expand or collapse folder
    api.node.open.edit()
  else
    -- open file
    api.node.open.edit()
    -- Close the tree if file was opened
    api.tree.close()
  end
end

-- open as vsplit on current node

local function opts(desc)
  return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
end

local function vsplit_preview()
  local node = api.tree.get_node_under_cursor()

  if node.nodes ~= nil then
    -- expand or collapse folder
    api.node.open.edit()
  else
    -- open file as vsplit
    api.node.open.vertical()
  end

  -- Finally refocus on tree if it was lost
  api.tree.focus()
end

-- global
vim.api.nvim_set_keymap("n", "<C-V>", ":NvimTreeToggle<cr>", {silent = true, noremap = true})

-- on_attach
-- CURRENTLY DISABLED, AS THEY INTERFERE WITH REGULAR NORMAL MODE
--vim.keymap.set("n", "l", edit_or_open,          opts("Edit Or Open"))
--vim.keymap.set("n", "L", vsplit_preview,        opts("Vsplit Preview"))
--vim.keymap.set("n", "h", api.tree.close,        opts("Close"))
--vim.keymap.set("n", "H", api.tree.collapse_all, opts("Collapse All"))


