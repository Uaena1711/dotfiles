# Aliases, functions and keys. Plugins and the prompt are set up by Nix.

alias g=git
alias k=kubectl
alias tf=terraform
alias v=nvim
alias vim=nvim
alias dc='docker compose'
alias lzg=lazygit

alias ls='ls -p --color=auto'
alias la='ls -A'
alias ll='eza -l -g --icons'
alias lla='eza -l -g --icons -a'

# Homebrew on a Mac. Added last, so Nix tools win when both have one.
[[ -d /opt/homebrew/bin ]] && path+=(/opt/homebrew/bin /opt/homebrew/sbin)

# LocalStack accepts any credentials.
alias awslocal='AWS_ACCESS_KEY_ID=test AWS_SECRET_ACCESS_KEY=test AWS_DEFAULT_REGION=us-east-1 aws --endpoint-url=http://localhost:4566'

# fzf
alias f=fzf
alias fp='fzf --preview="bat --color=always {}"'
alias fv='nvim $(fzf -m --preview="bat --color=always {}")'
alias gcof='git fetch && git checkout $(git branch | fzf | sed "s/^..//")'

# Push the current branch and set its upstream.
gpup() { git push --set-upstream origin "$(git rev-parse --abbrev-ref HEAD)" }

# Jump to a project in ~/Documents/git.
opg() {
  local base="$HOME/Documents/git" dir
  dir=$(find "$base" -mindepth 1 -maxdepth 1 -type d | fzf) && cd "$dir"
}

export MANPAGER='nvim +Man!'

# Emacs-style keys, like fish. For vi keys, change -e to -v.
bindkey -e
bindkey '^F' autosuggest-accept

# Machine-specific or private settings; never committed.
[[ -f ~/.config/zsh/local.zsh ]] && source ~/.config/zsh/local.zsh
