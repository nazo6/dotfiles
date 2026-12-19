zmodload zsh/zprof

echo "# You are using zsh"

##### Config #####

# history
HISTFILE=~/.histfile
HISTSIZE=10000
SAVEHIST=10000
setopt incappendhistory
setopt hist_ignore_dups
setopt hist_ignore_space
setopt hist_reduce_blanks

# autocompletion
autoload -Uz compinit && compinit -u
zstyle ':completion:*' menu select
setopt auto_menu
setopt auto_param_keys
setopt list_packed

# others
setopt auto_cd
setopt auto_param_slash
setopt mark_dirs

##### Alias #####

alias reload='source ~/.zshrc'

##### Shared shell functions #####

[ -r "$HOME/.config/shell/dotfiles.sh" ] && . "$HOME/.config/shell/dotfiles.sh"

##### External tools #####

if command -v /opt/homebrew/bin/brew &> /dev/null; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

if type mise &> /dev/null; then
  eval "$(mise activate zsh)"
fi


if type ghq &> /dev/null && type fzf &> /dev/null; then
  gs() {
    if [ $# -eq 0 ]; then
      local repo_path
      repo_path=$(ghq list | fzf --height 40% --reverse)
      if [ -n "$repo_path" ]; then
        cd "$(ghq root)/$repo_path"
      fi
    else
      command ghq "$@"
    fi
  }
fi

if type starship &> /dev/null; then
  eval "$(starship init zsh)"
fi

if type zoxide &> /dev/null; then
  eval "$(zoxide init zsh)"
fi

if type atuin &> /dev/null; then
  eval "$(atuin init zsh --disable-up-arrow)"
fi


### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

# Load a few important annexes, without Turbo
# (this is currently required for annexes)
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust \

### End of Zinit's installer chunk

zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-syntax-highlighting
