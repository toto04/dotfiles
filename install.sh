#!/bin/bash
git clone https://github.com/toto04/dotfiles ~/.dotfiles

DOTFILES_LINE='source ~/.dotfiles/zsh/functions.zsh'

for rc in ~/.zshrc ~/.bashrc; do
  grep -qxF "$DOTFILES_LINE" "$rc" \
    || echo "$DOTFILES_LINE" >> "$rc"
done

echo "Done! Restart your shell or run: source ~/.zshrc"