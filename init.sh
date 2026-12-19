#! /bin/sh

set -e

DOTSOURCE="Mossop/dotfiles"
export DOTFILES="$HOME/.dotfiles"

eval "$(curl -fsSL https://raw.githubusercontent.com/$DOTSOURCE/refs/heads/main/scripts/install)"

export MISE_CONFIG_DIR="$DOTFILES/shared/mise"
export MISE_DOTFILES_ROOT="$DOTFILES/home"
exec "$MISE" --cd $HOME run dotfiles:update
