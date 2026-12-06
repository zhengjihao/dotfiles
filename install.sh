#!/usr/bin/env bash
set -euo pipefail

# 脚本所在目录和工作目录可能不一样。脚本必须所在'dotfile/'里才能正常工作。
DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="$DOTFILES_DIR/.bash_aliases"
TARGET="$HOME/.bash_aliases"

echo '检查是否已存在正确软链接'
if [[ -L "$TARGET" ]] && [[ "$(readlink -f "$TARGET")" == "$(readlink -f "$SOURCE")" ]]; then
	echo '已存在正确软链接'
	echo "软链接：$TARGET -> 源文件：$SOURCE"
	echo '如果不能正常工作，运行 source ~/.bashrc 以重新加载aliases'
	exit 0
fi

echo '不存在正确软链接，即将创建'
if [[ -e "$TARGET" || -L "$TARGET" ]]; then
	echo 'rm -f 原本的 ~/.bash_aliases'
	rm -f -- "$TARGET"
fi

echo 'ln -s 创建软链接'
ln -s "$SOURCE" "$TARGET"

echo 'success'
echo "软链接：$TARGET -> 源文件：$SOURCE"
echo '运行 source ~/.bashrc 以重新加载aliases'
