#!/usr/bin/env bash
# Idempotent bootstrap for the bilibili-manga-watermark-remover Tauri app.
# Safe to run repeatedly: every step converges to the same state.
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

# ---------------------------------------------------------------------------
# 1. System libraries required to build the Tauri (WebKitGTK) desktop app on
#    Linux. This mirrors the project's own CI (.github/workflows/publish.yml).
# ---------------------------------------------------------------------------
sudo apt-get update
sudo apt-get install -y --no-install-recommends \
  libwebkit2gtk-4.1-dev \
  libappindicator3-dev \
  librsvg2-dev \
  patchelf \
  build-essential \
  curl \
  wget \
  file \
  libssl-dev \
  libgtk-3-dev

# ---------------------------------------------------------------------------
# 2. Rust toolchain. Transitive crates (e.g. zeroize >= 1.9) require the Rust
#    2024 edition, which is only available on stable >= 1.85. The CI uses
#    dtolnay/rust-toolchain@stable, so pin the environment to latest stable.
# ---------------------------------------------------------------------------
rustup update stable
rustup default stable

# ---------------------------------------------------------------------------
# 3. Frontend dependencies. pnpm is pinned via package.json "packageManager".
# ---------------------------------------------------------------------------
pnpm install --frozen-lockfile
