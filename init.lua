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
require('lualine').setup()

vim.g.have_nerd_font = true
-- Enable mouse mode, can be useful for resizing splits for example!
vim.o.mouse = 'a'

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.o.ignorecase = true
vim.o.smartcase = true

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

vim.opt.scrolloff = 7
vim.opt.number = true
vim.opt.relativenumber = true
vim.o.tabstop = 4 -- A TAB character looks like 4 spaces
vim.o.expandtab = true -- Pressing the TAB key will insert spaces instead of a TAB character
vim.o.softtabstop = 4 -- Number of spaces inserted instead of a TAB character
vim.o.shiftwidth = 4 -- Number of spaces inserted when indenting

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Key bindings
vim.keymap.set('n', '<leader>f', ':Telescope find_files<CR>', { silent = true, desc = 'Find file' })
vim.keymap.set('n', '<leader>1', ':Neotree toggle<CR>', { silent = true, desc = 'Open neotree' })
vim.keymap.set('n', '<M-F1>', ':Neotree reveal<CR>', { silent = true, desc = 'Reveal current file in neotree' })
vim.keymap.set('n', '<C-[>', 'gT', { silent = true, desc = 'Prev tab' })
vim.keymap.set('n', '<C-]>', 'gt', { silent = true, desc = 'Next tab' })

-- Java LSP
vim.keymap.set('n', '<leader>b', ':lua vim.lsp.buf.implementation()<CR>', { silent = true, desc = 'Go to implementation' })
vim.keymap.set('n', '<leader>e', ":lua require('telescope').extensions.recent_files.pick()<CR>", { silent = true, desc = 'Open recent files' })

