-- vim/nvim共通の設定 (mapleaderを含むので、プラグインより先に読み込む)
for _, file in ipairs(vim.fn.glob('~/.vim/common/*.vim', false, true)) do
  vim.cmd.source(vim.fn.fnameescape(file))
end

-- ここから下はnvim専用
vim.g.maplocalleader = " "

require('plugin')
