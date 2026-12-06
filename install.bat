setx XDG_CONFIG_HOME "%USERPROFILE%\dotfiles"
call scoop bucket add extras
call scoop bucket add versions
call scoop install git
call scoop install nu
call scoop install rustup
call scoop install blender
call scoop install krita
call scoop install wezterm-nightly
call scoop install mise
call mise install
