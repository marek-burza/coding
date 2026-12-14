#!/usr/bin/env sh

set -e

rustup component add clippy rustfmt
command -v cargo-machete >/dev/null || cargo install --locked cargo-machete

cargo clippy --locked
cargo fmt --all -- --check
cargo machete
find . -name mod.rs -exec rm -f {} \;
