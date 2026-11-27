# dotfiles

Personal configuration files for the tools I use every day, managed with GNU Stow.

## Packages

- `agents`
- `aerospace`
- `claude`
- `codex`
- `ghostty`
- `nvim`
- `rex`
- `zsh`

## Requirements

- [Homebrew](https://brew.sh) — currently the only supported package manager, but support for others may be added in the future. Works on both macOS and Linux.

## Dependencies

- `stow`
- `zmx`

## Additional software

JetBrains Mono is shared by Ghostty and Rex and installed through the common Homebrew cask dependencies. To install it separately, run `brew install --cask font-jetbrains-mono`.

## Installation

Clone the repo and `cd` into it:

```sh
git clone <repo-url>
cd dotfiles
```

The installer will automatically install all dependencies via Homebrew.

Install a specific package:

```sh
make install-nvim
make install-ghostty
make install-rex
make install-aerospace
make install-agents
make install-claude
make install-codex
make install-zsh
```

Or install everything at once:

```sh
make install
```

You will be prompted for confirmation before any changes are made. Existing files at the target paths will be removed and replaced with symlinks.

Personal skills live in `agents/.agents/skills`. The `agents` package installs them to `~/.agents/skills`; the `codex` and `claude` packages link individual skills into `~/.codex/skills` and `~/.claude/skills`. Installing either package also installs `agents`. Claude's former `/commit` and `/pr` commands are replaced by the shared skills.

The `codex` package includes portable preferences and global instructions. Credentials, sessions, project trust records, and machine-specific MCP, plugin, and hook settings are excluded. Back up `~/.codex/config.toml` before installing if you want to retain those local settings.

## Rex

> **Temporary:** Rex is in beta and can't be installed with Homebrew yet. Install the app manually before running `make install-rex`.

`make install-rex` (also part of `make install`) links `~/.config/rex/init.lua`, reloads the Rex config, and applies the saved appearance with `scripts/restore-rex-appearance.sh`. Enable Remote Control under Settings > Rex Server first; otherwise the last step is skipped and the command can be rerun later. If the `rex` CLI isn't on PATH, set `REX_BIN`; set `REX_CLIENT` when several Rex apps are connected. Sidebar position, sidebar visibility, and tab icon tint must be set in the GUI.

Key bindings live in `rex/.config/rex/init.lua`. With the Neovim and zsh configs installed, Neovim sessions are restored per Rex pane after a reboot.

## Uninstalling

Remove symlinks for a specific package:

```sh
make uninstall-nvim
```

Or remove all symlinks:

```sh
make uninstall
```
