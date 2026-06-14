return {
  {
    'cocopon/iceberg.vim',
    config = function()
      vim.cmd("colorscheme iceberg")
    end
  },
  {
    'vim-scripts/vim-auto-save',
    init = function()
      vim.g.auto_save = 1
      vim.g.auto_save_in_insert_mode = 0
      vim.g.auto_save_silent = 1
    end
  },
  'easymotion/vim-easymotion',
  'tpope/vim-surround',
  {
    'osyo-manga/vim-brightest',
    init = function()
      vim.g['brightest#highlight'] = {
        group = "BrightestUnderline"
      }
    end
  },
  'simeji/winresizer',
  {
    'preservim/nerdtree',
    config = function()
      vim.keymap.set('n', '<Leader>t', ':NERDTreeToggle<CR>', { silent = true })
      vim.g.NERDTreeShowHidden = 1
      vim.g.NERDTreeIgnore = {
        '.DS_Store',
        '.git$',
        '__pycache__',
        '.pytest_cache',
        '.venv',
        'venv'
      }
    end
  },
  {
    'preservim/nerdcommenter',
    config = function()
      vim.g.NERDSpaceDelims = 1
      vim.g.NERDDefaultAlign = 'left'
      vim.keymap.set('n', '<C-_>', '<Plug>NERDCommenterToggle', { remap = true })
      vim.keymap.set('v', '<C-_>', '<Plug>NERDCommenterToggle<CR>gv', { remap = true })
    end
  },
  'github/copilot.vim',
}
