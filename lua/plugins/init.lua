return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons", -- optional, but recommended
      "folke/snacks.nvim", -- for image preview
    },
    lazy = false, -- neo-tree will lazily load itself
  },
  {
    'nvim-treesitter/nvim-treesitter',
    ensure_installed = "all",
    auto_install = true,
    lazy = false,
    build = ':TSUpdate',
    highlight = {
    enable = true, -- set to true to enable syntax highlighting
      -- Some languages like Ruby may still rely on vim's regex highlighting for certain features
      -- add them to the list of additional_vim_regex_highlighting if you face issues
      additional_vim_regex_highlighting = { "ruby" },
    },

    -- Other features you might want to enable (optional)
    indent = { enable = true, },
    incremental_selection = { enable = true, },
  }
}
