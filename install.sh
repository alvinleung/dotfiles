#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🏠 Installing dotfiles from $SCRIPT_DIR"

install_neovim() {
    echo "🚀 Installing Neovim config..."
    mkdir -p "$HOME/.config/nvim"

    if [[ -f "$SCRIPT_DIR/neovim/init.lua" ]]; then
        cp "$SCRIPT_DIR/neovim/init.lua" "$HOME/.config/nvim/"
    fi

    if [[ -f "$SCRIPT_DIR/neovim/init.vim" ]]; then
        cp "$SCRIPT_DIR/neovim/init.vim" "$HOME/.config/nvim/"
    fi

    if [[ -d "$SCRIPT_DIR/neovim/lua" ]]; then
        cp -r "$SCRIPT_DIR/neovim/lua" "$HOME/.config/nvim/"
    fi

    if [[ -d "$SCRIPT_DIR/neovim/after" ]]; then
        cp -r "$SCRIPT_DIR/neovim/after" "$HOME/.config/nvim/"
    fi
}

install_tmux() {
    echo "🖥️  Installing tmux config..."

    if [[ -f "$SCRIPT_DIR/tmux/tmux.conf" ]]; then
        cp "$SCRIPT_DIR/tmux/tmux.conf" "$HOME/.tmux.conf"
    fi
}

install_ghostty() {
    echo "👻 Installing Ghostty config..."
    mkdir -p "$HOME/.config/ghostty"

    if [[ -f "$SCRIPT_DIR/ghostty/config" ]]; then
        cp "$SCRIPT_DIR/ghostty/config" "$HOME/.config/ghostty/"
    fi
}

install_git() {
    echo "📝 Installing Git config..."

    if [[ -f "$SCRIPT_DIR/git/gitconfig" ]]; then
        cp "$SCRIPT_DIR/git/gitconfig" "$HOME/.gitconfig"
        echo "⚠️  Remember to update your Git user details in ~/.gitconfig"
    fi

    if [[ -f "$SCRIPT_DIR/git/gitignore_global" ]]; then
        cp "$SCRIPT_DIR/git/gitignore_global" "$HOME/.gitignore_global"
    fi
}

install_shell() {
    echo "🐚 Installing shell configs..."

    for file in bashrc bash_profile zshrc zprofile profile; do
        if [[ -f "$SCRIPT_DIR/shell/$file" ]]; then
            cp "$SCRIPT_DIR/shell/$file" "$HOME/.$file"
        fi
    done
}

install_fish() {
    echo "🐟 Installing Fish shell config..."
    mkdir -p "$HOME/.config/fish"

    if [[ -f "$SCRIPT_DIR/fish/config.fish" ]]; then
        cp "$SCRIPT_DIR/fish/config.fish" "$HOME/.config/fish/"
    fi

    if [[ -d "$SCRIPT_DIR/fish/functions" ]]; then
        cp -r "$SCRIPT_DIR/fish/functions" "$HOME/.config/fish/"
    fi

    if [[ -d "$SCRIPT_DIR/fish/conf.d" ]]; then
        cp -r "$SCRIPT_DIR/fish/conf.d" "$HOME/.config/fish/"
    fi
}

install_zsh() {
    echo "⚡ Installing Zsh config..."

    for file in zshrc zprofile zshenv zlogin zlogout; do
        if [[ -f "$SCRIPT_DIR/zsh/$file" ]]; then
            cp "$SCRIPT_DIR/zsh/$file" "$HOME/.$file"
        fi
    done

    if [[ -d "$SCRIPT_DIR/zsh/.zsh" ]]; then
        cp -r "$SCRIPT_DIR/zsh/.zsh" "$HOME/"
    fi

    if [[ -d "$SCRIPT_DIR/zsh/oh-my-zsh-custom" ]]; then
        mkdir -p "$HOME/.oh-my-zsh/custom"
        cp -r "$SCRIPT_DIR/zsh/oh-my-zsh-custom/"* "$HOME/.oh-my-zsh/custom/"
    fi
}

echo "Choose what to install:"
echo "1) All"
echo "2) Neovim"
echo "3) tmux"
echo "4) Ghostty"
echo "5) Git"
echo "6) Shell"
echo "7) Fish"
echo "8) Zsh"

read -p "Enter choice (1-8): " choice

case $choice in
    1) install_neovim; install_tmux; install_ghostty; install_git; install_shell; install_fish; install_zsh ;;
    2) install_neovim ;;
    3) install_tmux ;;
    4) install_ghostty ;;
    5) install_git ;;
    6) install_shell ;;
    7) install_fish ;;
    8) install_zsh ;;
    *) echo "Invalid choice" ;;
esac

echo "✅ Installation complete!"
