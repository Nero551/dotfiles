function paci --wraps='sudo pacman -Syu' --description 'alias paci=sudo pacman -Syu'
    sudo pacman -Syu $argv
end
