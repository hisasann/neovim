-- nvim-treesitter（main ブランチ）の設定
-- パーサの入れ方だけがこのプラグインの仕事で、色付けとインデントは FileType ごとに自分で有効にする。
-- パーサのビルドに tree-sitter-cli（brew install tree-sitter-cli）と C コンパイラが要る。
local status, ts = pcall(require, "nvim-treesitter")
if not status then
	return
end

local parsers = {
	"markdown",
	"markdown_inline",
	"javascript",
	"typescript",
	"tsx",
	"go",
	"toml",
	"fish",
	"php",
	"json",
	"yaml",
	"swift",
	"css",
	"html",
	"lua",
}

-- 入っていないものだけ裏で入れる（入っていれば何もしない）
ts.install(parsers)

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
	callback = function(args)
		-- パーサが無いファイルタイプでは何もしない
		if not pcall(vim.treesitter.start, args.buf) then
			return
		end
		vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	end,
})
