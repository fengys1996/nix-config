#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

install_skills() {
  npx -y skills add "$@" --global --agent universal --yes
}

groups=$(jq -r 'keys[]' enabled.json)
for group in $groups; do
  names=$(jq -r --arg group "$group" '.[$group][]' enabled.json)
  [[ -n "$names" ]] || continue
  if [[ "$group" == local ]]; then
    for name in $names; do
      install_skills "./$name"
    done
  else
    url=$(jq -er --arg group "$group" '
      .nodes as $nodes | $nodes[.root].inputs["agent-skills"] as $skills |
      $nodes[$skills].inputs[$group] as $input | $nodes[$input].locked |
      select(.type == "github") |
      "https://github.com/\(.owner)/\(.repo)/tree/\(.rev)/skills"
    ' ../flake.lock)
    # Skill names are whitespace-free slugs, one argument per name.
    install_skills "$url" --skill $names
  fi
done
