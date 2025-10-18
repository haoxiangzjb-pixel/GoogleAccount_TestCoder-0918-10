#!/bin/bash

# Проверяем, установлен ли Rust
if ! command -v rustc &> /dev/null; then
    echo "Rust не установлен. Пожалуйста, установите Rust перед запуском этого скрипта."
    echo "Установка Rust: curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh"
    exit 1
fi

# Проверяем, установлен ли Cargo
if ! command -v cargo &> /dev/null; then
    echo "Cargo не установлен. Пожалуйста, установите Cargo (входит в состав Rust)."
    exit 1
fi

echo "Запуск проекта Rust User..."
cd "$(dirname "$0")"
cargo run