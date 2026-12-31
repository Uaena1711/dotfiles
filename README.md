# dotfiles

Settings for Neovim, tmux, zsh, Alacritty and herdr. They work on Linux and macOS.

This is a submodule of [nix-config](https://github.com/Uaena1711/nix-config), which installs the programs and links these files into `~/.config`. The links are live: most edits here apply as soon as you reload the program. The tmux `main.conf` and `status.conf` files need `make home` in nix-config.

| Folder | Linked to |
|---|---|
| `nvim/.config/nvim` | `~/.config/nvim` |
| `alacritty/.config/alacritty/` | `alacritty.toml`, plus `linux.toml` or `macos.toml` as `os.toml` |
| `herdr/.config/herdr/` | `config.toml` and `scripts` in `~/.config/herdr` |
| `zsh/.config/zsh/main.zsh` | loaded by the zsh setup in nix-config |
| `tmux/.config/tmux/` | `scripts` is linked; the `.conf` files are built into the tmux config |

Private settings belong in `~/.config/zsh/local.zsh`, which is never committed.

Based on [kunkka19xx/dotfiles](https://github.com/kunkka19xx/dotfiles) (MIT, see `LICENSE`).
