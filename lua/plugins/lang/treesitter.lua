-----------------------------------------------------------------------
-- Treesitter: Syntax-Highlighting fuer alle Stream-Sprachen.
--
-- Neovim bringt nur Parser fuer c, lua, vim, vimdoc, query und markdown
-- mit. Den Rest baut nvim-treesitter beim ersten Start selbst - dafuer
-- braucht es brew "tree-sitter-cli" und einen C-Compiler (Xcode CLT).
-----------------------------------------------------------------------

-- Nach Plugin-Update muessen die Parser zur Plugin-Version passen.
-- Muss VOR vim.pack.add() stehen, damit auch die Erst-Installation greift.
vim.api.nvim_create_autocmd("PackChanged", {
  group = vim.api.nvim_create_augroup("treesitter_update", { clear = true }),
  desc = "nvim-treesitter: Parser nach Update aktualisieren",
  callback = function(ev)
    local data = ev.data
    if data.spec.name == "nvim-treesitter" and data.kind == "update" then
      vim.schedule(function()
        vim.cmd("TSUpdate")
      end)
    end
  end,
})

vim.pack.add({
  "https://github.com/nvim-treesitter/nvim-treesitter",
})

local parsers = {
  "c",
  "cpp",
  "c_sharp",
  "razor",
  "javascript",
  "typescript",
  "tsx",
  "json",
  "html",
  "css",
}

-- No-op fuer bereits installierte Parser, laeuft asynchron.
require("nvim-treesitter").install(parsers)

-- Highlighting einschalten, sobald ein Parser fuer den Filetype da ist.
-- pcall: direkt nach dem ersten Start kann der Parser noch fehlen.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
  desc = "Treesitter-Highlighting starten",
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})
