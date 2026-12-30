# initium

Personal bootstrap for setting up a fresh Linux machine with a full dev
environment and the GNOME desktop. The goal: start from a clean install and
end up with the same setup every time, whatever the distro.

## Status

| OS      | Status      |
|---------|-------------|
| Ubuntu  | In progress |
| Fedora  | Planned     |
| Arch    | Planned     |

All three target GNOME as the desktop. Fedora and Arch are not implemented
yet: their scripts exit with an error.

## Layout

| Script         | What it does                                                         |
|----------------|----------------------------------------------------------------------|
| `install.sh`   | Entry point. Detects the OS from `/etc/os-release` and runs the right OS script first. |
| `apt.sh`       | Ubuntu/Debian: system packages, third-party apt repos (VS Code, gh, Chrome, 1Password), GNOME tools. |
| `fedora.sh`    | Fedora equivalent of `apt.sh`. Not implemented yet.                  |
| `arch.sh`      | Arch equivalent of `apt.sh`. Not implemented yet.                    |
| `dotfiles.sh`  | Clones the [dotfiles](https://github.com/doguskysilva/dotfiles) repo and applies it with GNU Stow. |
| `dev.sh`       | Oh My Zsh, mise with language runtimes, the Laravel installer, Podman socket, lazydocker, herdr, Leiningen, Neovim plugins and LSP servers. |
| `ia.sh`        | AI coding CLIs: Claude Code, Codex, OpenCode, GitHub Copilot CLI.     |
| `fonts.sh`     | Nerd Fonts (JetBrainsMono, FiraCode) and JetBrains Mono, from pinned GitHub releases. |
| `gnome.sh`     | Adds the Flathub remote and installs Podman Desktop from it.          |

## Usage

```bash
./install.sh
```

This runs the OS script, then `dotfiles.sh`, `dev.sh`, `ia.sh`, `fonts.sh`
and `gnome.sh`, in that order. The scripts are meant to be safe to re-run on
a machine that's already set up.

Before you run it:

- **sudo.** `apt.sh` and `dev.sh` install system packages and change your
  login shell with `sudo`, so expect password prompts.
- **`curl | sh` installers.** Oh My Zsh, mise, uv, herdr, Claude Code and
  OpenCode are installed by piping their install scripts into a shell. Read
  them first if you don't trust the sources.
- **Private dotfiles repo.** `dotfiles.sh` clones
  `git@github.com:doguskysilva/dotfiles.git` over SSH. You need an SSH key
  that has access to that private repo, or the run fails at that step.
- **It changes your system.** The scripts add third-party apt repos, write
  to `/etc`, and modify your home directory.

## Docs

- [Decisions](docs/decisions.md): why things are set up the way they are.
- [GNOME keyboard shortcuts](docs/gnome-shortcuts.md)

## About the name

*initium* is Latin for "beginning".
