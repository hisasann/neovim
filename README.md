![screenshot.png](assets%2Fscreenshot.png)

![screenshot2.png](assets%2Fscreenshot2.png)

![screenshot3.png](assets%2Fscreenshot3.png)

[How to my coding style using Neovim, tmux, iTerm2 with fish - YouTube](https://www.youtube.com/watch?v=gsc0Mw8y-cY)

# My neovim settings

Requires **Neovim 0.12 or later** (tested on 0.13.0).

Plugins are managed with [lazy.nvim](https://github.com/folke/lazy.nvim).
This config used packer.nvim until 2026-12, but packer.nvim is no longer maintained, so it moved to lazy.nvim.

- The plugin list is in `lua/plugins.lua`
- Each plugin's settings are in `plugin/*.lua`
- `:Lazy` opens the plugin manager. `:Lazy sync` installs and updates everything

## Plugins

- [folke/lazy.nvim](https://github.com/folke/lazy.nvim) - plugin manager
- [nvim-telescope/telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) - fuzzy finder
  - [nvim-telescope/telescope-file-browser.nvim](https://github.com/nvim-telescope/telescope-file-browser.nvim)
- [nvim-lualine/lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) - statusline
- [akinsho/bufferline.nvim](https://github.com/akinsho/bufferline.nvim) - tabline
- [b0o/incline.nvim](https://github.com/b0o/incline.nvim) - floating file name
- [nvimdev/dashboard-nvim](https://github.com/nvimdev/dashboard-nvim) - start screen
- [catppuccin/nvim](https://github.com/catppuccin/nvim) / [ellisonleao/gruvbox.nvim](https://github.com/ellisonleao/gruvbox.nvim) - colorschemes
- [nvim-treesitter/nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) - syntax highlighting (`main` branch)
  - Needs `tree-sitter-cli` and a C compiler to build parsers: `brew install tree-sitter-cli`
  - If you get a tree-sitter error, run `:TSUpdate`
- [neovim/nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) - LSP server configs (used through `vim.lsp.config` / `vim.lsp.enable`)
  - [mason-org/mason.nvim](https://github.com/mason-org/mason.nvim) / [mason-org/mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim) - install LSP servers with `:Mason`
  - [nvimdev/lspsaga.nvim](https://github.com/nvimdev/lspsaga.nvim) - LSP UIs (hover, finder, rename, code action)
- [hrsh7th/nvim-cmp](https://github.com/hrsh7th/nvim-cmp) - completion
  - [L3MON4D3/LuaSnip](https://github.com/L3MON4D3/LuaSnip) - snippets
  - [onsails/lspkind.nvim](https://github.com/onsails/lspkind.nvim) - completion icons
- [stevearc/conform.nvim](https://github.com/stevearc/conform.nvim) - format on save
  - [JohnnyMorganz/StyLua](https://github.com/JohnnyMorganz/StyLua) for Lua: `cargo install stylua`
  - [fsouza/prettierd](https://github.com/fsouza/prettierd) for JS/TS: `npm install -g @fsouza/prettierd`
- [MunifTanjim/prettier.nvim](https://github.com/MunifTanjim/prettier.nvim) - format with `;a`
- [mfussenegger/nvim-lint](https://github.com/mfussenegger/nvim-lint) - lint on save
- [windwp/nvim-autopairs](https://github.com/windwp/nvim-autopairs)
- [lukas-reineke/indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim) - indent guides
- [folke/zen-mode.nvim](https://github.com/folke/zen-mode.nvim) - `:ZenMode`
- [rcarriga/nvim-notify](https://github.com/rcarriga/nvim-notify) - notifications
- [ray-x/go.nvim](https://github.com/ray-x/go.nvim) - Go
- [ThePrimeagen/refactoring.nvim](https://github.com/ThePrimeagen/refactoring.nvim)
- [hisasann/run-storm.nvim](https://github.com/hisasann/run-storm.nvim) - open the current file in JetBrains IDEs
- [coder/claudecode.nvim](https://github.com/coder/claudecode.nvim) - Claude Code IDE integration (see below)

## Claude Code

[coder/claudecode.nvim](https://github.com/coder/claudecode.nvim) connects Neovim to Claude Code.
Claude Code's diffs open in Neovim, and you can send the current file or a selection to Claude.

This config does not open Claude inside Neovim. Run `claude` in another tmux pane, then type `/ide` in Claude and pick Neovim.

| Key | Action |
|---|---|
| `<Space>ab` | Add the current file to Claude |
| `<Space>as` (visual) | Send the selection to Claude |
| `<Space>aa` | Accept Claude's diff |
| `<Space>ad` | Reject Claude's diff |

## Shell setup

### Dotfiles

[hisasann/dotfile](https://github.com/hisasann/dotfile)

- [fish shell](https://fishshell.com/)
  - [jorgebucaran/fisher: A plugin manager for Fish.](https://github.com/jorgebucaran/fisher)
- [ryanoasis/nerd-fonts: Iconic font aggregator, collection, & patcher. 3,600+ icons, 50+ patched fonts: Hack, Source Code Pro, more. Glyph collections: Font Awesome, Material Design Icons, Octicons, & more](https://github.com/ryanoasis/nerd-fonts)
- [jethrokuan/z: Pure-fish z directory jumping](https://github.com/jethrokuan/z)
- [exa · a modern replacement for ls](https://the.exa.website/) - Awesome ls command
- [jesseduffield/lazygit: simple terminal UI for git commands](https://github.com/jesseduffield/lazygit)
- [hisasann/ide](https://github.com/hisasann/ide) - tmux の画面分割いい感じにする shell

# Neovim setup

## Install Neovim

```bash
$ brew install neovim tree-sitter-cli
```

To update an installed Neovim:

```bash
$ brew upgrade neovim
```

## For init.lua configuration files

```bash
git clone git@github.com:hisasann/neovim.git ~/.config/nvim
```

Start `nvim` once. lazy.nvim installs itself and all plugins on the first start.

### Moving from the packer.nvim version

If you used this config with packer.nvim before, packer's plugins are still loaded from `~/.local/share/nvim/site/pack/packer`.
Remove that directory (or move it somewhere else) before starting Neovim, then run `:Lazy sync`.

```bash
$ mv ~/.local/share/nvim/site/pack/packer ~/packer-backup
```

## Type checking with nvim-lspconfig

### Built-in commands

If `lsp` is not working properly, you may want to check with the following command.

- `:checkhealth vim.lsp` (or `:LspInfo`) shows the status of active and configured language servers.
- `:LspRestart` restarts the language servers of the current buffer.

Language servers are started only when their command is found in `PATH`: `lua-language-server`, `typescript-language-server`, `gopls`, `sourcekit-lsp`.
Install missing ones with `:Mason`.

[neovim/nvim-lspconfig: Quickstart configurations for the Nvim LSP client](https://github.com/neovim/nvim-lspconfig)

### lspsaga.nvim

This is useful because it can produce floating windows, etc., which was not possible with coc.nvim.

[nvimdev/lspsaga.nvim: neovim lsp plugin](https://github.com/nvimdev/lspsaga.nvim)

### What is required for TypeScript type checking.

`typescript-language-server` must be in `PATH`. If it is not, you will get an error like

```
Client ts_ls quit with exit code 1 and signal 0
```

The easiest way is to install it with `:MasonInstall typescript-language-server`.
It does not depend on the Node.js version of each project (`.node-version`, mise, etc.).

[typescript-language-server/typescript-language-server: TypeScript & JavaScript Language Server](https://github.com/typescript-language-server/typescript-language-server)

### Learn Lua

If you want to learn Lua, read the following README, as you will be able to write neovim configuration files in **Lua**.

[nvim-lua-guide-ja/README.ja.md at master · willelz/nvim-lua-guide-ja](https://github.com/willelz/nvim-lua-guide-ja/blob/master/README.ja.md)

## [Here is a collection of Vim commands and tips!](https://github.com/hisasann/dotfile/wiki)

## 🍟 Author

- [github/hisasann](https://github.com/hisasann)
- [twitter/hisasann](https://twitter.com/hisasann)

## 🥫 License

MIT © [hisasann (Yoshiyuki Hisamatsu)](https://github.com/hisasann)
