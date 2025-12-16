source ~/.zshrc.env

# Auto install zsh plugins if missing
for plugin in zsh-syntax-highlighting zsh-autosuggestions; do
  if [ ! -d "$ZSH_CUSTOM/plugins/$plugin" ]; then
    git clone "https://github.com/zsh-users/$plugin.git" \
      "$ZSH_CUSTOM/plugins/$plugin"
  fi
done

# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(/Users/doba/.docker/completions $fpath)
autoload -Uz compinit
compinit

ZSH_THEME="robbyrussell"
plugins=(git zsh-syntax-highlighting zsh-autosuggestions)
source $ZSH/oh-my-zsh.sh

eval "$(pyenv init --path)"
eval "$(pyenv init -)"
eval "$(pyenv virtualenv-init -)"
eval "$(zoxide init zsh)"
eval "$(starship init zsh)"

# ----------------------
# fzf
# ----------------------

# Homebrew (macOS / Linuxbrew)
if command -v brew >/dev/null 2>&1; then
  FZF_BASE="$(brew --prefix fzf 2>/dev/null)"
fi


source ~/.nvm/nvm.sh
source ~/.zshrc.alias
source <(ng completion script)
source ~/.fzf
