# config.nu
#
# Installed by:
# version = "0.112.2"
#
# This file is used to override default Nushell settings, define
# (or import) custom commands, or run any other startup tasks.
# See https://www.nushell.sh/book/configuration.html
#
# Nushell sets "sensible defaults" for most configuration settings, 
# so your `config.nu` only needs to override these defaults if desired.
#
# You can open this file in your default editor using:
#     config nu
#
# You can also pretty-print and page through the documentation for configuration
# options using:
#     config nu --doc | nu-highlight | less -R
use std/util "path add"
if ($nu.os-info.name == "macos") {
    $env.HOMEBREW_PREFIX = "/opt/homebrew"
    path add [
        "/opt/homebrew/bin"
        ($nu.home-dir | path join ".cargo" "bin")
        ($nu.home-dir | path join ".unity" "bin")
    ]
}

$env.EDITOR = "nvim"
$env.buffer_editor = "nvim"
$env.config = { show_banner: false }

def refresh-init [] {
    let autoload_dir = ($nu.data-dir | path join "vendor" "autoload")
    mkdir $autoload_dir
    if (which starship | is-not-empty) {
      ^starship init nu | save -f ($autoload_dir | path join "starship.nu")
    }
    if (which zoxide | is-not-empty) {
      ^zoxide init nushell | save -f ($autoload_dir | path join "zoxide.nu")
    }
    if (which mise | is-not-empty) {
      ^mise activate nu | save -f ($autoload_dir | path join "mise.nu")
    }
}

def update-all [] {
    ^git -C ($nu.home-dir | path join "dotfiles") pull
    if ($nu.os-info.name == "windows") {
        if (which scoop | is-not-empty) {
            ^scoop update
            ^scoop update "*"
            ^scoop cleanup "*"
        }
    } else if ($nu.os-info.name == "macos") {
        if (which brew | is-not-empty) {
            ^brew update
            ^brew upgrade
            ^brew cleanup
        }
    }
    if (which mise | is-not-empty) {
        ^mise upgrade
        ^mise prune
    }
}

if not ($nu.data-dir | path join "vendor" "autoload" | path exists) {
    refresh-init
}
