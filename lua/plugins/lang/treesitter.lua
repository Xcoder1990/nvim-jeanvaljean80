-----------------------------------------------------------------------
-- Treesitter: syntax highlighting for all stream languages.
--
-- Neovim only ships parsers for c, lua, vim, vimdoc, query and markdown.
-- nvim-treesitter builds the rest on first start - this needs
-- brew "tree-sitter-cli" and a C compiler (Xcode CLT).
-----------------------------------------------------------------------

-- After a plugin update the parsers must match the plugin version.
-- Must come BEFORE vim.pack.add() so the first install triggers it too.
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

-- No-op for parsers that are already installed; runs asynchronously.
require("nvim-treesitter").install(parsers)

-- Start highlighting as soon as a parser for the filetype exists.
-- pcall: right after the first start the parser may still be missing.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
  desc = "Treesitter-Highlighting starten",
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})
