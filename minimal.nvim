-- 先行啟用 Neovim 的字節碼快取以加速啟動
vim.loader.enable()

-- Shortcuts
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Sane defaults
vim.g.have_nerd_font = true
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)
vim.o.number = true
vim.o.relativenumber = true
vim.o.mouse = 'a'
vim.o.undofile = true
vim.o.breakindent = true

-- ============================================================================
-- 1. 使用 Neovim 0.12+ 原生的 vim.pack 下載並載入插件
-- ============================================================================
local function gh(repo) return 'https://github.com/' .. repo end
vim.pack.add({
    -- fzf-lua 及其依賴物件（用於圖示顯示）
    { src = gh 'ibhagwan/fzf-lua' },
    
    -- Git 整合插件
    { src = gh 'tpope/vim-fugitive' },
})

-- ============================================================================
-- 2. 插件設定與快速鍵綁定 (Keymaps)
-- ============================================================================

-- 【fzf-lua 設定與對應】
fzf = require 'fzf-lua'
fzf.setup({})
-- 1. space + s + f -> 觸發檔案搜尋
vim.keymap.set("n", "<leader>sf", fzf.files, { noremap = true, silent = true, desc = "[S]earch [F]iles" })
-- 2. space + s + g -> 觸發 live-grep
vim.keymap.set("n", "<leader>sg", fzf.live_grep, { noremap = true, silent = true, desc = "[S]earch by [G]rep" })

-- 【vim-fugitive 快速鍵綁定】
vim.keymap.set("n", "<leader>gs", function() vim.cmd("Git") end, { noremap = true, desc = "[G]it [S]tatus." })
vim.keymap.set("n", "<leader>gp", function() vim.cmd("Git push -u origin") end, { noremap = true, desc = "[G]it [P]ush." })

-- 衝突解決快捷鍵 (Merge Conflicts)
vim.keymap.set("n", "gu", function() vim.cmd("diffget //2") end, { desc = "Merge conflict [G]et left.(u)" })
vim.keymap.set("n", "gh", function() vim.cmd("diffget //3") end, { desc = "Merge conflict [G]et right.(h)" })
