
local M = {}

-- ==========================================
-- SETTINGS
-- ==========================================

M.terminal_height = 12
M.runner_height = 4

M.shell = vim.o.shell ~= "" and vim.o.shell or "bash"

local terminal = {
  buf = nil,
  win = nil,
}

local runner = {
  buf = nil,
  win = nil,
  job = nil,
}

-- ==========================================
-- COMMON HELPERS
-- ==========================================

local function valid_buf(buf)
  return buf and vim.api.nvim_buf_is_valid(buf)
end

local function valid_win(win)
  return win and vim.api.nvim_win_is_valid(win)
end

local function open_bottom(buf, height)
  vim.cmd("botright " .. height .. "new")

  local win = vim.api.nvim_get_current_win()

  if buf then
    vim.api.nvim_win_set_buf(win, buf)
  end

  vim.wo[win].number = false
  vim.wo[win].relativenumber = false
  vim.wo[win].signcolumn = "no"

  return win
end

local function enter_terminal()
  vim.cmd("startinsert")
end

-- ==========================================
-- INTEGRATED TERMINAL
-- ==========================================

function M.terminal_toggle()
  -- Hide terminal without killing its shell
  if valid_win(terminal.win) then
    vim.api.nvim_win_close(terminal.win, false)
    terminal.win = nil
    return
  end

  if valid_buf(terminal.buf) then
    terminal.win = open_bottom(terminal.buf, M.terminal_height)
  else
    terminal.win = open_bottom(nil, M.terminal_height)
    terminal.buf = vim.api.nvim_get_current_buf()

    vim.fn.termopen(M.shell, {
      cwd = vim.fn.getcwd(),
    })
  end

  enter_terminal()
end

function M.terminal_close()
  if valid_win(terminal.win) then
    vim.api.nvim_win_close(terminal.win, true)
  end

  if valid_buf(terminal.buf) then
    vim.api.nvim_buf_delete(terminal.buf, { force = true })
  end

  terminal.buf = nil
  terminal.win = nil
end

function M.terminal_focus()
  if valid_win(terminal.win) then
    vim.api.nvim_set_current_win(terminal.win)
    enter_terminal()
  end
end

function M.terminal_resize(height)
  M.terminal_height = height or M.terminal_height

  if valid_win(terminal.win) then
    vim.api.nvim_win_set_height(terminal.win, M.terminal_height)
  end
end

-- ==========================================
-- LANGUAGE RUNNERS
-- ==========================================

-- %f = file path
-- %d = directory
-- %n = filename without extension
-- %o = output executable

M.runners = {
  python = "python3 -u %f",
  javascript = "node %f",
  typescript = "npx tsx %f",

  lua = "lua %f",

  sh = "bash %f",
  bash = "bash %f",
  zsh = "zsh %f",
  fish = "fish %f",

  c = "gcc %f -o %o && %o",
  cpp = "g++ -std=c++17 %f -o %o && %o",

  go = "go run %f",

  java = function(file, dir)
    local name = vim.fn.fnamemodify(file, ":t:r")
    local base = vim.fn.fnamemodify(file, ":t")

    return "cd " .. vim.fn.shellescape(dir)
      .. " && javac " .. vim.fn.shellescape(base)
      .. " && java " .. vim.fn.shellescape(name)
  end,

  php = "php %f",
  ruby = "ruby %f",
  perl = "perl %f",
  r = "Rscript %f",
  julia = "julia %f",
  swift = "swift %f",
  zig = "zig run %f",
  dart = "dart run %f",
  haskell = "runghc %f",
  elixir = "elixir %f",
  nim = "nim compile --run %f",

  html = "xdg-open %f",

  rust = function(file, dir)
    local root = vim.fs.root(dir, "Cargo.toml")

    if root then
      return "cd " .. vim.fn.shellescape(root)
        .. " && cargo run"
    end

    return "rustc %f -o %o && %o"
  end,
}

local function expand_command(template, file)
  local name = vim.fn.fnamemodify(file, ":t:r")
  local dir = vim.fn.fnamemodify(file, ":h")

  local values = {
    f = vim.fn.shellescape(file),
    d = vim.fn.shellescape(dir),
    n = vim.fn.shellescape(name),
    o = vim.fn.shellescape("/tmp/nvimrun_" .. name),
  }

  return (template:gsub("%%(%a)", function(key)
    return values[key] or "%" .. key
  end))
