#!/bin/zsh
. $HOME/dotfiles/.zshrc
/Applications/WezTerm.app/Contents/MacOS/wezterm start --always-new-process --cwd . -- nvim $@
