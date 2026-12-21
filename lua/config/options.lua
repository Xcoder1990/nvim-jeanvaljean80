vim.g.mapleader = " " -- space leader key

-- Disable unused providers (fewer checkhealth warnings)
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0

vim.o.termguicolors = true -- enable 24-bit colors
vim.o.updatetime = 200 -- 200ms for CursorHold and similar events
vim.o.swapfile = false -- disable swapfile
vim.o.backup = false -- disable backup on q
vim.o.autoread = true -- auto update file if changed outside of nvim
vim.o.undofile = true -- persistant undo history

-- Stream: absolute number on the cursor line, relative above/below.
-- Viewers can say "line 42", and jumps like 5j stay easy to read.
vim.o.number = true
vim.o.relativenumber = true

vim.o.cursorline = false -- off globally; autocmds.lua enables it in the active window
vim.o.signcolumn = "yes" -- always show sign column
vim.o.ignorecase = true -- case-insensitive search
vim.o.smartcase = true -- until search pattern contains upper case characters
vim.o.incsearch = true -- enable highlighting search in progress

-- Default 2 spaces; C# gets 4 (see autocmds.lua).
-- A project .editorconfig always takes precedence.
vim.o.tabstop = 2 -- how many spaces tab inserts
vim.o.softtabstop = 2 -- how many spaces tab inserts
vim.o.shiftwidth = 2 -- controls number of spaces when using >> or << commands
vim.o.expandtab = true -- spaces instead of tabs
vim.o.scrolloff = 8 -- always keep 8 lines above/below cursor unless at start/end of file

vim.o.splitbelow = true -- better splitting
vim.o.splitright = true -- better splitting

vim.o.wrap = false -- disable wrapping
vim.o.smartindent = true -- simple auto-indent for filetypes without an indent engine
vim.o.breakindent = true -- visually indent wrapped lines
vim.o.laststatus = 3 -- global statusline

vim.o.cmdheight = 1

-- Rounded border for all floats (hover, signature, diagnostics, ...)
vim.o.winborder = "rounded"

-- More time to finish a Which-Key sequence after the popup opens
vim.o.timeoutlen = 1500
