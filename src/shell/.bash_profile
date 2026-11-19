# bash のログインシェル用。bash は .bash_profile があると .profile を読まないので、
# 共通の環境設定 (.profile) を先に読んでから bash 固有の .bashrc を読む。
if [ -f "$HOME/.profile" ]; then
  . "$HOME/.profile"
fi

if [ -f "$HOME/.bashrc" ]; then
  . "$HOME/.bashrc"
fi
