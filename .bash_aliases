# clash verge
alias clash='export https_proxy=http://127.0.0.1:7897 \
	     http_proxy=http://127.0.0.1:7897 \
	     all_proxy=socks5://127.0.0.1:7897'

# claude code
alias cdsp='claude --dangerously-skip-permissions'

# apt, snap, homebrew, flatpak
gx() {
    sudo apt update &&
    sudo apt upgrade -y &&
    sudo snap refresh &&
    brew update &&
    brew upgrade &&
    tldr --update &&
    if [[ "$(uname -r)" =~ [Mm]icrosoft ]]; then
	echo 'success(wsl)'
	return 0
    fi
    flatpak update -y &&
    echo success
}

# install and remove
alias az='sudo apt install -y ~/下载/*.deb && \
	  rm -f ~/下载/*.deb'

# homebrew
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"

# zoxide
eval "$(zoxide init bash)"

# default terminal editor
export EDITOR=nano
export VISUAL=nano
