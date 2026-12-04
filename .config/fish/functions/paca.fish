function paca --wraps='sudo pacman -Syu' --description 'alias paca=sudo pacman -Syu'
    sudo pacman -Syu $argv
end