end

-- ==========================================
-- CODE RUNNER
-- ==========================================

function M.stop()
  -- Stop previous process
  if runner.job then
    pcall(vim.fn.jobstop, runner.job)
    runner.job = nil
  end

  -- Close previous runner window
  if valid_win(runner.win) then
    pcall(vim.api.nvim_win_close, runner.win, true)
  end

  -- Delete previous runner buffer
  if valid_buf(runner.buf) then
    pcall(vim.api.nvim_buf_delete, runner.buf, {
      force = true,
    })
  end

  runner.buf = nil
  runner.win = nil
end

function M.run()
  local previous_win = vim.api.nvim_get_current_win()

  local file = vim.api.nvim_buf_get_name(0)
  local ft = vim.bo.filetype

  if file == "" then
    return vim.notify("Save the file first!", vim.log.levels.WARN)
  end

  if vim.bo.modified then
    vim.cmd("silent write")
  end

  local command = M.runners[ft]

  if not command then
    return vim.notify(
      "No runner for filetype: " .. ft,
      vim.log.levels.WARN
    )
  end

  local dir = vim.fn.fnamemodify(file, ":h")

  if type(command) == "function" then
    command = command(file, dir)
  else
    command = expand_command(command, file)
  end

  -- Kill and remove previous runner
  M.stop()

  -- Create a fresh terminal
  runner.win = open_bottom(nil, M.runner_height)
  runner.buf = vim.api.nvim_get_current_buf()

  -- Start new program
  runner.job = vim.fn.termopen(
    { "bash", "-lc", command },
    {
      cwd = dir,

      on_exit = function()
        runner.job = nil
      end,
    }
  )

  -- Return to editor
  if valid_win(previous_win) then
    vim.api.nvim_set_current_win(previous_win)
  end
end


-- ==========================================
-- TERMINAL KEYMAPS
-- ==========================================

vim.keymap.set("n", "<leader>tt", M.terminal_toggle, {
  desc = "Toggle integrated terminal",
})

vim.keymap.set("n", "<leader>tq", M.terminal_close, {
  desc = "Close integrated terminal",
})

vim.keymap.set("n", "<leader>tf", M.terminal_focus, {
  desc = "Focus integrated terminal",
})

vim.keymap.set("n", "<leader>tr", function()
  M.terminal_resize(8)
end, {
  desc = "Resize terminal to 8 lines",
})

vim.keymap.set("n", "<leader>tR", function()
  M.terminal_resize(15)
end, {
  desc = "Resize terminal to 15 lines",
})

-- Leave terminal mode with Escape
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], {
  desc = "Terminal normal mode",
})

-- Navigate between windows from terminal mode
for _, key in ipairs({ "h", "j", "k", "l" }) do
  vim.keymap.set(
    "t",
    "<C-w>" .. key,
    [[<C-\><C-n><C-w>]] .. key,
    {
      desc = "Navigate between windows",
    }
  )
end


function M.runner_focus()
  if valid_win(runner.win) then
    vim.api.nvim_set_current_win(runner.win)
    enter_terminal()
  else
    vim.notify("No active code runner", vim.log.levels.WARN)
  end
end

-- ==========================================
-- RUNNER KEYMAPS
-- ==========================================

vim.keymap.set({ "n", "i" }, "<F5>", M.run, {
  desc = "Run current file",
})

vim.keymap.set("n", "<F6>", M.stop, {
  desc = "Stop code runner",
})

vim.keymap.set("n", "<leader>rr", M.run, {
  desc = "Run current file",
})

vim.keymap.set("n", "<leader>rs", M.stop, {
  desc = "Stop code runner",
})

vim.keymap.set("n", "<leader>rf", M.runner_focus, {
  desc = "Focus code runner",
})

-- ==========================================
-- COMMANDS
-- ==========================================

vim.api.nvim_create_user_command("Terminal", M.terminal_toggle, {})
vim.api.nvim_create_user_command("TerminalClose", M.terminal_close, {})

vim.api.nvim_create_user_command("RunCode", M.run, {})
vim.api.nvim_create_user_command("RunStop", M.stop, {})

return M

