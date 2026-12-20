case $- in
  *i*) ;;
  *) return ;;
esac

echo "# You are using bash"

##### Shared shell functions #####

[ -r "$HOME/.config/shell/dotfiles.sh" ] && . "$HOME/.config/shell/dotfiles.sh"

# External tools

if command -v mise &> /dev/null; then
  eval "$(mise activate bash)"
fi

if command -v starship &> /dev/null && [[ "$TERM" != "dumb" ]]; then
  eval "$(starship init bash)"
fi

if command -v zoxide &> /dev/null; then
  eval "$(zoxide init bash)"
fi
