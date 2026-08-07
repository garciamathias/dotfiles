#!/usr/bin/env zsh
set -euo pipefail

DOTFILES_DIR="${0:A:h}"

backup_and_link() {
  local source_path="$1"
  local target_path="$2"

  if [[ -e "$target_path" && ! -L "$target_path" ]]; then
    mv "$target_path" "$target_path.bak.$(date +%Y%m%d%H%M%S)"
  elif [[ -L "$target_path" ]]; then
    rm "$target_path"
  fi

  ln -s "$source_path" "$target_path"
}

backup_and_link "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
backup_and_link "$DOTFILES_DIR/zsh/.p10k.zsh" "$HOME/.p10k.zsh"

[[ -f "$HOME/.zshrc.local" ]] || cp "$DOTFILES_DIR/zsh/.zshrc.local.example" "$HOME/.zshrc.local"

echo "dotfiles installed"
