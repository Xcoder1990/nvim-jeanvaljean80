-- Leader key setup. Kein desc: der Root-Eintrag wird sonst als Popup-Titel angezeigt
-- ("which_key_ignore" wirkt nur bei Kind-Eintraegen, nicht bei Gruppen-Wurzeln).
vim.keymap.set({ "n", "x" }, "<Space>", "<Nop>")

-- Redo
vim.keymap.set("n", "U", "<C-r>", {
   desc = "Redo",
})

-- Clear search highlights + Multicursor (Neovim 0.13, gesetzt mit Q).
vim.keymap.set("n", "<Esc>", function()
   vim.cmd.nohlsearch()
   vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
end, {
   silent = true,
   desc = "Clear search highlights and multicursors",
})

-- Navigate between split windows
vim.keymap.set("n", "<C-h>", function()
   vim.cmd.wincmd("h")
end, {
   silent = true,
   desc = "Move to left split",
})

vim.keymap.set("n", "<C-j>", function()
   vim.cmd.wincmd("j")
end, {
   silent = true,
   desc = "Move to below split",
})

vim.keymap.set("n", "<C-k>", function()
   vim.cmd.wincmd("k")
end, {
   silent = true,
   desc = "Move to above split",
})

vim.keymap.set("n", "<C-l>", function()
   vim.cmd.wincmd("l")
end, {
   silent = true,
   desc = "Move to right split",
})

-- Save and quit
vim.keymap.set("n", "<leader>w", function()
   vim.cmd.write()
end, {
   silent = true,
   desc = "Save current file",
})

-- Nur Normal-Modus: im Terminal-Modus wuerde jede Leertaste auf ein
-- moegliches "q" warten (timeoutlen) - Terminal erst mit <Esc> verlassen.
vim.keymap.set("n", "<leader>q", function()
   vim.cmd.quit()
end, {
   silent = true,
   desc = "Quit current window",
})

-- Paste without replacing the current register
vim.keymap.set("x", "<leader>p", '"_dP', {
   desc = "Paste without replacing register",
})

-- Yank to system clipboard
vim.keymap.set({ "n", "x" }, "<leader>y", '"+y', {
   desc = "Yank to system clipboard",
})

vim.keymap.set("n", "<leader>Y", '"+Y', {
   desc = "Yank line to system clipboard",
})

-- Splits
vim.keymap.set("n", "<leader>sv", function()
   vim.cmd.vsplit()
end, {
   silent = true,
   desc = "Split vertical",
})

vim.keymap.set("n", "<leader>sh", function()
   vim.cmd.split()
end, {
   silent = true,
   desc = "Split horizontal",
})

vim.keymap.set("n", "<leader>s=", function()
   vim.cmd.wincmd("=")
end, {
   silent = true,
   desc = "Equalize splits",
})

vim.keymap.set("n", "<leader>sr", function()
   vim.cmd.wincmd("r")
end, {
   silent = true,
   desc = "Rotate splits",
})

vim.keymap.set("n", "<leader>so", function()
   vim.cmd.wincmd("o")
end, {
   silent = true,
   desc = "Close other splits",
})

-- Move selected lines
vim.keymap.set("x", "<C-j>", ":move '>+1<CR>gv=gv", {
   silent = true,
   desc = "Move selection down",
})

vim.keymap.set("x", "<C-k>", ":move '<-2<CR>gv=gv", {
   silent = true,
   desc = "Move selection up",
})

-- Exit terminal mode
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", {
   desc = "Exit terminal mode",
})

-- Toggle inlay hints
vim.keymap.set("n", "<leader>ti", function()
   local enabled = vim.lsp.inlay_hint.is_enabled()

   vim.lsp.inlay_hint.enable(not enabled)
   vim.notify(enabled and "Inlay Hints Disabled" or "Inlay Hints Enabled")
end, {
   silent = true,
   desc = "Toggle inlay hints",
})

-- Code
vim.keymap.set({ "n", "x" }, "<leader>ca", function()
   require("fzf-lua").lsp_code_actions()
end, {
   silent = true,
   desc = "Code actions",
})

-- Add current buffer diagnostics to the location list
vim.keymap.set("n", "<leader>lx", function()
   vim.diagnostic.setloclist()
end, {
   silent = true,
   desc = "Diagnostics location list",
})

-- Toggle diagnostics on/off
vim.keymap.set("n", "<leader>lt", function()
   require("plugins.lang.diagnostic").toggle()
end, {
   silent = true,
   desc = "Toggle diagnostics",
})
