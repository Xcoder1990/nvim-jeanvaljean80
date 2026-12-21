vim.pack.add({
  {
    src = "https://github.com/lukas-reineke/indent-blankline.nvim",
  },
})

require("ibl").setup({
  -- Kein Scope: sonst unterstreicht ibl den Blockanfang (horizontaler Strich
  -- unter z.B. "int main()") und hebt die Linie des aktuellen Blocks hervor.
  -- Uebrig bleiben nur die dezenten Einrueckungslinien.
  scope = { enabled = false },
})
