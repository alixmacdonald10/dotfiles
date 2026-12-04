# ~/.zshrc
if [[ ! -d ~/.zplug ]]; then
  echo "zplug not found. Installing..."
  curl -sL --proto-redir -all,https https://raw.githubusercontent.com/zplug/installer/master/installer.zsh | zsh
fi

# set home dirs
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_RUNTIME_DIR=${XDG_RUNTIME_DIR:-/run/user/$(id -u)}

# make binaries executable
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.dotnet/tools:$PATH"
export PATH="$HOME/.omlx/bin:$PATH"
export EDITOR='nvim'

# Set up fzf key bindings and fuzzy completion
source <(fzf --zsh)

# Load zoxide
eval "$(zoxide init zsh)"
# Load starship
eval "$(starship init zsh)"

# SSH Agent
eval "$(ssh-agent -s)"

# Add existing SSH keys
for key in ~/.ssh/id_*; do
    [[ -f "$key" && "$key" != *.pub ]] && ssh-add "$key" 2>/dev/null
done

# Aliases
alias shouldi='curl https://naas.isalman.dev/no -s | jq .reason'
alias ls='eza -l'
alias cat='bat'
alias cd='z'
alias nod="nordlayer disconnect"
alias noc="nordlayer connect V8zIwbpQ8z0l"
alias nv='nvim'
alias vi='nvim'
alias vim='nvim'

# Zsh options
HISTSIZE=5000
HISTFILE="$HOME/.zsh_history"
SAVEHIST=$HISTSIZE
HISTDUPE=erase
setopt appendhistory 
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups


# Zsh plugins using zplug
if [ -f ~/.zplug/init.zsh ]; then
    source ~/.zplug/init.zsh

    zplug 'zplug/zplug', hook-build:'zplug --self-manage'

    zplug zsh-users/zsh-autosuggestions
    zplug zsh-users/zsh-syntax-highlighting
    zplug zsh-users/zsh-completions
    zplug MichaelAquilina/zsh-autoswitch-virtualenv
    zplug MichaelAquilina/zsh-auto-notify
    zplug jeffreytse/zsh-vi-mode

    # Install plugins if there are plugins that have not been installed
    if ! zplug check --verbose; then
        zplug install
    fi

    zplug load
fi

# Zsh completion style
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

. "$HOME/.cargo/env"
