# dotfiles

Shell, git, SSH and editor configuration for macOS.

| File | Linked to |
| --- | --- |
| `zshrc`, `zprofile` | `~/.zshrc`, `~/.zprofile` (oh-my-zsh, rbenv, uv) |
| `aliases` | `~/.aliases` |
| `gitconfig` | `~/.gitconfig` (Zed as editor and difftool) |
| `config` | `~/.ssh/config` |
| `zed/` | `~/.config/zed` ([Zed](https://zed.dev) settings) |

Run `./install.sh` on a new machine: it backs up existing files, creates the links, installs the zsh plugins and links the `zed` command into `~/.local/bin`.
