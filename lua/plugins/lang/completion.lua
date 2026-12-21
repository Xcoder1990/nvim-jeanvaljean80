-----------------------------------------------------------------------
-- LSP-Completion ohne Plugin (Neovim 0.11+: vim.lsp.completion)
--
-- Vorschlagsmenue kommt vom Sprachserver (clangd, roslyn, vtsls, ...)
-- und poppt automatisch an dessen Trigger-Zeichen auf (z.B. "." "->" "::"
-- bei clangd). Mitten im Wort per <C-Space> von Hand oeffnen.
--
-- Tasten (Vim-Standard, kollidieren nicht mit cursortab auf <Tab>/<S-Tab>):
--   <C-n> / <C-p>   naechster / vorheriger Eintrag
--   <C-y>           uebernehmen (inkl. Snippet-Platzhalter, Auto-Includes)
--   <C-e>           Menue schliessen
--   <C-Space>       Menue von Hand oeffnen
-----------------------------------------------------------------------

-- menuone:  Menue auch bei nur einem Treffer
-- noselect: nichts vorauswaehlen - Enter fuegt nie versehentlich etwas ein
-- popup:    Doku/Signatur des markierten Eintrags im Seitenfenster
-- fuzzy:    "vpb" findet auch "vector::push_back"
vim.o.completeopt = "menuone,noselect,popup,fuzzy"
vim.o.pumheight = 12 -- Menue nicht hoeher als 12 Zeilen

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp_completion", { clear = true }),
  desc = "Native LSP-Completion pro Buffer einschalten",
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client or not client:supports_method("textDocument/completion") then
      return
    end

    vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })

    vim.keymap.set("i", "<C-Space>", function()
      vim.lsp.completion.get()
    end, { buf = args.buf, desc = "LSP-Completion oeffnen" })
  end,
})

-- Doku-Fenster neben dem Menue in dessen Farbe: Neovim nimmt dafuer
-- sonst NormalFloat (fast schwarz) - Menue grau, Doku schwarz sah aus wie
-- zwei Teile. Das Fenster wird mehrfach verwendet und teils erst nach
-- completionItem/resolve geoeffnet, deshalb sofort UND nach dem Resolve.
local function style_info_window()
  -- preview_winid kommt nur mit, wenn "selected" abgefragt wird
  local winid = vim.fn.complete_info({ "selected" }).preview_winid
  if winid and winid > 0 and vim.api.nvim_win_is_valid(winid) then
    vim.wo[winid].winhighlight = "NormalFloat:Pmenu,FloatBorder:Pmenu"
  end
end

vim.api.nvim_create_autocmd("CompleteChanged", {
  group = vim.api.nvim_create_augroup("completion_info_style", { clear = true }),
  desc = "Completion-Doku-Fenster wie das Menue einfaerben",
  callback = function()
    style_info_window()
    vim.defer_fn(style_info_window, 150)   -- nach LSP-Resolve (Debounce ~100ms)
  end,
})
