require("config.lazy")
require("config.statusline")

-- --------------------------------- Options ------------------------------------
vim.opt.tabstop = 4      -- a Tab character is shown as 4 columns wide
vim.opt.shiftwidth = 4   -- indent size for >>, <<, and auto-indent
vim.opt.softtabstop = 4  -- Tab/Backspace in insert mode move by 4
vim.opt.expandtab = true -- insert spaces instead of a Tab character

local set = vim.opt
set.number = true
set.relativenumber = false
vim.opt.shiftwidth = 4
vim.opt.clipboard = "unnamedplus"
-- ------------------------------------------------------------------------------


-- ------------------------------  Transparent BG  ------------------------------
vim.cmd("highlight Normal guibg=NONE")
vim.cmd("highlight NormalNC guibg=NONE")
-- ------------------------------------------------------------------------------
