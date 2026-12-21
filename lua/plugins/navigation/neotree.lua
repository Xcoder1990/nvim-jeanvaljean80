vim.pack.add({
  {
    src = 'https://github.com/nvim-neo-tree/neo-tree.nvim',
    version = vim.version.range('3')
  },
  -- dependencies
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/MunifTanjim/nui.nvim",
  "https://github.com/nvim-tree/nvim-web-devicons",
})

require("neo-tree").setup({
  enable_diagnostics = false,
  default_component_configs = {
    -- Git status as letters like `git status --short` instead of icons
    git_status = {
      symbols = {
        added     = "A",
        modified  = "M",
        deleted   = "D",
        renamed   = "R",
        untracked = "?",
        ignored   = "",
        unstaged  = "",
        staged    = "",
        conflict  = "U",
      },
    },
  },
  filesystem = {
    filtered_items = {
      always_show = {
        ".clang-format",
        ".clang-tidy",
        ".clangd",
        ".editorconfig",
      },
    },
  },
})

-- Toggle Neo-tree and reveal the current file
vim.keymap.set("n", "<leader>E", function()
  vim.cmd("Neotree filesystem reveal toggle left")
end, {
  silent = true,
  desc = "File Tree",
})
