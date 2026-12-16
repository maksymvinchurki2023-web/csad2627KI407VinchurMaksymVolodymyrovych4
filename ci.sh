#!/usr/bin/env bash
set -euo pipefail

cargo build --release --locked
cargo test --release --locked

mkdir -p dist
cp target/release/hello dist/hello
