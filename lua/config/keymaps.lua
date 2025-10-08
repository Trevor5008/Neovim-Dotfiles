local opts = { noremap = true, silent = true }

vim.o.splitright = true
vim.o.splitbelow = true

-- netrw (file tree)
vim.keymap.set("n", "<leader>cd", vim.cmd.Ex, opts)
vim.keymap.set("n", "<leader>q", ":q<CR>", opts, { desc = "Quit" })

-- Keymaps for splits
vim.keymap.set("n", "<leader>sv", ":vsplit<CR>", opts, { desc = "Split Vertically" })
vim.keymap.set("n", "<leader>sh", ":split<CR>", opts, { desc = "Split Horizontally" })

-- Navigate between windows
vim.keymap.set("n", "<C-h>", "<C-w>h", opts, { desc = "Move left" })
vim.keymap.set("n", "<C-l>", "<C-w>l", opts, { desc = "Move right" })
vim.keymap.set("n", "<C-j>", "<C-w>j", opts, { desc = "Move down" })
vim.keymap.set("n", "<C-k>", "<C-w>k", opts, { desc = "Move up" })

-- Resize
vim.keymap.set("n", "<A-=>", "<C-w>=", opts, { desc = "Make all windows proportionate" })
vim.keymap.set("n", "<A-_>", "<C-w>_", opts, { desc = "Maximize current window height" })

-- Current window full screen
vim.keymap.set("n", "<A-f>", "<C-w>|", opts, { desc = "Maximize current window" })
vim.keymap.set("n", "<A-Left>", ":vertical resize -2<CR>", opts, { desc = "Resize Left by 2" })
vim.keymap.set("n", "<A-h>", ":vertical resize -1<CR>", opts, { desc = "Resize Left" })
vim.keymap.set("n", "<A-Right>", ":vertical resize +2<CR>", opts, { desc = "Resize Right by 2" })
vim.keymap.set("n", "<A-l>", ":vertical resize +1<CR>", opts, { desc = "Resize Right" })
vim.keymap.set("n", "<A-Up>", ":resize -2<CR>", opts, { desc = "Resize Up by 2" })
vim.keymap.set("n", "<A-k>", ":resize -1<CR>", opts, { desc = "Resize Up" })
vim.keymap.set("n", "<A-Down>", ":resize +2<CR>", opts, { desc = "Resize Down by 2" })
vim.keymap.set("n", "<A-j>", ":resize +1<CR>", opts, { desc = "Resize Down" })

-- Config files only
vim.keymap.set("n", "<leader>fc", function()
	require("telescope.builtin").find_files({
		prompt_title = "< dotfiles >",
		cwd = vim.fn.stdpath("config"),
		hidden = true,
	})
end, opts, { desc = "Find Config Files" })

-- All files, including hidden/dotfiles
vim.keymap.set("n", "<leader>fa", function()
	require("telescope.builtin").find_files({
		hidden = true,
		no_ignore = true,
	})
end, opts, { desc = "Find All Files (Dotfiles)" })

vim.keymap.set("n", "<C-u>", "<C-u>zz", opts, { desc = "Scroll up and center cursor" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", opts, { desc = "Scroll down and center cursor" })

-- Toggle comments
vim.keymap.set("n", "<leader>/", ":normal gcc<CR><DOWN>", opts, { desc = "[/] Toggle comment line" })
vim.keymap.set("v", "<leader>/", "<Esc>:normal gvgc<CR>", opts, { desc = "[/] Toggle comment block" })

-- Return to normal mode
vim.keymap.set("i", "jk", "<Esc>", opts, { desc = "Return to normal mode" })

-- Clear registers
vim.keymap.set(
	"n",
	"<leader>cr",
	[[:call range(0,9)->map('setreg(v:val, "")')]],
	opts,
	{ desc = "Clear registers 0-9" }
)
