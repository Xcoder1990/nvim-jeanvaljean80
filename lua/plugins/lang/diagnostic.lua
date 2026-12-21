local M = {}

-----------------------------------------------------------------------
-- Diagnosen nativ (vim.diagnostic, Neovim 0.11+) - kein Plugin.
--
-- Leiste links: E/W/I/H zeigt, WO etwas ist. Die Meldung steht nur fuer
-- die Cursorzeile rechts am Zeilenende (virtual_text) - es werden keine
-- Zeilen eingeschoben, der Code springt nicht. Lange Meldungen: <C-w>d.
-- Waehrend des Tippens im Insert-Modus wird nichts aktualisiert.
--
-- Tasten (Neovim-Standard): ]d / [d naechste/vorige Diagnose,
-- <C-w>d Meldung als Fenster, <leader>lx Liste, <leader>lt Ruhe-Modus.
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

--- Öffentliche API: "Ruhe-Modus" - schaltet ALLE Diagnose-Anzeigen an/aus
--- (Meldungen, Zeichen in der Leiste, Unterstreichungen), global fuer
--- alle Buffer. Erstmal nur tippen, spaeter Warnungen wieder einblenden.
--- clangd/nvim-lint laufen weiter - beim Einschalten ist sofort alles aktuell.
--- keymaps.lua ruft genau das hier über require("plugins.lang.diagnostic").toggle() auf.
function M.toggle()
  local enable = not vim.diagnostic.is_enabled()
  vim.diagnostic.enable(enable)
  vim.notify(enable and "Diagnosen an" or "Diagnosen aus (Ruhe-Modus)", vim.log.levels.INFO)
end

return M
