# nvim

🌙 Neovim configuration with lua.

![Imagem do vim](vim.png)

## Install

**Prerequisites**

| Requirement | Purpose | Install |
|---|---|---|
| [Neovim 0.13+](https://github.com/neovim/neovim/releases) | Editor | See official docs |
| [git](https://git-scm.com/) | Download plugins | `apt install git` |
| [fzf](https://github.com/junegunn/fzf) | Fuzzy finder (fzf-lua) | `apt install fzf` |
| [ripgrep](https://github.com/BurntSushi/ripgrep) | Live grep search | `apt install ripgrep` |
| [tree-sitter-cli 0.26.1+](https://github.com/tree-sitter/tree-sitter/blob/master/crates/cli/README.md) | Build tree-sitter parsers (nvim-treesitter) | `brew install tree-sitter-cli` |
| C compiler | Compile tree-sitter parsers (tree-sitter-cli) | `apt install build-essential` |
| [curl](https://curl.se/), tar | Download and unpack parser sources (nvim-treesitter) | `apt install curl tar` |
| unzip | Unpack tools that Mason downloads as zip (e.g. `stylua`) | `apt install unzip` |
| [Node.js](https://nodejs.org/) | LSP servers (TypeScript, YAML, JSON, Bash…) | `apt install nodejs` |
| [Python 3](https://www.python.org/) | Mason installs `ty` in a virtual environment | `apt install python3 python3-venv` |
| [Go](https://go.dev/) | LSP + tools for Go files (`gopls`, `goimports`, `gofumpt`) | Optional |
| [Nerd Font](https://www.nerdfonts.com/) | Icons in UI | Optional, recommended |

> `fd` is optional but speeds up file search: `apt install fd-find`
>
> Install `tree-sitter-cli` with a package manager, not npm, as [nvim-treesitter requires](https://github.com/nvim-treesitter/nvim-treesitter#requirements). The `apt` package on Ubuntu 26.04 is 0.25.9, older than the required 0.26.1.

Steps:

1. Clone the project in your config folder, usually `~/.config/nvim`:

```bash
git clone https://github.com/cassiobotaro/nvim ~/.config/nvim
# or ssh
git clone git@github.com:cassiobotaro/nvim.git ~/.config/nvim
# or using cli
gh repo clone cassiobotaro/nvim ~/.config/nvim
```

2. Open Neovim. On the first run [vim.pack](https://neovim.io/doc/user/vim_pack.html) (Neovim's built-in package manager) will automatically download and install all plugins.
