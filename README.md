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

Install Rex separately, then run `make install-rex` to link `~/.config/rex/init.lua` to `rex/.config/rex/init.lua` in this repository. The installer replaces the existing config file; back it up first if needed. Rex itself is not installed by this Makefile.

Edit the repository file to change bindings, then choose Reload Config in Rex. `Ctrl+Space` is the prefix: `f` opens the session picker, `c` clears the terminal, `s` splits right, and `Shift+s` splits down. `l` sends Ctrl+L; pressing Ctrl+Space twice sends the prefix to the terminal. Cmd+K keeps Rex’s default session picker.

`Ctrl+Space` followed by `$` (`Shift+4` on a US layout) renames the session. `Ctrl+Space` followed by `,` renames the current tab.

`Cmd+Q` closes the current tab, including its panes, instead of quitting Rex.

`Cmd+S` toggles the tab bar between shown and hidden on the local Mac. It reads Rex's saved toolbar visibility and applies the change through the Rex client action; it does not change the tab layout.

`Ctrl+h/j/k/l` navigates left/down/up/right through Neovim splits, then Rex panes at the editor's edge. Rex passes these keys through to Neovim and tmux; Neovim's navigation configuration handles the handoff. `Ctrl+Space` followed by `l` still sends Ctrl+L to the terminal. If Rex is installed outside `/Applications` and its CLI is not on PATH, set `REX_BIN` to its executable.

With the Neovim and zsh configs installed, Neovim tracks one session per Rex pane. When Rex restores a pane after a reboot, zsh reopens Neovim with its saved files, tabs, and splits. Start Neovim with this config at least once to create the snapshot. A normal Neovim quit clears it, and unsaved edits require Neovim's usual swap recovery.

`scripts/restore-rex-appearance.sh` applies the saved appearance through Rex's CLI, including JetBrains Mono at 13 pt, font rendering, colors, cursor, padding, panes, tabs, and imported TokyoNight themes. The theme files live in `rex/.config/rex/themes`.

On another Mac, run `make install-rex`, open Rex, enable Remote Control under Settings > Rex Server, and run `sh scripts/restore-rex-appearance.sh` from this repository. Changes apply live. The `rex` CLI must be on PATH; otherwise set `REX_BIN` to its executable. Set `REX_CLIENT` to a client label or ID when several Rex apps are connected.

`rex/.config/rex/appearance.plist` retains the complete appearance snapshot as a backup; the script does not read or write macOS preferences directly. Sidebar position, sidebar visibility, and tab icon tint have no equivalent explicit setter in the installed CLI and must be restored in the GUI. The script uses explicit values rather than toggles, so rerunning it preserves the intended settings.

## Uninstalling

Remove symlinks for a specific package:

```sh
make uninstall-nvim
```

Or remove all symlinks:

```sh
make uninstall
```
