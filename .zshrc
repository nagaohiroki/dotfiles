eval "$(/opt/homebrew/bin/brew shellenv)"
export XDG_CONFIG_HOME=~/dotfiles
. "$HOME/.cargo/env"
if (( $+commands[mise] )); then
  eval "$(mise activate zsh)"
fi

# Unity CLI
if [ -f "/Users/nagaohiroki/.unity/env" ]; then . "/Users/nagaohiroki/.unity/env"; fi
