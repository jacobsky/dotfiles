# Environment Variables
set -gx GOPATH $HOME/go
set -gx PATH $PATH ~/.cargo/bin/ /usr/local/sbin /usr/local/bin $GOPATH/bin ~/.local/bin
set -gx PATH $PATH /mnt/c/Tools/
set -gx JAVA_HOME /usr/lib/jvm/java-25-openjdk
set -gx EDITOR nvim
set -gx VISUAL nvim
set -g fish_key_bindings fish_vi_key_bindings

# Aliases
alias vim nvim
alias lg lazygit
alias lwt lazyworktree
alias lzd lazydocker
alias lsql lazysql
alias ls eza
alias ll 'eza -l'
alias la 'eza -la'
alias sg ast-grep

alias just 'just --justfile ~/.config/just/justfile'

set -gx PLAYWRIGHT_CHROMIUM_CHANNEL chromium
set -gx PLAYWRIGHT_CHROMIUM_EXECUTABLE_PATH /usr/bin/chromium

# Shell integrations
fzf --fish | source
zoxide init --cmd cd fish | source
# Fisher plugin manager (install with: curl -sL https://git.io/fisher | source && fisher install jorgebucaran/fisher)
