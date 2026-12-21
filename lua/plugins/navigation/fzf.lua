vim.pack.add({
  { src = "https://github.com/ibhagwan/fzf-lua" },
})

require("fzf-lua").setup({
  fzf_colors = false,
  grep = {
    rg_opts = table.concat({
      "--column --line-number --no-heading --color=always --smart-case --max-columns=4096",
      "--colors 'path:none'",
      "--colors 'line:none'",
      "--colors 'column:none'",
      "--colors 'match:fg:225,255,229'",
      "-e",
    }, " "),
  },
  ui_select = {},
  keymap = {
    builtin = {
      ["<C-d>"] = "preview-page-down", -- Better scrolling within the displays
      ["<C-u>"] = "preview-page-up",
    },
  },
  winopts = {
    height = 0.95, -- window height
    width = 0.90, -- window width
    preview = {
      layout = "vertical",
      vertical = "down:30%",
    },
  },
  files = {
    formatter = "path.filename_first",
  },
})

-- Fast shortcuts on the leader root
vim.keymap.set("n", "<leader><leader>", "<cmd>FzfLua files<cr>", { desc = "Find files" })
vim.keymap.set("n", "<leader>/", "<cmd>FzfLua live_grep<cr>", { desc = "Live grep" })
vim.keymap.set("n", "<leader>,", "<cmd>FzfLua buffers<cr>", { desc = "Buffers" })

-- Find group
vim.keymap.set("n", "<leader>ff", "<cmd>FzfLua files<cr>", { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", "<cmd>FzfLua live_grep<cr>", { desc = "Live grep" })
vim.keymap.set("n", "<leader>fb", "<cmd>FzfLua buffers<cr>", { desc = "Buffers" })
vim.keymap.set("n", "<leader>fr", "<cmd>FzfLua resume<cr>", { desc = "Resume last picker" })
