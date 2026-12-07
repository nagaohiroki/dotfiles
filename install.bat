setx XDG_CONFIG_HOME "%USERPROFILE%\dotfiles"
call scoop bucket add extras
call scoop bucket add versions
call scoop install git
call scoop install nu
call scoop install rustup
call scoop install blender
call scoop install krita
call scoop install wezterm-nightly
call scoop install neovim
call scoop install uv
call scoop install fzf
call scoop install ripgrep
call scoop install starship
call scoop install fd
call scoop install zoxide
call uv tool install basedpyright
