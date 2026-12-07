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
# Fisher plugin manager (install with: curl -sL https://git.io/fisher | source && fisher install jorgebucaran/fisher)
# Set fzf layout & preview BEFORE zoxide init
set -gx _ZO_FZF_OPTS '
  --height=45%
  --layout=reverse
  --border=rounded
  --info=inline
  --prompt="cd ❯ "
  --preview="ls -la --color=always {2..}"
  --preview-window=right:50%:wrap
'

zoxide init --cmd z fish | source

# Make 'cd' use interactive fzf selection (zi) for fuzzy queries,
# while preserving exact paths (cd .., cd -, cd ./dir)
function cd --wraps=__zoxide_zi
    if test (count $argv) -eq 0
        __zoxide_zi
    else if test (count $argv) -eq 1; and begin
            test -d "$argv[1]"; or test "$argv[1]" = -
        end
        builtin cd -- "$argv[1]"
    else
        __zoxide_zi $argv
    end
end
