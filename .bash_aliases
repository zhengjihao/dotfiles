# claude code

alias cdsp='claude --dangerously-skip-permissions'

# apt, snap, homebrew, flatpak

alias gx='sudo apt update && \
	sudo apt upgrade -y && \
	sudo snap refresh && \
	brew update && \
	brew upgrade && \
	tldr --update && \
	flatpak update && \
	echo success!'

# install and remove

alias az='sudo apt install -y ~/下载/*.deb && \
	rm -f ~/下载/*.deb'

# homebrew
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"

# zoxide
eval "$(zoxide init bash)"

# default terminal editor
export EDITOR=vim
export VISUAL=vim
