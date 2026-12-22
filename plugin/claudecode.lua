local status, claudecode = pcall(require, "claudecode")
if not status then
	return
end

-- claude は tmux の別ペインで起動して /ide でつなぐので、nvim の中には端末を開かない
claudecode.setup({
	terminal = {
		provider = "none",
	},
})

vim.keymap.set("n", "<leader>cb", "<Cmd>ClaudeCodeAdd %<CR>", { desc = "Add current buffer to Claude" })
vim.keymap.set("v", "<leader>cs", "<Cmd>ClaudeCodeSend<CR>", { desc = "Send selection to Claude" })
vim.keymap.set("n", "<leader>ca", "<Cmd>ClaudeCodeDiffAccept<CR>", { desc = "Accept Claude diff" })
vim.keymap.set("n", "<leader>cd", "<Cmd>ClaudeCodeDiffDeny<CR>", { desc = "Deny Claude diff" })
