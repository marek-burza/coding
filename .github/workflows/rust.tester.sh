#!/usr/bin/env sh

set -e

rustup component add llvm-tools-preview
command -v cargo-llvm-cov >/dev/null || cargo install --locked cargo-llvm-cov

cargo llvm-cov --locked --lcov --output-path lcov.info
cargo llvm-cov report --summary-only --show-missing-lines
find . -name mod.rs -exec rm -f {} \;
