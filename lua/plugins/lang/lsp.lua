-----------------------------------------------------------------------
-- Language servers (native vim.lsp, Neovim 0.11+)
--
--   C / C++   clangd          brew "llvm" (keg-only, path below)
--   C#/Razor  roslyn          dotnet tool roslyn-language-server
--   HTML      html            brew "vscode-langservers-extracted"
--   JS / TS   vtsls           brew "vtsls"
--   ESLint    eslint          brew "vscode-langservers-extracted"
--
-- Razor (.razor/.cshtml): roslyn handles C#/components and forwards the
-- HTML part to the "html" client - without it there is no HTML support.
--
-- The server definitions (cmd, filetypes, root_markers) come from
-- nvim-lspconfig - only the deviations are set here.
-- ESLint only starts in projects with an ESLint config (root_markers).
--
-- Keys (Neovim defaults): K docs, grn rename, gra code action,
-- grr references, gri implementation, gO symbols, <C-s> signature (insert).
-----------------------------------------------------------------------

vim.pack.add({
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/seblyng/roslyn.nvim",
})

-- brew llvm is keg-only: clangd is not on PATH but under
-- $(brew --prefix)/opt/llvm. Without brew llvm it falls back to Xcode's clangd.
local brew_clangd = "/opt/homebrew/opt/llvm/bin/clangd"
if vim.fn.executable(brew_clangd) == 1 then
  vim.lsp.config("clangd", { cmd = { brew_clangd } })
end

-- dotnet tools are installed to ~/.dotnet/tools. If that is not on the
-- shell PATH, roslyn.nvim would not find the server - so ensure it here.
local dotnet_tools = vim.fs.normalize("~/.dotnet/tools")
if vim.fn.isdirectory(dotnet_tools) == 1 and not vim.env.PATH:find(dotnet_tools, 1, true) then
  vim.env.PATH = dotnet_tools .. ":" .. vim.env.PATH
end

-- filewatching = "roslyn": Roslyn watches files itself. Otherwise it asks
-- Neovim to watch /usr/local/share/dotnet/packs (the MS installer's path),
-- which does not exist with brew dotnet -> a warning on every .cs file.
-- Requires server 5.12+ (daemon mode).
require("roslyn").setup({ filewatching = "roslyn" })

-- Roslyn runs as a daemon shared by all Neovim instances and inherits the
-- working directory of the instance that starts it. If that directory is
-- deleted, it can no longer start MSBuild and loads NO projects anymore
-- (Razor: "unexpected name" on every component).
-- So always start it from ~ - project paths are absolute anyway.
vim.lsp.config("roslyn", { cmd_cwd = vim.env.HOME })

vim.lsp.enable({ "clangd", "html", "vtsls", "eslint" })

-- Limit the K hover: Roslyn sometimes returns signatures several hundred
-- characters long; without a limit the window spans the full width.
-- Buffer-local via LspAttach, so K still uses keywordprg without an LSP.
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp_hover", { clear = true }),
  desc = "K: Hover mit begrenzter Groesse",
  callback = function(args)
    vim.keymap.set("n", "K", function()
      vim.lsp.buf.hover({ max_width = 100, max_height = 25 })
    end, { buf = args.buf, desc = "LSP Hover" })
  end,
})
