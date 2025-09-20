# Создать новый модуль
create_zsh_module() {
    local module="$1"
    local module_path="$ZSH_CONFIG_DIR/$module.zsh"

    if [[ -f "$module_path" ]]; then
        echo "Модуль $module уже существует"
        return 1
    fi

    echo "# ~/.config/zsh/$module.zsh" > "$module_path"
    echo "# Модуль: $module" >> "$module_path"
    echo "" >> "$module_path"
    echo "Создан модуль: $module_path"
}

# Функция для загрузки модулей
load_zsh_module() {
    local module="$1"
    local module_path="$ZSH_CONFIG_DIR/$module.zsh"

    if [[ -f "$module_path" ]]; then
        source "$module_path"
        echo "Загружен модуль: $module" >&2
    else
        echo "Модуль не найден: $module_path" >&2
    fi
}

# Показать все доступные модули
list_zsh_modules() {
    echo "Доступные модули zsh:"
    ls -1 "$ZSH_CONFIG_DIR"/*.zsh 2>/dev/null | sed 's|.*/||; s|\.zsh$||' | sort
}

# Редактировать модуль
edit_zsh_module() {
    local module="$1"
    if [[ -z "$module" ]]; then
        echo "Использование: edit_zsh_module <имя_модуля>"
        return 1
    fi

    local module_path="$ZSH_CONFIG_DIR/$module.zsh"
    ${EDITOR:-nano} "$module_path"
}

# Перезагрузить конфигурацию zsh
reload_zsh() {
    exec zsh
}
