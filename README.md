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

Install Rex separately, then run `make install-rex` to link `~/.config/rex/init.lua` to `rex/.config/rex/init.lua` in this repository. The installer replaces the existing config file; back it up first if needed. Rex itself is not installed by this Makefile.

Edit the repository file to change bindings, then choose Reload Config in Rex. `Ctrl+Space` is the prefix: `f` opens the session picker, `c` clears the terminal, `s` splits right, and `Shift+s` splits down. `l` sends Ctrl+L; pressing Ctrl+Space twice sends the prefix to the terminal. Cmd+K keeps Rex’s default session picker.

## Uninstalling

Remove symlinks for a specific package:

```sh
make uninstall-nvim
```

Or remove all symlinks:

```sh
make uninstall
```
