-- Set leader key
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Disable the spacebar key's default behavior in Normal and Visual modes
vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })

-- For conciseness
local opts = { noremap = true, silent = true }




-- save file
local o = { silent = true }
local save = "<cmd>w<CR>"

-- Normal: save, stay in normal mode
vim.keymap.set("n", "<C-s>", save, vim.tbl_extend("force", o, { desc = "Save" }))

-- Insert, visual, select, operator-pending: leave the mode, then save
vim.keymap.set({ "i", "x", "s", "o" }, "<C-s>", "<Esc>" .. save, vim.tbl_extend("force", o, { desc = "Save and go to normal mode" }))

-- Command-line: cancel the command (<C-c>), then save
vim.keymap.set("c", "<C-s>", "<C-c>" .. save, vim.tbl_extend("force", o, { desc = "Save and go to normal mode" }))




-- save file without auto-formatting
vim.keymap.set('n', '<leader>sn', '<cmd>noautocmd w <CR>', opts)

-- quit file
--vim.keymap.set('n', '<C-q>', '<cmd> q <CR>', opts)
vim.keymap.set( { "n", "i", "v", "x", "s", "o", "c", "t" }, "<C-q>", function()
  if vim.bo.modified then
    vim.notify("Unsaved changes! Press :wq to save and quit or :q! to discard.", vim.log.levels.WARN )
    return
  end
  vim.cmd("quit")
end, {
  desc = "Quit Neovim",
})

-- delete single character without copying into register
vim.keymap.set('n', 'x', '"_x', opts)

-- Vertical scroll and center
vim.keymap.set('n', '<C-d>', '<C-d>zz', opts)
vim.keymap.set('n', '<C-u>', '<C-u>zz', opts)

-- Find and center
vim.keymap.set('n', 'n', 'nzzzv', opts)
vim.keymap.set('n', 'N', 'Nzzzv', opts)

-- Resize with arrows
--vim.keymap.set('n', '<Up>', ':resize -2<CR>', opts)
--vim.keymap.set('n', '<Down>', ':resize +2<CR>', opts)
--vim.keymap.set('n', '<Left>', ':vertical resize -2<CR>', opts)
--vim.keymap.set('n', '<Right>', ':vertical resize +2<CR>', opts)

-- Buffers
--vim.keymap.set('n', '<Tab>', ':bnext<CR>', opts)
vim.keymap.set('n', '<S-Tab>', ':bprevious<CR>', opts)
vim.keymap.set('n', '<leader>x', ':bdelete!<CR>', opts) -- close buffer
vim.keymap.set('n', '<leader>b', '<cmd> enew <CR>', opts) -- new buffer

-- Window management
vim.keymap.set('n', '<leader>v', '<C-w>v', opts) -- split window vertically
vim.keymap.set('n', '<leader>h', '<C-w>s', opts) -- split window horizontally
vim.keymap.set('n', '<leader>se', '<C-w>=', opts) -- make split windows equal width & height
vim.keymap.set('n', '<leader>xs', ':close<CR>', opts) -- close current split window

-- Navigate between splits
vim.keymap.set('n', '<C-k>', ':wincmd k<CR>', opts)
vim.keymap.set('n', '<C-j>', ':wincmd j<CR>', opts)
vim.keymap.set('n', '<C-h>', ':wincmd h<CR>', opts)
vim.keymap.set('n', '<C-l>', ':wincmd l<CR>', opts)

-- Tabs
vim.keymap.set('n', '<leader>to', ':tabnew<CR>', opts) -- open new tab
vim.keymap.set('n', '<leader>tx', ':tabclose<CR>', opts) -- close current tab
vim.keymap.set('n', '<leader>tn', ':tabn<CR>', opts) --  go to next tab
vim.keymap.set('n', '<leader>tp', ':tabp<CR>', opts) --  go to previous tab

-- Toggle line wrapping
vim.keymap.set('n', '<leader>lw', '<cmd>set wrap!<CR>', opts)

-- Stay in indent mode
vim.keymap.set('v', '<', '<gv', opts)
vim.keymap.set('v', '>', '>gv', opts)

-- Keep last yanked when pasting
vim.keymap.set('v', 'p', '"_dP', opts)

-- Diagnostic keymaps
vim.keymap.set('n', '[d', function()
  vim.diagnostic.jump { count = -1, float = true }
end, { desc = 'Go to previous diagnostic message' })

vim.keymap.set('n', ']d', function()
  vim.diagnostic.jump { count = 1, float = true }
end, { desc = 'Go to next diagnostic message' })

vim.keymap.set('n', '<leader>d', vim.diagnostic.open_float, { desc = 'Open floating diagnostic message' })
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostics list' })




-- ==========================================
-- VS CODE STYLE KEYMAPS
-- ==========================================

-- Ctrl + D: Duplicate line / selected lines
vim.keymap.set("n", "<C-d>", "yyp", {
  desc = "Duplicate line",
})

vim.keymap.set("i", "<C-d>", "<Esc>yypgi", {
  desc = "Duplicate line",
})

vim.keymap.set("v", "<C-d>", "y'>p", {
  desc = "Duplicate selected lines",
})

-- d: Delete selected text in Visual mode
vim.keymap.set("v", "d", '"_d', {
  desc = "Delete selected text",
})

vim.keymap.set("x", "d", '"_d', {
  desc = "Delete selected text",
})

-- Alt + Up: Move line / selected lines up
vim.keymap.set("n", "<M-Up>", ":move .-2<CR>==", {
  desc = "Move line up",
  silent = true,
})

vim.keymap.set("i", "<M-Up>", "<Esc>:move .-2<CR>==gi", {
  desc = "Move line up",
})

vim.keymap.set("v", "<M-Up>", ":move '<-2<CR>gv=gv", {
  desc = "Move selected lines up",
  silent = true,
})

-- Alt + Down: Move line / selected lines down
vim.keymap.set("n", "<M-Down>", ":move .+1<CR>==", {
  desc = "Move line down",
  silent = true,
})

vim.keymap.set("i", "<M-Down>", "<Esc>:move .+1<CR>==gi", {
  desc = "Move line down",
})

vim.keymap.set("v", "<M-Down>", ":move '>+1<CR>gv=gv", {
  desc = "Move selected lines down",
  silent = true,
})

-- ========================================================================
