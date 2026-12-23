#!/bin/bash
# Commits a new version and checksum for every cask whose app has a newer release.
# Run it from this repo, which must also be the danyhoron/tap that brew sees.
set -euo pipefail

tap=danyhoron/tap
report=$(brew livecheck --cask --tap "$tap" --full-name --json --quiet)

# One cask failing doesn't hold up the others, but the run still fails so GitHub emails.
failed=$(jq -r '.[] | select(.version.latest == null) | .cask' <<<"$report")

bump() {
  brew bump-cask-pr --write-only --version "$2" "$1" </dev/null || return 1
  # The bump skips the signature check, so audit again: never offer an app macOS would block.
  brew audit --cask --online "$1" </dev/null || return 1
  git commit --quiet --all --message "${1##*/} $2"
}

while read -r cask latest
do
  [ -n "$cask" ] || continue
  before=$(git rev-parse HEAD)
  if ! bump "$cask" "$latest"
  then
    git reset --hard --quiet "$before"
    failed+=" $cask"
  fi
done < <(jq -r '.[] | select(.version.outdated == true) | "\(.cask) \(.version.latest)"' <<<"$report")

if [ -n "$failed" ]
then
  echo "Not updated: $failed" >&2
  exit 1
fi
