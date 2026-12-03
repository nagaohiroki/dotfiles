#!/bin/zsh
mkdir -p ~/.config
ln -sf ~/dotfiles/wezterm ~/.config/wezterm
ln -sf ~/dotfiles/.zshenv ~/.zshenv
brew install --cask dotnet-sdk
brew install --cask wezterm
brew install --cask blender
brew install --cask krita
brew install git
brew install nushell
brew install rustup
brew install neovim
brew install uv
brew install starship
brew install ripgrep
brew install zoxide
brew install fzf
brew install fd
uv tool install basedpyright
uv tool install ruff
