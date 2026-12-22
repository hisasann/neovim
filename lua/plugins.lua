-- lazy.nvim の導入（無ければ取ってくる）
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		"https://github.com/folke/lazy.nvim.git",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

-- 各プラグインの設定は plugin/*.lua に置いたまま。
-- ここでは読み込みを遅らせず、起動時に全部読み込む（plugin/*.lua が require できるように）
require("lazy").setup({
	{ "nvim-lua/plenary.nvim" }, -- Common utilities

	-- Colorschemes
	{ "catppuccin/nvim", name = "catppuccin", priority = 1000 },
	{ "ellisonleao/gruvbox.nvim" },

	{ "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" } },
	{ "b0o/incline.nvim" },

	{ "windwp/nvim-autopairs" }, -- Autopairs, integrates with both cmp and treesitter
	{ "nvim-tree/nvim-web-devicons" }, -- File icons
	{ "akinsho/bufferline.nvim", version = "*", dependencies = { "nvim-tree/nvim-web-devicons" } },

	-- cmp plugins
	{ "hrsh7th/nvim-cmp" }, -- The completion plugin
	{ "hrsh7th/cmp-buffer" }, -- buffer completions
	{ "hrsh7th/cmp-path" }, -- path completions
	{ "hrsh7th/cmp-cmdline" }, -- cmdline completions
	{ "saadparwaiz1/cmp_luasnip" }, -- snippet completions
	{ "hrsh7th/cmp-nvim-lsp" },
	{ "hrsh7th/cmp-nvim-lua" },
	{ "onsails/lspkind-nvim" },

	-- snippets
	{ "L3MON4D3/LuaSnip" }, --snippet engine

	-- Formatter
	{ "MunifTanjim/prettier.nvim" },

	-- Telescope
	{ "nvim-telescope/telescope.nvim" },
	{ "nvim-telescope/telescope-file-browser.nvim" },

	-- VSCode like にする
	{ "lukas-reineke/indent-blankline.nvim" },

	{ "folke/zen-mode.nvim" },

	{ "rcarriga/nvim-notify" },

	-- golang
	{ "ray-x/go.nvim" },
	{ "ray-x/guihua.lua" }, -- recommended if need floating window support

	-- LSP
	{ "neovim/nvim-lspconfig" }, -- 各サーバの設定（lsp/*.lua）を提供
	{ "mason-org/mason.nvim" }, -- language server installer
	{ "mason-org/mason-lspconfig.nvim" }, -- mason lspconfig integration
	{ "mfussenegger/nvim-lint" }, -- linter
	{ "stevearc/conform.nvim" }, -- formatter
	{ "nvimdev/lspsaga.nvim" }, -- LSP UIs

	-- Treesitter
	{ "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },

	{ "MunifTanjim/nui.nvim" },
	{ "folke/noice.nvim" },

	{ "nvimdev/dashboard-nvim", dependencies = { "nvim-tree/nvim-web-devicons" } },

	{
		"ThePrimeagen/refactoring.nvim",
		dependencies = { "nvim-lua/plenary.nvim", "nvim-treesitter/nvim-treesitter" },
	},

	{ "hisasann/run-storm.nvim" },

	-- Claude Code の IDE 連携（tmux の別ペインで動く claude とつなぐ）
	{ "coder/claudecode.nvim" },
}, {
	ui = { border = "rounded" },
	-- luarocks が要るプラグインは使っていないので切っておく
	rocks = { enabled = false },
	change_detection = { notify = false },
})
