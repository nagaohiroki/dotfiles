eval "$(/opt/homebrew/bin/brew shellenv)"
export XDG_CONFIG_HOME=~/dotfiles
. "$HOME/.cargo/env"
. "$HOME/.unity/env"
if (( $+commands[mise] )); then
  eval "$(mise activate zsh)"
fi
