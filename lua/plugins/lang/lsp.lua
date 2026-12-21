-----------------------------------------------------------------------
-- Sprachserver (natives vim.lsp, Neovim 0.11+)
--
--   C / C++   clangd          brew "llvm" (keg-only, Pfad unten)
--   C#/Razor  roslyn          dotnet tool roslyn-language-server
--   HTML      html            brew "vscode-langservers-extracted"
--   JS / TS   vtsls           brew "vtsls"
--   ESLint    eslint          brew "vscode-langservers-extracted"
--
-- Razor (.razor/.cshtml): roslyn macht C#/Komponenten und reicht den
-- HTML-Teil an den Client "html" weiter - ohne ihn kein HTML-Support.
--
-- Die Server-Definitionen (cmd, filetypes, root_markers) kommen aus
-- nvim-lspconfig - hier stehen nur die Abweichungen.
-- ESLint startet nur in Projekten mit ESLint-Config (root_markers).
--
-- Tasten (Neovim-Standard): K Doku, grn Umbenennen, gra Code-Action,
-- grr Referenzen, gri Implementierung, gO Symbole, <C-s> Signatur (Insert).
-----------------------------------------------------------------------

vim.pack.add({
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/seblyng/roslyn.nvim",
})

-- brew-llvm ist keg-only: clangd liegt nicht im PATH, sondern unter
-- $(brew --prefix)/opt/llvm. Ohne brew-llvm faellt es auf Xcodes clangd zurueck.
local brew_clangd = "/opt/homebrew/opt/llvm/bin/clangd"
if vim.fn.executable(brew_clangd) == 1 then
  vim.lsp.config("clangd", { cmd = { brew_clangd } })
end

-- dotnet-Tools landen in ~/.dotnet/tools. Steht das nicht im Shell-PATH,
-- wuerde roslyn.nvim den Server nicht finden - also hier sicherstellen.
local dotnet_tools = vim.fs.normalize("~/.dotnet/tools")
if vim.fn.isdirectory(dotnet_tools) == 1 and not vim.env.PATH:find(dotnet_tools, 1, true) then
  vim.env.PATH = dotnet_tools .. ":" .. vim.env.PATH
end

-- filewatching = "roslyn": Roslyn beobachtet Dateien selbst. Sonst laesst
-- es Neovim /usr/local/share/dotnet/packs beobachten (Pfad des MS-Installers),
-- den es mit brew-dotnet nicht gibt -> Warnung bei jeder .cs-Datei.
-- Server ab 5.12 noetig (Daemon-Modus).
require("roslyn").setup({ filewatching = "roslyn" })

-- Roslyn laeuft als Daemon, den sich alle Neovim-Instanzen teilen, und
-- erbt das Arbeitsverzeichnis der Instanz, die ihn startet. Wird dieser
-- Ordner geloescht, kann er kein MSBuild mehr starten und laedt KEIN
-- Projekt mehr (Razor: "unexpected name" bei jeder Komponente).
-- Daher immer aus ~ starten - Projektpfade sind sowieso absolut.
vim.lsp.config("roslyn", { cmd_cwd = vim.env.HOME })

vim.lsp.enable({ "clangd", "html", "vtsls", "eslint" })

-- K-Hover begrenzen: Roslyn liefert teils Signaturen ueber mehrere hundert
-- Zeichen, ohne Limit geht das Fenster ueber die volle Breite.
-- Buffer-lokal per LspAttach, damit K ohne LSP weiter keywordprg nutzt.
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp_hover", { clear = true }),
  desc = "K: Hover mit begrenzter Groesse",
  callback = function(args)
    vim.keymap.set("n", "K", function()
      vim.lsp.buf.hover({ max_width = 100, max_height = 25 })
    end, { buf = args.buf, desc = "LSP Hover" })
  end,
})
