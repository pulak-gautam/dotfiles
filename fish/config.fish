if status is-interactive
    set -U fish_greeting ""

    fish_add_path ~/.local/bin
    fish_add_path ~/.cargo/bin
    fish_add_path ~/.ghcup/bin
	fish_add_path ~/.fzf/bin


	zoxide init fish | source
	fzf --fish | source

    alias bat="batcat"
    alias v="nvim"
    alias vi="nvim"
	alias cd="z"
end

set -gx NVM_DIR "$HOME/.nvm"
