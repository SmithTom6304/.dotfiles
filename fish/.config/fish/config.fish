if status is-interactive
    # Commands to run in interactive sessions can go here
end

zoxide init fish | source
oh-my-posh init fish --config 'gruvbox' | source
fzf --fish | source

