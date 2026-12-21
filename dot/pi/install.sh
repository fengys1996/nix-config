#!/usr/bin/env bash
set -euo pipefail

dot_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
agent_dir="$HOME/.pi/agent"
permissions_dir="$agent_dir/extensions/pi-permission-system"

mkdir -p "$permissions_dir"
cp "$dot_dir/pi/settings.json" "$dot_dir/pi/keybindings.json" "$dot_dir/agents/AGENTS.md" "$agent_dir/"
cp "$dot_dir/pi/permissions.json" "$permissions_dir/config.json"
