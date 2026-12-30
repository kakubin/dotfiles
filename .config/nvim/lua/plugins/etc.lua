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
    'stevearc/oil.nvim',
    -- dependencies = { "nvim-mini/mini.icons", opts = {} },
    -- dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false,
    config = function()
      require("oil").setup()
      vim.keymap.set("n", "<Leader>o", "<CMD>Oil<CR>", { silent = true, desc = "Open parent directory" })
    end
  },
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

      vim.cmd [[
        let g:ft = ''
        function! NERDCommenter_before()
          if &ft == 'vue'
            let g:ft = 'vue'
            let stack = synstack(line('.'), col('.'))
            echo 'vue'
            if len(stack) > 0
              let syn = synIDattr((stack)[0], 'name')
              if len(syn) > 0
                exe 'setf ' . substitute(tolower(syn), '^vue_', '', '')
              endif
            endif
          endif
        endfunction
        function! NERDCommenter_after()
          if g:ft == 'vue'
            setf vue
            let g:ft = ''
          endif
        endfunction
      ]]
    end
  },
  'github/copilot.vim',
}
