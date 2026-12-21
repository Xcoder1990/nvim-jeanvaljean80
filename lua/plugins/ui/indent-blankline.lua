vim.pack.add({
  {
    src = "https://github.com/lukas-reineke/indent-blankline.nvim",
  },
})

require("ibl").setup({
  -- No scope: otherwise ibl underlines the start of the block (a horizontal
  -- line under e.g. "int main()") and highlights the current block's guide.
  -- Only the subtle indent guides remain.
  scope = { enabled = false },
})
