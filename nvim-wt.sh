#!/bin/zsh
export PATH="$HOME/.local/share/mise/shims:/opt/homebrew/bin:$PATH"
/Applications/WezTerm.app/Contents/MacOS/wezterm start --always-new-process --cwd . -- nu -l -c "nvim $@"
