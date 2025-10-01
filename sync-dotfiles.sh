#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES_DIR="$SCRIPT_DIR"
SYNCIGNORE_FILE="$DOTFILES_DIR/.syncignore"

echo "🔄 Syncing dotfiles to $DOTFILES_DIR"

should_ignore() {
    local path="$1"
    local basename_path="$(basename "$path")"

    # If no .syncignore file exists, don't ignore anything
    if [[ ! -f "$SYNCIGNORE_FILE" ]]; then
        return 1
    fi

    # Read .syncignore line by line
    while IFS= read -r pattern || [[ -n "$pattern" ]]; do
        # Skip empty lines and comments
        [[ -z "$pattern" || "$pattern" =~ ^[[:space:]]*# ]] && continue

        # Remove leading/trailing whitespace
        pattern=$(echo "$pattern" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')

        # Convert gitignore-style pattern to glob pattern
        # Check if pattern matches the full path or just the basename
        if [[ "$path" == *"$pattern"* ]] || [[ "$basename_path" == $pattern ]]; then
            return 0
        fi
    done < "$SYNCIGNORE_FILE"

    return 1
}

create_directories() {
    echo "📁 Creating directory structure..."
    mkdir -p "$DOTFILES_DIR"/{neovim,tmux,ghostty,git,shell,fish,zsh}
}

sanitize_file() {
    local source="$1"
    local dest="$2"

    if [[ ! -f "$source" ]]; then
        echo "⚠️  Warning: $source not found, skipping..."
        return
    fi

    # Check if file should be ignored
    if should_ignore "$source"; then
        echo "⏭️  Ignoring $(basename "$source") (matched .syncignore)"
        return
    fi

    echo "🔍 Sanitizing and copying $(basename "$source")..."

    # Copy file and remove sensitive patterns
    sed -E \
        -e 's/(api[_-]?key[[:space:]]*[:=][[:space:]]*)[^[:space:]#]+/\1<REDACTED>/gi' \
        -e 's/(token[[:space:]]*[:=][[:space:]]*)[^[:space:]#]+/\1<REDACTED>/gi' \
        -e 's/(password[[:space:]]*[:=][[:space:]]*)[^[:space:]#]+/\1<REDACTED>/gi' \
        -e 's/(secret[[:space:]]*[:=][[:space:]]*)[^[:space:]#]+/\1<REDACTED>/gi' \
        -e 's/([a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})/user@example.com/g' \
        "$source" > "$dest"
}

sync_neovim() {
    echo "🚀 Syncing Neovim config..."

    local nvim_config_dir=""
    if [[ -d "$HOME/.config/nvim" ]]; then
        nvim_config_dir="$HOME/.config/nvim"
    elif [[ -d "$HOME/.vim" ]]; then
        nvim_config_dir="$HOME/.vim"
    else
        echo "⚠️  Neovim config directory not found"
        return
    fi

    # Copy main config files
    for file in init.lua init.vim vimrc; do
        if [[ -f "$nvim_config_dir/$file" ]]; then
            sanitize_file "$nvim_config_dir/$file" "$DOTFILES_DIR/neovim/$file"
        fi
    done

    # Copy lua directory if it exists
    if [[ -d "$nvim_config_dir/lua" ]]; then
        echo "📁 Copying lua directory..."
        cp -r "$nvim_config_dir/lua" "$DOTFILES_DIR/neovim/"
    fi

    # Copy after directory if it exists
    if [[ -d "$nvim_config_dir/after" ]]; then
        echo "📁 Copying after directory..."
        cp -r "$nvim_config_dir/after" "$DOTFILES_DIR/neovim/"
    fi
}

sync_tmux() {
    echo "🖥️  Syncing tmux config..."

    for file in .tmux.conf .tmux.conf.local; do
        if [[ -f "$HOME/$file" ]]; then
            sanitize_file "$HOME/$file" "$DOTFILES_DIR/tmux/${file#.}"
        fi
    done
}

sync_ghostty() {
    echo "👻 Syncing Ghostty config..."

    # Try macOS location first, then Linux/XDG location
    local ghostty_config=""
    if [[ -f "$HOME/Library/Application Support/com.mitchellh.ghostty/config" ]]; then
        ghostty_config="$HOME/Library/Application Support/com.mitchellh.ghostty/config"
    elif [[ -f "$HOME/.config/ghostty/config" ]]; then
        ghostty_config="$HOME/.config/ghostty/config"
    fi

    if [[ -n "$ghostty_config" ]]; then
        sanitize_file "$ghostty_config" "$DOTFILES_DIR/ghostty/config"
    else
        echo "⚠️  Ghostty config not found"
    fi
}

sync_git() {
    echo "📝 Syncing Git config..."

    if [[ -f "$HOME/.gitconfig" ]]; then
        sanitize_file "$HOME/.gitconfig" "$DOTFILES_DIR/git/gitconfig"
    fi

    if [[ -f "$HOME/.gitignore_global" ]]; then
        sanitize_file "$HOME/.gitignore_global" "$DOTFILES_DIR/git/gitignore_global"
    fi
}

sync_shell() {
    echo "🐚 Syncing shell configs..."

    for file in .bashrc .bash_profile .zshrc .zprofile .profile; do
        if [[ -f "$HOME/$file" ]]; then
            sanitize_file "$HOME/$file" "$DOTFILES_DIR/shell/${file#.}"
        fi
    done
}

sync_fish() {
    echo "🐟 Syncing Fish shell config..."

    local fish_config_dir="$HOME/.config/fish"
    if [[ -d "$fish_config_dir" ]]; then
        # Copy main config file
        if [[ -f "$fish_config_dir/config.fish" ]]; then
            sanitize_file "$fish_config_dir/config.fish" "$DOTFILES_DIR/fish/config.fish"
        fi

        # Copy functions directory
        if [[ -d "$fish_config_dir/functions" ]]; then
            echo "📁 Copying fish functions..."
            mkdir -p "$DOTFILES_DIR/fish/functions"
            cp -r "$fish_config_dir/functions/"* "$DOTFILES_DIR/fish/functions/" 2>/dev/null || true
        fi

        # Copy conf.d directory
        if [[ -d "$fish_config_dir/conf.d" ]]; then
            echo "📁 Copying fish conf.d..."
            mkdir -p "$DOTFILES_DIR/fish/conf.d"
            cp -r "$fish_config_dir/conf.d/"* "$DOTFILES_DIR/fish/conf.d/" 2>/dev/null || true
        fi
    else
        echo "⚠️  Fish config directory not found at $fish_config_dir"
    fi
}

sync_zsh() {
    echo "⚡ Syncing Zsh config..."

    # Copy main zsh config files
    for file in .zshrc .zprofile .zshenv .zlogin .zlogout; do
        if [[ -f "$HOME/$file" ]]; then
            sanitize_file "$HOME/$file" "$DOTFILES_DIR/zsh/${file#.}"
        fi
    done

    # Copy custom zsh directory if it exists
    if [[ -d "$HOME/.zsh" ]]; then
        echo "📁 Copying .zsh directory..."
        mkdir -p "$DOTFILES_DIR/zsh/.zsh"
        cp -r "$HOME/.zsh/"* "$DOTFILES_DIR/zsh/.zsh/" 2>/dev/null || true
    fi

    # Copy oh-my-zsh custom directory if it exists
    if [[ -d "$HOME/.oh-my-zsh/custom" ]]; then
        echo "📁 Copying oh-my-zsh custom directory..."
        mkdir -p "$DOTFILES_DIR/zsh/oh-my-zsh-custom"
        cp -r "$HOME/.oh-my-zsh/custom/"* "$DOTFILES_DIR/zsh/oh-my-zsh-custom/" 2>/dev/null || true
    fi
}

create_install_script() {
    echo "📜 Creating install script..."
    cat > "$DOTFILES_DIR/install.sh" << 'EOF'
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
EOF

    chmod +x "$DOTFILES_DIR/install.sh"
}

main() {
    create_directories
    sync_neovim
    sync_tmux
    sync_ghostty
    sync_git
    sync_shell
    sync_fish
    sync_zsh
    create_install_script

    echo ""
    echo "✅ Dotfiles sync complete!"
    echo "📁 Files are organized in: $DOTFILES_DIR"
    echo "🚀 Run ./install.sh on a new system to restore configs"
    echo "⚠️  Remember to review files for any remaining sensitive data before pushing to remote"
}

main "$@"