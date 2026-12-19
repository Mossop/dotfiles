#! /bin/sh

set -e

DOTSOURCE="Mossop/dotfiles"
export DOTFILES="$HOME/.dotfiles"

eval "$(curl -fsSL https://raw.githubusercontent.com/$DOTSOURCE/refs/heads/main/scripts/install)"

mkdir -p ~/.claude
cp $DOTFILES/home/.claude/CLAUDE.md ~/.claude
cp $DOTFILES/cloud/.claude/settings.json ~/.claude
