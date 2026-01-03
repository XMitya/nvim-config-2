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
    opts = {
    filesystem = {
      filtered_items = {
        visible = true, -- show hidden files by default
      },
      group_empty_dirs = true, -- auto expand single subdir
    },
    },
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
  },
  {
    'nvim-telescope/telescope.nvim', tag = 'v0.2.1',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    }
  },
  {
    -- recent files
    'smartpde/telescope-recent-files',
    dependencies = {
        { 'nvim-telescope/telescope.nvim', tag = 'v0.2.1' },
    }
  },
  {
   "oclay1st/gradle.nvim",
   cmd = { "Gradle", "GradleExec", "GradleInit", "GradleFavorites" },
   dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim"
   },
   opts = { 
      gradle_executable = "./gradlew",
   }, -- options, see default configuration
   keys = {
      { '<leader>G', desc = '+Gradle' ,  mode = { 'n', 'v' } },
      { '<leader>Gg', '<cmd>Gradle<cr>', desc = 'Gradle Projects' },
      { '<leader>Gf', '<cmd>GradleFavorites<cr>', desc = 'Gradle Favorite Commands' }
    },
  },
  {
    'nvim-java/nvim-java',
    dependencies = {
        'neovim/nvim-lspconfig',
        -- Additional dependencies for debugging, testing, etc.
        'nvim-java/nvim-java-dap',
        'nvim-java/nvim-java-test',
    },
    config = function()
      require('java').setup()
      vim.lsp.enable('jdtls')

      local dap = require("dap")
      dap.configurations.java = {
        {
          type = "java",
          request = "attach",
          name = "Debug (Attach) - Remote",
          hostName = "127.0.0.1", -- Or the remote host's IP address
          port = 5005,
        },
      }
    end,
  }
}
