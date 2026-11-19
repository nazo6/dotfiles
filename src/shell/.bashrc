# 非対話シェルでは何もしない
case $- in
  *i*) ;;
  *) return ;;
esac

echo "# You are using bash"

# External tools

# starship 等が mise 管理の場合に備えて mise を先に有効化する
if command -v mise &> /dev/null; then
  eval "$(mise activate bash)"
fi

if command -v starship &> /dev/null && [[ "$TERM" != "dumb" ]]; then
  eval "$(starship init bash)"
fi

if command -v zoxide &> /dev/null; then
  eval "$(zoxide init bash)"
fi

gs() {
  local dir=$(ghq list --full-path | fzf --query="$1" --prompt="Project > " --height=40% --reverse --border)

  if [ -n "$dir" ]; then
    cd "$dir"
  fi
}
