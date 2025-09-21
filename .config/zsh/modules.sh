# Welcome to the ZSH Module Manager
#

create_zsh_module() {
    local module="$1"
    local module_path="$ZSH_CONFIG_DIR/$module.zsh"

    if [[ -f "$module_path" ]]; then
        echo "Module $module already exists"
        return 1
    fi

    echo "# ~/.config/zsh/$module.zsh" > "$module_path"
    echo "# Module: $module" >> "$module_path"
    echo "" >> "$module_path"
    echo "Created module: $module_path"
}

load_zsh_module() {
    local module="$1"
    local module_path="$ZSH_CONFIG_DIR/$module.zsh"

    if [[ -f "$module_path" ]]; then
        source "$module_path"
        echo "Loaded module: $module" >&2
    else
        echo "Module not found: $module_path" >&2
    fi
}

list_zsh_modules() {
    echo "Available zsh modules:"
    ls -1 "$ZSH_CONFIG_DIR"/*.sh 2>/dev/null | sed 's|.*/||; s|\.sh$||' | sort
}

edit_zsh_module() {
    local module="$1"
    if [[ -z "$module" ]]; then
        echo "Use: edit_zsh_module <module_name>"
        return 1
    fi

    local module_path="$ZSH_CONFIG_DIR/$module.zsh"
    ${EDITOR:-nano} "$module_path"
}

reload_zsh() {
    exec zsh
}
