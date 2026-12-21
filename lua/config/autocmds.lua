-- highlight yank
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("highlight_yank", { clear = true }),
  pattern = "*",
  desc = "highlight selection on yank",
  callback = function()
    vim.hl.hl_op({ timeout = 200, visual = true })
  end,
})

-- restore cursor to file position in previous editing session
vim.api.nvim_create_autocmd("BufReadPost", {
  group = vim.api.nvim_create_augroup("restore_cursor", { clear = true }),
  pattern = "*",
  desc = "Cursor auf letzte Position zuruecksetzen",
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local line_count = vim.api.nvim_buf_line_count(args.buf)
    if mark[1] > 0 and mark[1] <= line_count then
      vim.api.nvim_win_set_cursor(0, mark)
      -- defer centering slightly so it's applied after render
      vim.schedule(function()
        vim.cmd("normal! zz")
      end)
    end
  end,
})

-- open help in vertical split
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("help_vsplit", { clear = true }),
  pattern = "help",
  desc = "Help-Fenster rechts als VSplit oeffnen",
  command = "wincmd L",
})

-- auto resize splits when the terminal's window is resized
vim.api.nvim_create_autocmd("VimResized", {
  group = vim.api.nvim_create_augroup("resize_splits", { clear = true }),
  desc = "Splits nach Terminal-Resize angleichen",
  command = "wincmd =",
})

-- no auto continue comments on new line
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("no_auto_comment", { clear = true }),
  desc = "automatische Kommentar-Fortsetzung abstellen",
  callback = function()
    vim.opt_local.formatoptions:remove({ "c", "r", "o" })
  end,
})

-- show cursorline only in active window
local cursorline_group = vim.api.nvim_create_augroup("active_cursorline", { clear = true })

vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter" }, {
  group = cursorline_group,
  desc = "Cursorline im aktiven Fenster anzeigen",
  callback = function()
    vim.opt_local.cursorline = true
  end,
})

vim.api.nvim_create_autocmd("WinLeave", {
  group = cursorline_group,
  desc = "Cursorline im verlassenen Fenster ausschalten",
  callback = function()
    vim.opt_local.cursorline = false
  end,
})

-- C#: 4 spaces (dotnet convention). An .editorconfig takes precedence.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("cs_indent", { clear = true }),
  pattern = "cs",
  desc = "C#: 4 Spaces, falls keine .editorconfig etwas anderes sagt",
  callback = function(args)
    local ec = vim.b[args.buf].editorconfig
    if ec and (ec.indent_size or ec.tab_width) then
      return
    end
    vim.bo[args.buf].tabstop = 4
    vim.bo[args.buf].softtabstop = 4
    vim.bo[args.buf].shiftwidth = 4
  end,
})
