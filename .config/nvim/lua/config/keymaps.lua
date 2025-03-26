-- define common options
local opts = {
    noremap = true, -- non-recursive
    silent = true,  -- do not show message
}

-----------------
-- Normal mode --
-----------------
--

-- Set leader key
vim.g.mapleader = " "

-- File explorer
vim.keymap.set("n", "<C-n>", ":NvimTreeToggle<CR>", { silent = true, desc = "Toggle NvimTree" })
vim.keymap.set("n", "<leader>e", ":NvimTreeFocus<CR>", { silent = true, desc = "Focus NvimTree" })
vim.keymap.set("n", "<leader>E", ":NvimTreeFindFile<CR>", { silent = true, desc = "Find current file in NvimTree" })


-- Fuzzy finding (FZF)
vim.keymap.set("n", "<leader>f", ":Files!<CR>", { silent = true, desc = "FZF Files" })
vim.keymap.set("n", "<leader>s", ":RG!<CR>", { silent = true, desc = "FZF Ripgrep" })
vim.keymap.set("n", "<leader>b", ":Buffers!<CR>", { silent = true, desc = "FZF Buffers" })
vim.keymap.set("n", "<leader>h", ":History!<CR>", { silent = true, desc = "FZF File History" })
vim.keymap.set("n", "<leader>:", ":History:!<CR>", { silent = true, desc = "FZF Command History" })


-- Hint: see `:h vim.map.set()`
-- Better window navigation
vim.keymap.set('n', '<C-h>', '<C-w>h', opts)
vim.keymap.set('n', '<C-j>', '<C-w>j', opts)
vim.keymap.set('n', '<C-k>', '<C-w>k', opts)
vim.keymap.set('n', '<C-l>', '<C-w>l', opts)

-- Resize with arrows
-- delta: 2 lines
vim.keymap.set('n', '<C-Up>', ':resize -2<CR>', opts)
vim.keymap.set('n', '<C-Down>', ':resize +2<CR>', opts)
vim.keymap.set('n', '<C-Left>', ':vertical resize -2<CR>', opts)
vim.keymap.set('n', '<C-Right>', ':vertical resize +2<CR>', opts)

-- Buffer navigation
vim.keymap.set("n", "<leader>n", ":bnext<CR>", { silent = true, desc = "Next buffer" })
vim.keymap.set("n", "<leader>p", ":bprevious<CR>", { silent = true, desc = "Previous buffer" })
vim.keymap.set("n", "<leader>x", ":bd<CR>", { silent = true, desc = "Close buffer" })

-- Indentation
vim.keymap.set("v", "<", "<gv", { desc = "Outdent line" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent line" })

-- Move text up and down
vim.keymap.set("v", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("v", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("x", "<A-j>", ":move '>+1<CR>gv-gv", { desc = "Move selection down" })
vim.keymap.set("x", "<A-k>", ":move '<-2<CR>gv-gv", { desc = "Move selection up" })

-- Terminal
vim.keymap.set("n", "<leader>t", ":terminal<CR>", { desc = "Open terminal" })
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Quick save and quit
vim.keymap.set("n", "<leader>w", ":w<CR>", { desc = "Save file" })
vim.keymap.set("n", "<leader>q", ":q<CR>", { desc = "Quit" })
vim.keymap.set("n", "<leader>Q", ":qa!<CR>", { desc = "Quit without saving" })

-- Search improvements
vim.keymap.set("n", "<leader>/", ":nohlsearch<CR>", { silent = true, desc = "Clear search highlight" })


-----------------
-- Visual mode --
-----------------

-- Hint: start visual mode with the same area as the previous area and the same mode
vim.keymap.set('v', '<', '<gv', opts)
vim.keymap.set('v', '>', '>gv', opts)
