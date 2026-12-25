#!/usr/bin/env bash
set -euo pipefail

# Install or update the official Neovim Nightly on Linux.
case "$(uname -sm)" in
  "Linux x86_64") arch=x86_64 ;;
  "Linux aarch64") arch=arm64 ;;
  *) echo "Unsupported platform: $(uname -sm)" >&2; exit 1 ;;
esac

dest="$HOME/.local/opt/nvim-git"
link="$HOME/.local/bin/nvim-git"
asset="nvim-linux-$arch.tar.gz"
release="https://api.github.com/repos/neovim/neovim/releases/tags/nightly"

mkdir -p "$HOME/.local/opt" "$HOME/.local/bin"
if [[ -e "$link" || -L "$link" ]] && [[ $(readlink "$link") != "$dest/bin/nvim" ]]; then
  echo "Refusing to overwrite $link" >&2
  exit 1
fi
if [[ -L "$dest" || ( -e "$dest" && ! -f "$dest/.sha256" ) ]]; then
  echo "Unrecognized installation at $dest" >&2
  exit 1
fi

sha=$(curl -fsSL "$release" | jq -er --arg name "$asset" '
  .assets[] | select(.name == $name) | .digest
  | capture("^sha256:(?<sha>[a-f0-9]{64})$").sha
')
if [[ -x "$dest/bin/nvim" && -f "$dest/.sha256" && $(<"$dest/.sha256") == "$sha" ]]; then
  echo "Neovim Nightly is up to date."
else
  work=$(mktemp -d "$HOME/.local/opt/.nvim-git.XXXXXXXX")
  trap 'rm -rf -- "$work"' EXIT
  echo "Downloading Neovim Nightly..."
  curl -fSL "https://github.com/neovim/neovim/releases/download/nightly/$asset" -o "$work/$asset"
  (cd "$work" && echo "$sha  $asset" | sha256sum -c -)
  mkdir "$work/new"
  tar -xzf "$work/$asset" -C "$work/new" --strip-components=1
  "$work/new/bin/nvim" --version >/dev/null
  echo "$sha" > "$work/new/.sha256"

  # Exchange directories atomically, leaving the old version for the EXIT trap.
  if [[ -d "$dest" ]]; then
    mv -T --exchange "$work/new" "$dest"
  else
    mv -T "$work/new" "$dest"
  fi
fi

if [[ ! -L "$link" ]]; then
  ln -s "$dest/bin/nvim" "$link"
fi
"$link" --version | sed -n '1p'
