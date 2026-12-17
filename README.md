# nix-config

Personal NixOS configuration with the flake configuration name `desktop` and
hostname `nixos`.

## Layout

- `flake.nix`: flake entrypoint and NixOS system definition
- `configuration.nix`: system-level NixOS configuration
- `home.nix`: Home Manager user configuration
- `hardware-configuration.nix`: generated hardware configuration
- `skills/flake.nix`: shared agent skills and their upstream sources
- `services/`: Home Manager user service definitions
- `dot/`: managed dotfiles and desktop assets

## Usage

Build and switch to this configuration:

```sh
sudo nixos-rebuild switch --flake .#desktop
```

Update flake inputs:

```sh
nix flake update
```

Edit `skills/enabled.json` to select skills by source. Rebuild on NixOS to
apply the selection. Changing the selection does not require a lock file update.

On macOS or Arch Linux, install Node.js with npm, Git and jq, then run

```sh
./skills/update.sh
```

Rerun after pulling changes to install or refresh the selected skills in
`~/.agents/skills/`. The script uses `npx skills add --global --agent universal`
with the Git revisions in `flake.lock` and the local skills in this checkout.
It replaces same-name skills and leaves deselected skills installed.

Update either skill source from the repository root without updating system inputs:

```sh
nix flake update agent-skills/beautiful-rust
nix flake update agent-skills/lark-skills
```

Check the configuration without switching:

```sh
nix flake check
```

## Configuration initialization

Some configurations, such as Neovim and Alacritty, need to stay writable for
local adjustments or files written by plugins. Home Manager initializes them
only when absent, preserving existing configurations on subsequent rebuilds.

## Garbage collection

Automatic garbage collection runs weekly with `--delete-older-than 14d`
to remove old generations and collect unreferenced store paths.

Manually remove store paths that are no longer referenced by any GC root:

```sh
nix-collect-garbage
```
