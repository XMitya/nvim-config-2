return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    --config = function()
    --  vim.cmd.colorscheme("catppuccin")
    --end,
  },
  {
    "nickkadutskyi/jb.nvim",
    lazy = false,
    priority = 1000,
    opts = {},
    config = function()
        -- require("jb").setup({transparent = true})
        vim.cmd("colorscheme jb")
    end,
}
}
