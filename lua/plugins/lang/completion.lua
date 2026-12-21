-----------------------------------------------------------------------
-- LSP completion without a plugin (Neovim 0.11+: vim.lsp.completion)
--
-- The menu comes from the language server (clangd, roslyn, vtsls, ...)
-- and pops up automatically on its trigger characters (e.g. "." "->" "::"
-- with clangd). Open it manually mid-word with <C-Space>.
--
-- Keys (Vim defaults, no clash with cursortab on <Tab>/<S-Tab>):
--   <C-n> / <C-p>   next / previous item
--   <C-y>           accept (incl. snippet placeholders, auto-includes)
--   <C-e>           close the menu
--   <C-Space>       open the menu manually
-----------------------------------------------------------------------

-- menuone:  show the menu even for a single match
-- noselect: preselect nothing - Enter never inserts anything by accident
-- popup:    docs/signature of the selected item in a side window
-- fuzzy:    "vpb" also finds "vector::push_back"
vim.o.completeopt = "menuone,noselect,popup,fuzzy"
vim.o.pumheight = 12 -- menu at most 12 lines tall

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

-- Give the docs window next to the menu the menu's color: otherwise Neovim
-- uses NormalFloat (almost black) - grey menu plus black docs looked like
-- two separate pieces. The window is reused and sometimes only opened after
-- completionItem/resolve, so style it immediately AND after the resolve.
local function style_info_window()
  -- preview_winid is only returned when "selected" is requested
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
    vim.defer_fn(style_info_window, 150)   -- after the LSP resolve (debounce ~100ms)
  end,
})
