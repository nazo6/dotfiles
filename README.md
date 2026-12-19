# dotfiles

## 新規セットアップ手順

```bash
curl -fsSL https://mise.run | sh
~/.local/bin/mise bootstrap --from https://github.com/nazo6/dotfiles --force-dotfiles
```

### zshに変更

zshをメインで使ってるので切り替えられるなら変更

```bash
cat /etc/shells
which zsh
chsh -s $(which zsh)
```
