-- Mason設定（LSP サーバやツールを入れる道具。:Mason で開く）
local status, mason = pcall(require, "mason")
if not status then
	return
end

mason.setup()

-- mason で入れたサーバは mason-lspconfig が自動で有効にする
local status2, mason_lspconfig = pcall(require, "mason-lspconfig")
if status2 then
	mason_lspconfig.setup()
end
