# Dotfiles

Setup via [mise](https://mise.jdx.dev).

## Setup

```sh
curl https://mise.run | sh
git clone https://github.com/hanhwanglim/dotfiles.git ~/dotfiles
cd ~/dotfiles
mise trust
mise bootstrap
```

Requires macOS with Homebrew, or Ubuntu/Debian. Coming from the old stow setup
needs `mise bootstrap --force-dotfiles` once.
