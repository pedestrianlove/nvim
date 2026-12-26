-- Boost
vim.loader.enable()

-- Shortcuts
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Sane defaults
vim.g.have_nerd_font = false
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)
vim.o.number = true
vim.o.relativenumber = true
vim.o.mouse = 'a'
vim.o.undofile = true
vim.o.breakindent = true
vim.o.scrolloff = 10
vim.o.confirm = true
vim.o.signcolumn = 'yes'
vim.o.updatetime = 250 
vim.o.timeoutlen = 300
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.o.inccommand = 'split'
vim.o.cursorline = true
vim.api.nvim_create_autocmd('TextYankPost', {
	desc = 'Highlight when yanking (copying) text',
	group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
	callback = function() vim.hl.on_yank() end,
})

-- Use builtin pack
local function gh(repo) return 'https://github.com/' .. repo end
vim.pack.add({
    -- fzf-lua 及其依賴物件（用於圖示顯示）
    { src = gh 'ibhagwan/fzf-lua' },
    { src = gh 'stevearc/oil.nvim' },
    
    -- Git 整合插件
    { src = gh 'tpope/vim-fugitive' },
    { src = gh 'neovim/nvim-lspconfig' },
})

-- Oil.nvim
require("oil").setup()
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- Fuzzy Search
fzf = require 'fzf-lua'
fzf.setup({})
fzf.register_ui_select()
vim.keymap.set("n", "<leader>sf", fzf.files, { noremap = true, silent = true, desc = "[S]earch [F]iles" })
vim.keymap.set("n", "<leader>sg", fzf.live_grep, { noremap = true, silent = true, desc = "[S]earch by [G]rep" })

-- Git
vim.keymap.set("n", "<leader>gs", function() vim.cmd("Git") end, { noremap = true, desc = "[G]it [S]tatus." })
vim.keymap.set("n", "<leader>gp", function() vim.cmd("Git push -u origin") end, { noremap = true, desc = "[G]it [P]ush." })
vim.keymap.set("n", "gu", function() vim.cmd("diffget //2") end, { desc = "Merge conflict [G]et left.(u)" })
vim.keymap.set("n", "gh", function() vim.cmd("diffget //3") end, { desc = "Merge conflict [G]et right.(h)" })

-- Enable LSP
vim.diagnostic.config {
	update_in_insert = false,
	severity_sort = true,
	float = { border = 'rounded', source = 'if_many' },
	underline = { severity = { min = vim.diagnostic.severity.WARN } },

	-- Can switch between these as you prefer
	virtual_text = true, -- Text shows up at the end of the line
	virtual_lines = false, -- Text shows up underneath the line, with virtual lines

	-- Auto open the float, so you can easily read the errors when jumping with `[d` and `]d`
	jump = {
		on_jump = function(_, bufnr)
			vim.diagnostic.open_float {
				bufnr = bufnr,
				scope = 'cursor',
				focus = false,
			}
		end,
	},
}
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = 'LSP: [G]oto [D]efinition' })
vim.keymap.set('n', 'gr', fzf.lsp_references, { desc = 'LSP: [G]oto [R]eferences (fzf-lua)' })
vim.keymap.set('n', 'K', vim.lsp.buf.hover, { desc = 'LSP: Hover Documentation' })
vim.keymap.set({ 'n', 'x' }, '<leader>ca', vim.lsp.buf.code_action, { desc = 'LSP: [C]ode [A]ction' })
vim.lsp.config("pyrefly", {
  cmd_env = {
    PYREFLY_THREADS = "1",
  },
})
vim.lsp.enable('basedpyright')
