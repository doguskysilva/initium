#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="${DOTFILES_DIR:-$HOME/Developer/dotfiles}"

if [ ! -d "$DOTFILES_DIR" ]; then
  git clone git@github.com:doguskysilva/dotfiles.git "$DOTFILES_DIR"
else
  git -C "$DOTFILES_DIR" pull --ff-only
fi

cd "$DOTFILES_DIR"
stow -t ~ nvim tmux zshrc starship scripts git vim claude ghostty herdr

# codex/.codex/config.toml only ships the baseline policy (approval_policy,
# sandbox_mode, network_access). codex itself writes per-machine state
# (project trust levels, plugins/marketplaces, MCP connector IDs) straight
# into that same file once used, so only stow it while nothing real is
# there yet - re-running this on a machine with an existing config.toml
# must not clobber accumulated state.
if [ ! -e "$HOME/.codex/config.toml" ]; then
  stow -t ~ codex
fi
