#!/usr/bin/env bash
# Build step for dPanel: front-end assets, then the release binary.
# Rust is installed once per Linux user with rustup (~/.cargo, ~/.rustup);
# compiled dependencies stay in Cargo's cache (.cargo/config.toml build-dir),
# so later deploys only rebuild what changed.
set -euo pipefail

export PATH="$HOME/.cargo/bin:$PATH"

if ! command -v rustup >/dev/null 2>&1; then
    echo "Installing the Rust toolchain with rustup"
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs |
        sh -s -- -y --profile minimal --default-toolchain stable --no-modify-path
fi
rustup update stable --no-self-update >/dev/null
rustc --version
cargo --version

npm ci --no-audit --no-fund
npm run build

cargo build --release
ls -lh target/release/laravel-rust-skeleton
