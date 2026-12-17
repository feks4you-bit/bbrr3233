#!/bin/bash
# Сборка прямо на Mac: ./build_mac.sh   (нужны Xcode Command Line Tools и Rust: https://rustup.rs)
set -e
cd "$(dirname "$0")"
command -v cargo >/dev/null || { echo "Установите Rust: https://rustup.rs"; exit 1; }
cargo build --release --bin avito-bryansk
bash bundle.sh
