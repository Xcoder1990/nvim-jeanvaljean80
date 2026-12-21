local M = {}

-----------------------------------------------------------------------
-- Native diagnostics (vim.diagnostic, Neovim 0.11+) - no plugin.
--
-- Sign column: E/W/I/H shows WHERE something is. The message is shown only
-- for the cursor line, at the end of the line (virtual_text) - no lines are
-- inserted, so the code never jumps. Long messages: <C-w>d.
-- Nothing is updated while typing in insert mode.
--
-- Keys (Neovim defaults): ]d / [d next/previous diagnostic,
-- <C-w>d message in a window, <leader>lx list, <leader>lt quiet mode.
-----------------------------------------------------------------------

vim.diagnostic.config({
  virtual_text = { current_line = true, spacing = 4, prefix = "●" },
  virtual_lines = false,
  signs = true,
  underline = true,
  severity_sort = true,
  update_in_insert = false,
  float = { border = "rounded", source = true },
})

--- Public API: "quiet mode" - toggles ALL diagnostic display
--- (messages, signs, underlines) globally for all buffers. Type first,
--- bring the warnings back later. The language servers keep running, so
--- everything is up to date as soon as it is turned back on.
--- keymaps.lua calls this via require("plugins.lang.diagnostic").toggle().
function M.toggle()
  local enable = not vim.diagnostic.is_enabled()
  vim.diagnostic.enable(enable)
  vim.notify(enable and "Diagnosen an" or "Diagnosen aus (Ruhe-Modus)", vim.log.levels.INFO)
end

return M
