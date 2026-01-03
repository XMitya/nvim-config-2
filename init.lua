require("config.lazy")

require('telescope').setup {
  defaults = {
    path_display = { "shorten" }, -- Or { "truncate" } for `...` display
    -- Or a custom function for more control:
    -- path_display = function (opts, path)
    --   local len = #path
    --   local max_len = 40
    -- but you can set it to a specific number of characters for each dir name
    --   return len > max_len and '...' .. path:sub(len - max_len - 3) or path
    -- end,
  },
}

vim.opt.scrolloff = 7
vim.opt.number = true
vim.opt.relativenumber = true
vim.o.tabstop = 4 -- A TAB character looks like 4 spaces
vim.o.expandtab = true -- Pressing the TAB key will insert spaces instead of a TAB character
vim.o.softtabstop = 4 -- Number of spaces inserted instead of a TAB character
vim.o.shiftwidth = 4 -- Number of spaces inserted when indenting

-- Key bindings

vim.keymap.set('n', '<leader>f', ':Telescope find_files<CR>', { silent = true, desc = 'Find file' })
vim.keymap.set('n', '<leader>1', ':Neotree toggle<CR>', { silent = true, desc = 'Open neotree' })
vim.keymap.set('n', '<M-F1>', ':Neotree reveal<CR>', { silent = true, desc = 'Reveal current file in neotree' })

-- Java LSP
vim.keymap.set('n', '<leader>b', ':lua vim.lsp.buf.implementation()<CR>', { silent = true, desc = 'Go to implementation' })
vim.keymap.set('n', '<leader>e', ":lua require('telescope').extensions.recent_files.pick()<CR>", { silent = true, desc = 'Open recent files' })

