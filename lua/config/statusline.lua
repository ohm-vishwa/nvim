vim.opt.laststatus = 2
vim.opt.showmode = false

-- Statusline colors
vim.api.nvim_set_hl(0, "StatusNormal", { fg = "#ffffff", bg = "#2563eb", bold = true })
vim.api.nvim_set_hl(0, "StatusInsert", { fg = "#ffffff", bg = "#16a34a", bold = true })
vim.api.nvim_set_hl(0, "StatusVisual", { fg = "#ffffff", bg = "#9333ea", bold = true })
vim.api.nvim_set_hl(0, "StatusReplace", { fg = "#ffffff", bg = "#dc2626", bold = true })
vim.api.nvim_set_hl(0, "StatusCommand", { fg = "#ffffff", bg = "#d97706", bold = true })

-- Built-in statusline
vim.opt.statusline = table.concat({
  "%{%v:lua.StatusMode()%}",
  " %F",
  "%=",
  "%P",
  "  %l:%c ",
})



_G.StatusMode = function()
  local mode = vim.fn.mode()

  local modes = {
    n = { " NORMAL ", "StatusNormal" },
    i = { " INSERT ", "StatusInsert" },
    v = { " VISUAL ", "StatusVisual" },
    V = { " V-LINE ", "StatusVisual" },
    ["\22"] = { " V-BLOCK ", "StatusVisual" },
    R = { " REPLACE ", "StatusReplace" },
    c = { " COMMAND ", "StatusCommand" },
  }

  local current = modes[mode] or { " " .. mode .. " ", "StatusNormal" }

  return "%#" .. current[2] .. "#" .. current[1] .. "%*"
end
