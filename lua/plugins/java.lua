return {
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
--  {
--    'nvim-java/nvim-java',
--    dependencies = {
--        'neovim/nvim-lspconfig',
--        -- Additional dependencies for debugging, testing, etc.
--        'nvim-java/nvim-java-dap',
--        'nvim-java/nvim-java-test',
--    },
--    config = function()
--      require('java').setup()
--      vim.lsp.enable('jdtls')
--
--      local dap = require("dap")
--      dap.configurations.java = {
--        {
--          type = "java",
--          request = "attach",
--          name = "Debug (Attach) - Remote",
--          hostName = "127.0.0.1", -- Or the remote host's IP address
--          port = 5005,
--        },
--      }
--    end,
--  },
}
