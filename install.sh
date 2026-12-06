#!/usr/bin/env bash
set -euo pipefail

spinner() {
    local duration="${1:-15}"
    local i
    local frames=('-' '\' '|' '/')

    for ((i = 0; i < duration; i++)); do
        printf '\r[%s]' "${frames[i % 4]}"
        sleep 0.2
    done

    printf '\rDone\n'
}

# 脚本所在目录和工作目录可能不一样。脚本必须所在'dotfile/'里才能正常工作。
DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE="$DOTFILES_DIR/.bash_aliases"
TARGET="$HOME/.bash_aliases"

echo '检查是否已存在正确软链接'
spinner
if [[ -L "$TARGET" ]] && [[ "$(readlink -f "$TARGET")" == "$(readlink -f "$SOURCE")" ]]; then
	sleep 0.5
	echo '已存在正确软链接'

	sleep 1
	echo "    软链接：$TARGET -> 源文件：$SOURCE"

	sleep 1
	echo '    如果不能正常工作，运行 source ~/.bashrc 以重新加载aliases'
	sleep 1
	exit 0
fi

sleep 0.5
echo '不存在正确软链接，即将创建'
if [[ -e "$TARGET" || -L "$TARGET" ]]; then
	echo 'rm -f 原本的 ~/.bash_aliases'
	rm -f -- "$TARGET"
fi

sleep 1
echo 'ln -s 创建软链接'
ln -s "$SOURCE" "$TARGET"
spinner

sleep 0.5
echo "已创建正确软链接"

sleep 1
echo "    软链接：$TARGET -> 源文件：$SOURCE"

sleep 1
echo '    运行 source ~/.bashrc 以重新加载aliases'
sleep 1
