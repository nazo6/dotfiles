dot() {
  local dir="${MISE_DATA_DIR:-$HOME/.local/share/mise}/bootstrap-repo"

  case "${1:-cd}" in
    cd)
      cd "$dir" || return
      ;;
    apply)
      shift
      mise -C "$dir" dotfiles apply --yes "$@"
      ;;
    update|up)
      shift
      mise bootstrap --from https://github.com/nazo6/dotfiles --update --yes "$@"
      ;;
    status)
      mise -C "$dir" dotfiles status
      ;;
    edit)
      local file="${2:-mise.toml}"
      "${EDITOR:-nvim}" "$dir/$file"
      ;;
    *)
      cat <<'EOF'
usage: dot [cd | apply | update | status | edit [file]]
  cd       dotfiles ディレクトリへ移動
  apply    dotfiles を適用 (--force などはそのまま渡せます)
  update   git pull して適用
  status   適用状態を表示
  edit     dotfiles のファイルを編集
EOF
      return 1
      ;;
  esac
}
