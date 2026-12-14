#!/usr/bin/env sh

set -e

rustup component add llvm-tools-preview
command -v cargo-llvm-cov >/dev/null || cargo install --locked cargo-llvm-cov

cargo llvm-cov --locked --lcov --output-path lcov.info
find . -name mod.rs -exec rm -f {} \;
grep -E "^SF|^DA:.+,0$" lcov.info | sed s/\,0$//g | awk -F: '{print $2}'
