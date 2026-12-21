vim.pack.add({
	{
		src = "https://github.com/rebelot/kanagawa.nvim",
		name = "kanagawa",
	},
})

require("kanagawa").setup({
	theme = "wave",         -- wave (default), dragon or lotus
	functionStyle = { italic = true },

	-- Completion-Popup (vim.lsp.completion) 
	overrides = function(colors)
		local ui = colors.theme.ui
		return {
			Pmenu = { fg = ui.shade0, bg = ui.bg_p1 },
			PmenuSel = { fg = ui.fg, bg = colors.palette.sumiInk6, bold = true },
			PmenuKind = { fg = ui.fg_dim, bg = ui.bg_p1 },
			PmenuKindSel = { fg = ui.fg_dim, bg = colors.palette.sumiInk6 },
			PmenuExtra = { fg = ui.special, bg = ui.bg_p1 },
			PmenuExtraSel = { fg = ui.special, bg = colors.palette.sumiInk6 },
			PmenuSbar = { bg = ui.bg_m1 },
			PmenuThumb = { bg = ui.bg_p2 },
			PmenuMatch = { fg = colors.theme.syn.fun, bg = ui.bg_p1, bold = true },
			PmenuMatchSel = { fg = colors.theme.syn.fun, bg = colors.palette.sumiInk6, bold = true },

			-- Floats (K hover, signature, <C-w>d, which-key) in the same grey as
			-- the menu instead of Kanagawa's almost black NormalFloat. The border
			-- comes globally from winborder (options.lua).
			NormalFloat = { fg = ui.fg, bg = ui.bg_p1 },
			FloatBorder = { fg = colors.palette.sumiInk6, bg = ui.bg_p1 },
			FloatTitle = { fg = ui.special, bg = ui.bg_p1, bold = true },
		}
	end,
})

vim.cmd.colorscheme("kanagawa-wave")
