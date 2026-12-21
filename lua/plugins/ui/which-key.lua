vim.pack.add({
   {
      src = "https://github.com/folke/which-key.nvim"
   },
   "https://github.com/nvim-tree/nvim-web-devicons",
})

local wk = require("which-key")

local icon = {
   code = " ",
   diagnostic = "󱖫 ",
   file = "󰈔 ",
   find = " ",
   quit = "󰈆 ",
   save = " ",
   split = " ",
   terminal = " ",
   toggle = " ",
}

wk.setup({
   preset = "classic",

   -- Popup after 150ms
   delay = function(ctx)
      return ctx.plugin and 0 or 150
   end,

   notify = true,

   win = {
      border = "rounded",
      no_overlap = true,
      padding = { 1, 2 },
      title = true,
      title_pos = "center",
   },

   layout = {
      width = { min = 25 },
      spacing = 3,
   },

   icons = {
      rules = {
         { pattern = "run",      icon = icon.terminal, color = "red" },
         { pattern = "grep",     icon = icon.find,     color = "green" },
         { pattern = "split",    icon = icon.split,    color = "blue" },
         { pattern = "tree",     icon = icon.file,     color = "cyan" },
      },
   },

   spec = {
      -- Titel des Popups fuer die <leader>
      { "<leader>",  group = "General" },
      { "<leader>c", group = "Code",        icon = { icon = icon.code, color = "orange" } },
      { "<leader>f", group = "Find",        icon = { icon = icon.find, color = "green" } },
      { "<leader>s", group = "Split",       icon = { icon = icon.split, color = "blue" } },
      { "<leader>t", group = "Toggle",      icon = { icon = icon.toggle, color = "yellow" } },
      { "<leader>l", group = "Lists",       icon = { icon = icon.diagnostic, color = "green" } },
      { "[",         group = "Previous" },
      { "]",         group = "Next" },
   },
})
