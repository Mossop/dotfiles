#! /bin/sh

set -e

DOTSOURCE="Mossop/dotfiles"
export DOTFILES="$HOME/.dotfiles"

eval "$(curl -fsSL https://raw.githubusercontent.com/$DOTSOURCE/refs/heads/main/scripts/install)"

mkdir -p ~/.claude
cp $DOTFILES/home/.claude/CLAUDE.md ~/.claude

echo "eval \"\$($MISE activate bash --shims)\"" >> ~/.bashrc
echo ". $DOTFILES/scripts/cloud_startup" >> ~/.bashrc
