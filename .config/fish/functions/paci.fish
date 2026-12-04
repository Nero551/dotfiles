function paci --wraps='sudo pacman -Sy' --description 'alias paci=sudo pacman -Sy'
    sudo pacman -Sy $argv
end
