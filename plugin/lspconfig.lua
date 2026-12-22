-- LSP の設定（Neovim 0.11 以降の vim.lsp.config / vim.lsp.enable を使う）
-- 各サーバの基本設定は nvim-lspconfig の lsp/*.lua が持っているので、ここでは上書きしたい所だけ書く。

-- 補完（nvim-cmp）の capabilities を全サーバに渡す
local ok, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
if ok then
	vim.lsp.config("*", {
		capabilities = cmp_nvim_lsp.default_capabilities(),
	})
end

-- Lua: vim を未定義のグローバルとして怒られないようにする
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			diagnostics = {
				globals = { "vim" },
			},
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
				checkThirdParty = false,
			},
		},
	},
})

-- 手元に入っているサーバだけ有効にする（入っていないサーバを起動してエラーを出さないため）
-- 入れていないものは :Mason から入れられる（mason の bin は PATH に足される）
local servers = {
	lua_ls = "lua-language-server",
	ts_ls = "typescript-language-server",
	gopls = "gopls",
	sourcekit = "sourcekit-lsp", -- Xcode に入っている
}
for name, cmd in pairs(servers) do
	if vim.fn.executable(cmd) == 1 then
		vim.lsp.enable(name)
	end
end

-- サーバがバッファにつながったときのキーマップと、保存時のフォーマット
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
	callback = function(args)
		local bufnr = args.buf
		local client = vim.lsp.get_client_by_id(args.data.client_id)

		--Enable completion triggered by <c-x><c-o>
		vim.bo[bufnr].omnifunc = "v:lua.vim.lsp.omnifunc"

		local opts = { buffer = bufnr, silent = true }
		vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
		vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
		-- Lspsaga の方を使うのでここはコメントアウト
		--vim.keymap.set("n", "ga", vim.lsp.buf.code_action, opts)

		-- formatting
		if client and client:supports_method("textDocument/formatting") then
			vim.api.nvim_create_autocmd("BufWritePre", {
				group = vim.api.nvim_create_augroup("Format" .. bufnr, { clear = true }),
				buffer = bufnr,
				callback = function()
					vim.lsp.buf.format({ bufnr = bufnr })
				end,
			})
		end
	end,
})

-- 補完候補の種類アイコン
vim.lsp.protocol.CompletionItemKind = {
	"", -- Text
	"", -- Method
	"", -- Function
	"", -- Constructor
	"", -- Field
	"", -- Variable
	"", -- Class
	"ﰮ", -- Interface
	"", -- Module
	"", -- Property
	"", -- Unit
	"", -- Value
	"", -- Enum
	"", -- Keyword
	"﬌", -- Snippet
	"", -- Color
	"", -- File
	"", -- Reference
	"", -- Folder
	"", -- EnumMember
	"", -- Constant
	"", -- Struct
	"", -- Event
	"ﬦ", -- Operator
	"", -- TypeParameter
}

-- 診断の表示（左端の記号・行末の文字・浮き窓）
vim.diagnostic.config({
	underline = true,
	update_in_insert = true,
	severity_sort = true,
	virtual_text = { spacing = 4, prefix = "●" },
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = " ",
			[vim.diagnostic.severity.WARN] = " ",
			[vim.diagnostic.severity.HINT] = " ",
			[vim.diagnostic.severity.INFO] = " ",
		},
	},
	float = {
		source = true,
	},
})
