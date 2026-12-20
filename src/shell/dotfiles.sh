dot() {
  local script="$HOME/.config/shell/dot.mjs"

  case "${1:-cd}" in
    cd)
      local dir
      dir="$(node "$script" path)" || return
      if [ -n "$dir" ]; then
        cd "$dir" || return
      fi
      ;;
    *)
      node "$script" "$@"
      ;;
  esac
}

gs() {
  if [ $# -gt 0 ]; then
    command ghq "$@"
    return
  fi

  local dir
  dir="$(node "$HOME/.config/shell/gs.mjs")" || return
  if [ -n "$dir" ]; then
    cd "$dir" || return
  fi
}
