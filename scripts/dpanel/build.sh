#!/usr/bin/env bash
# Build step for dPanel: front-end assets, then the release binary.
# Rust and Node.js come from dPanel's runtime modules (rust, nodejs), which dPanel puts on PATH for the build.
# Compiled dependencies stay in Cargo's cache (.cargo/config.toml build-dir under ~/.cargo), so later deploys
# only rebuild what changed.
set -euo pipefail

if ! command -v cargo >/dev/null 2>&1; then
    echo "cargo not found: add the Rust runtime to this application in dPanel (module: rust)" >&2
    exit 1
fi
rustc --version
cargo --version

npm ci --no-audit --no-fund
npm run build

cargo build --release
ls -lh target/release/laravel-rust-skeleton
