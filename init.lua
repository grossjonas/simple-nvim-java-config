vim.g.mapleader = ' '

vim.o.number = true
vim.o.relativenumber = true
vim.o.mouse = 'a'

vim.pack.add({
  {
    src = 'https://github.com/JavaHello/spring-boot.nvim',
    version = '218c0c26c14d99feca778e4d13f5ec3e8b1b60f0',
  },
  'https://github.com/MunifTanjim/nui.nvim',
  'https://github.com/mfussenegger/nvim-dap',
  'https://github.com/nvim-java/nvim-java',
})

require('java').setup()
vim.lsp.enable('jdtls')

vim.keymap.set('n', '<leader>jr', '<cmd>JavaRunnerRunMain<cr>', { desc = 'Run main class' })
vim.keymap.set('n', '<leader>jt', '<cmd>JavaTestRunCurrentClass<cr>', { desc = 'Run tests of current class' })
vim.keymap.set('n', '<leader>jT', '<cmd>JavaTestDebugCurrentClass<cr>', { desc = 'Debug tests of current class' })
vim.keymap.set('n', '<leader>jb', function()
  require('dap').toggle_breakpoint()
end, { desc = 'Toggle breakpoint' })
vim.keymap.set('n', '<leader>jdc', function()
  require('dap').continue()
end, { desc = 'Start/continue debugging' })
