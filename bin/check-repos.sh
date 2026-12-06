#!/usr/bin/env bash
set -u

dirty_repos=()

echo "Scanning subdirectories for Git repositories with outstanding changes..."
echo ""

for dir in ./*/; do
  [ -d "$dir" ] || continue
  repo_name="${dir#./}"
  repo_name="${repo_name%/}"

  if ! git -C "$dir" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    continue
  fi

  status_output="$(git -C "$dir" status --porcelain 2>/dev/null)"
  if [ -n "$status_output" ]; then
    dirty_repos+=("$dir")
    change_count="$(printf '%s\n' "$status_output" | wc -l | tr -d ' ')"
    echo "  - $repo_name ($change_count changed/untracked item(s))"
  fi
done

echo ""

if [ "${#dirty_repos[@]}" -eq 0 ]; then
  echo "No subdirectories with outstanding changes found."
  exit 0
fi

read -r -p "Pull latest remote changes for these repositories? [y/N]: " reply
case "$reply" in
  [yY]|[yY][eE][sS])
    for dir in "${dirty_repos[@]}"; do
      repo_name="${dir#./}"
      repo_name="${repo_name%/}"
      echo ""
      echo "=== Pulling in: $repo_name ==="
      if ! git -C "$dir" pull; then
        echo "Warning: 'git pull' had issues in $repo_name (check local changes or conflicts)."
      fi
    done
    ;;
  *)
    echo "Skipped pulling changes."
    ;;
esac