return {
  'honza/vim-snippets',
  {
    'kakubin/denoppets',
    dependencies = {
      'vim-denops/denops.vim',
      'honza/vim-snippets',
    },
    config = function()
      vim.fn['denoppets#enable']()

      vim.keymap.set('i', '<C-e>', '<Cmd>call denoppets#expand_snippet()<CR>')
      vim.keymap.set({ 'i', 's' }, '<C-b>', '<Cmd>call denoppets#jump_forwards()<CR>')
      vim.keymap.set({ 'i', 's' }, '<C-z>', '<Cmd>call denoppets#jump_backwards()<CR>')
    end,
  },
}
