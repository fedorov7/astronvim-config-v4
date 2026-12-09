# AstroNvim systems development configuration

AstroNvim 6 configuration for C/C++, Rust, Python, Lua, firmware, and DevOps.
The tracked plugin lockfile requires Neovim 0.12+ (tested with 0.12.7),
Git, a C compiler, and Tree-sitter CLI.
Mason manages language servers, formatters and debug adapters; install Rust's
`rust-analyzer` with `rustup component add rust-analyzer`.

## Installation and updates

Clone into `~/.config/nvim` on a fresh machine (back up an existing configuration
and data first). Start Neovim to install plugins. This repository tracks
`lazy-lock.json`; run `:Lazy restore` to restore its revisions. For deliberate
updates, run `:Lazy sync`, restart Neovim, and repeat if AstroNvim updates its
plugin pins. Review and commit the resulting lockfile after validation.

Use `:Mason` and `:checkhealth` to inspect language tools and parsers. Keep
project-specific compiler flags in `compile_commands.json`/`.clangd` and
select the Python environment with `<Space>lv`. Formatting remains explicit.

## Development workflow

| Key / command | Purpose |
| --- | --- |
| `<Space>Mr` | Run a discovered project task (Make, Cargo, Just, etc.) |
| `<Space>Mt` | Toggle the task list and inspect output |
| `<Space>Mc` | Run a shell command manually |
| `<Space>Ma` | Select an action for a task |
| `<Space>af` | Generate documentation for the current function |
| `<Space>a<Enter>` | Generate documentation for the current syntax node |
| `<Tab>` | Open/close Oil file browser |
| `<Space>lv` | Select Python virtual environment |
| `<Space>Tt` / `<Space>T<Enter>` | Run nearest test / toggle test summary |
| `<F4>` (C/C++) | Run KSS macro replacement |

The YAML pack adds schema-aware completion and diagnostics for configuration
files, including GitHub Actions and other SchemaStore-supported formats.
Existing Neo-tree, Snacks Picker, Trouble, Quicker, Neotest, and Rust tooling
remain available. Task and annotation plugins load on demand.

## Validation

Run `bash tests/validate_config.sh` for syntax and basic configuration checks.
After plugins and Mason tools are installed, run the functional smoke test
from this repository (use an isolated XDG environment for CI):

```sh
nvim --headless '+lua vim.api.nvim_create_autocmd("VimEnter", { once = true, callback = function() vim.schedule(function() dofile("tests/workflow_smoke.lua") end) end })'
```

This checks task completion, generated documentation, and YAML LSP attachment
with schemas. Use `:checkhealth` when diagnosing optional providers or tools.

## Upstream references

- [AstroNvim releases](https://github.com/AstroNvim/AstroNvim/releases)
- [Overseer](https://github.com/stevearc/overseer.nvim)
- [Neogen](https://github.com/danymat/neogen)
- [AstroCommunity language packs](https://github.com/AstroNvim/astrocommunity/tree/main/lua/astrocommunity/pack)
