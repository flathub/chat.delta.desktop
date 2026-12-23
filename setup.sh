#!/bin/bash
set -e

npm i -g pnpm

cd ..
git clone https://github.com/deltachat/deltachat-desktop.git --depth 10
git clone https://github.com/deltachat/deltachat-core-rust.git --depth 10

python3 -m venv .venv
source .venv/bin/activate
pip install aiohttp toml tomlkit

git clone https://github.com/flatpak/flatpak-builder-tools/ --depth 1
# install into the venv (generate.sh activates it) instead of via pipx: the
# codespace image points pipx at the shared /usr/local/py-utils, which pipx
# refuses to install into
pip install ./flatpak-builder-tools/node