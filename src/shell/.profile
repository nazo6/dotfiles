# env

export PATH="$PATH:$HOME/.local/bin"
export PATH=~/.local/share/bob/nvim-bin:$PATH
export PATH=~/.cargo/bin:$PATH

if command -v nvim > /dev/null 2>&1; then
  export EDITOR='nvim'
fi

# External tools

# Machine-local SSH agent configuration (not managed in dotfiles)
if [ -r "$HOME/.config/ssh/agent.env" ]; then
  . "$HOME/.config/ssh/agent.env"
elif [ -z "$SSH_AUTH_SOCK" ] && command -v ssh-agent > /dev/null 2>&1; then
  eval "$(ssh-agent -s)" > /dev/null
fi

# Shim only setup for profile
if command -v mise > /dev/null 2>&1; then
  eval "$(mise activate bash --shims)"
fi

## WSL specific settings
if [[ -f /proc/version ]] && grep -i Microsoft /proc/version &> /dev/null; then
  if command -v wsl2-ssh-agent &> /dev/null; then
    eval $(wsl2-ssh-agent -log /tmp/wsl2-ssh-agent.log)
  fi

  # Fix cuda
  export LD_LIBRARY_PATH=/usr/lib/wsl/lib:$LD_LIBRARY_PATH
fi

