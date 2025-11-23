set fish_greeting ""

set -gx TERM xterm-256color

# aliases
alias g git
alias vim nvim

set -gx EDITOR nvim

set -gx PATH bin $PATH
set -gx PATH ~/bin $PATH
set -gx PATH ~/.local/bin $PATH

if status is-interactive
    # Commands to run in interactive sessions can go here
end

# themes
set -g tide_character_icon '$'

set LOCAL_CONFIG (dirname (status --current-filename))/config-local.fish
if test -f $LOCAL_CONFIG
    source $LOCAL_CONFIG
end

# Fisher (plugin manager)
if not functions -q fisher
    curl -sL https://git.io/fisher | source && fisher update
end
