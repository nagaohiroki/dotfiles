eval "$(/opt/homebrew/bin/brew shellenv)"
export XDG_CONFIG_HOME=~/dotfiles
export PATH="$HOME/.local/bin/:$PATH"
if [ -f "$HOME/.unity/env" ]; then . "$HOME/.unity/env"; fi
if [ -f "$HOME/.cargo/env" ]; then . "$HOME/.cargo/env"; fi
