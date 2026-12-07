#!/bin/zsh
mkdir -p ~/.config
ln -sf ~/dotfiles/wezterm ~/.config/wezterm
ln -sf ~/dotfiles/.zshrc ~/.zshrc
brew install --cask dotnet-sdk
brew install --cask wezterm@nightly
brew install --cask blender
brew install --cask krita
brew install git
brew install nushell
brew install rustup
brew install neovim
brew install uv
brew install fzf
brew install ripgrep
brew install starship
brew install fd
brew install zoxide
uv tool install basedpyright
