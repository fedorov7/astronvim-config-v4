#!/usr/bin/env bash
set -euo pipefail

config_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

grep -Fq '{ import = "astrocommunity.pack.rust" }' "$config_root/lua/community.lua"
! grep -Fxq 'lazy-lock.json' "$config_root/.gitignore"
test -s "$config_root/lazy-lock.json"
grep -Fq '"rustaceanvim":' "$config_root/lazy-lock.json"

runtime_dir="$(mktemp -d)"
XDG_RUNTIME_DIR="$runtime_dir" NVIM_LOG_FILE=/tmp/astronvim-config-nvim.log nvim --clean -u NONE --headless \
  '+lua for _, f in ipairs(vim.fn.globpath("'"$config_root"'", "**/*.lua", false, true)) do assert(loadfile(f), f) end; assert(loadfile("'"$config_root"'/init.lua"))' \
  '+qa'
