vim.g.mapleader = " " -- space leader key

-- Nicht genutzte Provider deaktivieren (weniger checkhealth-Warnungen)
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0

vim.o.termguicolors = true -- enable 24-bit colors
vim.o.updatetime = 200 -- 200ms für CursorHold u.ä.
vim.o.swapfile = false -- disable swapfile
vim.o.backup = false -- disable backup on q
vim.o.autoread = true -- auto update file if changed outside of nvim
vim.o.undofile = true -- persistant undo history

-- Stream: absolute Nummer in der Cursorzeile, relative darueber/darunter.
-- Zuschauer koennen "Zeile 42" sagen, Sprünge wie 5j bleiben ablesbar.
vim.o.number = true
vim.o.relativenumber = true

vim.o.cursorline = false -- enable cursor line
vim.o.signcolumn = "yes" -- always show sign column
vim.o.ignorecase = true -- case-insensitive search
vim.o.smartcase = true -- until search pattern contains upper case characters
vim.o.incsearch = true -- enable highlighting search in progress

-- Standard 2 Spaces; C# bekommt 4 (siehe autocmds.lua).
-- Eine .editorconfig im Projekt hat immer Vorrang.
vim.o.tabstop = 2 -- how many spaces tab inserts
vim.o.softtabstop = 2 -- how many spaces tab inserts
vim.o.shiftwidth = 2 -- controls number of spaces when using >> or << commands
vim.o.expandtab = true -- Spaces statt Tabs
vim.o.scrolloff = 8 -- always keep 8 lines above/below cursor unless at start/end of file

vim.o.splitbelow = true -- better splitting
vim.o.splitright = true -- better splitting

vim.o.wrap = false -- disable wrapping
vim.o.smartindent = true -- einfache Auto-Einrückung für Filetypes ohne indent-Engine
vim.o.breakindent = true -- umgebrochene Zeilen visuell eingerückt darstellen
vim.o.laststatus = 3 -- global statusline

vim.o.cmdheight = 1

-- Runder Rahmen fuer alle Floats (Hover, Signatur, Diagnose, ...)
vim.o.winborder = "rounded"

-- More time to finish a Which-Key sequence after the popup opens
vim.o.timeoutlen = 1500
