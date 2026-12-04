function pacu --wraps='sudo pacman -Rns' --description 'alias pacu=sudo pacman -Rns'
    sudo pacman -Rns $argv
end
