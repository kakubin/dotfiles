return {
  'junegunn/fzf',
  {
    'junegunn/fzf.vim',
    config = function()
      vim.keymap.set('n', 'ff', ':GFiles<CR>')
      vim.keymap.set('n', 'fs', ':GFiles?<CR>')
      vim.keymap.set('n', 'fb', ':Buffers<CR>')
      vim.keymap.set('n', 'fl', ':Lines<CR>')
      vim.keymap.set('n', 'fr', ':Rg<CR>')
      vim.g.fzf_layout = {
        window = {
           width = 0.9,
           height = 0.7,
        },
      }

      -- 隠しファイルも検索対象に含める(.git/ は除く)
      vim.api.nvim_create_user_command('Rg', function(opts)
        vim.fn['fzf#vim#grep'](
          'rg --hidden -g "!.git/*" --column --line-number --no-heading --color=always --smart-case -- '
            .. vim.fn.shellescape(opts.args),
          vim.fn['fzf#vim#with_preview'](),
          opts.bang and 1 or 0
        )
      end, { bang = true, nargs = '*' })
    end,
  }
}
