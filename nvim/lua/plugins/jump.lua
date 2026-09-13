return {
  {
    'https://github.com/yorickpeterse/nvim-jump',
    lazy = false,
    config = function()
      vim.keymap.set({ 'n', 'x', 'o' }, '<leader>j', function() require('jump').start() end, {})
    end,
  },
}
