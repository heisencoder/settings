# Heisencoder's Linux Settings

This repo contains Matt Ball's personal Linux configuration,
with the goal of making it easier to set up a new account on a new computer.

You are welcome to use these settings for yourself, but beware!
Some of these changes are generally useful to anyone, but other changes are very specific to my local development environment.

These settings assume Ubuntu 26.04 LTS or a compatible Linux distribution, with a Wayland desktop.

## Contents

| Path | Purpose | Linked to |
| --- | --- | --- |
| `bashrc`, `profile`, `inputrc` | Bash and readline | `~/.bashrc`, `~/.profile`, `~/.inputrc` |
| `tmux.conf`, `vimrc` | tmux and Vim | `~/.tmux.conf`, `~/.vimrc` |
| `hypr`, `waybar`, `mako`, `fuzzel` | Hyprland desktop: compositor, idle and lock, status bar, notifications, launcher | `~/.config/` |
| `sway` | Sway window manager | `~/.config/sway` |
| `alacritty`, `terminator` | Terminal emulators | `~/.config/` |
| `bin` | Helper scripts: `ddo`, `ggo`, `vv` | `~/bin/` |
| `claude` | Global instructions for Claude Code | `~/.claude/CLAUDE.md` |
| `githooks` | Global git hooks | Not linked. See [Git Settings](#git-settings). |
| `KeyBindings` | macOS key bindings | Not linked. See `KeyBindings/README.md`. |

## Installation

1. Clone the repo into your home directory.  It should appear as a subdirectory named `settings`.

```shell
cd ~
git clone https://github.com/heisencoder/settings.git
```

2. Install the settings

Beware!  This will add a lot of symlinks to your home directory!

```shell
cd settings
./install.sh
```

`install.sh` never overwrites anything.
Look for messages about particular files already existing.  Delete these files
(after you've confirmed that there aren't important changes you want to save) and rerun `install.sh`.

Rerun `install.sh` after pulling changes too.  It links anything new,
and it removes links to files that have since been deleted from this repo.

### Git Settings

Update git to point to the githooks directory:

```shell
git config --global core.hooksPath ~/settings/githooks
```

The `pre-commit` hook blocks commits made directly to `main` in every repo except this one.

## Shell Prompt

The prompt shows the last exit status, `user@host`, the current directory, the day and time,
the git branch and status, and how long the last command took.

The user name and the host name each have their own color,
to show at a glance which account and which machine a terminal belongs to:

| User | Color |
| --- | --- |
| `matt` | Yellow |
| `agent` | Magenta |
| Anyone else | Red |

| Host | Color |
| --- | --- |
| `heisenbook` | Cyan |
| `aragorn` | Orange |
| `virtbox` | Blue |
| `rasp5` | Pink |
| Any other | Red |

A green `user@host` is the stock Ubuntu prompt, which means that this account isn't using these settings yet.
Red means that the user or host is missing from the lists above.
To add one, add a line to the matching `case` statement near the end of `bashrc`.

## Development

New configuration goes into the `main` branch, but baseline configuration files go into the `baseline` branch.

When adding new configuration that depends on a boilerplate file, the process is to first check-in this file to the `baseline`
branch and then merge the baseline branch into `main`.

When upgrading the baseline environment (e.g., when upgrading to a new Ubuntu version or a new version of a dependency like Hyprland),
regenerate a new template file and check that into `baseline` and then merge that into `main`.
In this way, new changes can more easily get included via a 3-way merge.

`bashrc` and `profile` contain the unmodified file from `/etc/skel`, followed by a "Start of Matt's customizations" marker.
Add changes below the marker instead of editing the stock part, so that the next baseline merges without conflicts.

## Bash History

The history is kept in `~/.bash_history_full` instead of the default `~/.bash_history`.
Bash truncates its history file the moment `HISTFILESIZE` is assigned, and a bash that doesn't read `~/.bashrc`
(`bash --norc`, or `sh` where `sh` is bash) uses the default of 500 lines.
With a separate file, those shells and the stock `HISTFILESIZE=2000` can only truncate `~/.bash_history`, which is no longer used.

The first shell to start with these settings copies the existing `~/.bash_history` to `~/.bash_history_full`.
That copy is at the very top of `bashrc`, because it has to happen before the stock part runs.
