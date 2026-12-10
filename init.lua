require("config.lazy") 
require("config.statusline")

-- --------------------------------- Options ------------------------------------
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
