# config.nu
#
# Installed by:
# version = "0.109.1"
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

$env.config.buffer_editor = ["vim"]

$env.config.show_banner = false

if $nu.os-info.name == "windows" {
	$env.config.buffer_editor = ["edit"]
	
    oh-my-posh init nu --config "C:\\Users\\ipoole\\AppData\\Local\\oh-my-posh\\config.toml"
} else {
    print "Running on Linux or mac"

    $env.PATH = ($env.PATH | prepend '/usr/local/bin')
    $env.PATH = ($env.PATH | prepend '/opt/homebrew/bin')

    // source ~/.local/share/atuin/init.nu

    oh-my-posh init nu --config "~/.config/oh-my-posh/config.toml"    
}


