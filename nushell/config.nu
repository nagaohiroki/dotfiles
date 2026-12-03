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
if (which starship | is-not-empty) {
    source starship.nu
}
if (which z | is-not-empty) {
    source zoxide.nu
}
source cargo.nu
$env.config = { show_banner: false }
$env.config.shell_integration.osc133 = false
def "update-all" [] {
    git -C ("~/dotfiles" | path expand) pull
    if ($nu.os-info.name == "windows") {
      scoop update
      scoop update "*"
      scoop cleanup "*"
    } else if ($nu.os-info.name == "macos") {
      brew update
      brew upgrade
      brew cleanup
    }
    if (which uv | is-not-empty) {
        uv tool upgrade --all
    }
}
if (which mise | is-not-empty) {
    let mise_path = $nu.home-dir | path join mise.nu
    ^mise activate nu | save $mise_path --force
    use $mise_path
}
