#! /bin/sh

set -e

DOTSOURCE="Mossop/dotfiles"
export DOTFILES="$HOME/.dotfiles"

eval "$(curl -fsSL https://raw.githubusercontent.com/$DOTSOURCE/refs/heads/main/scripts/install)"

. $DOTFILES/cloud/install
