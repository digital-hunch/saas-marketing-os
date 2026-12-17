#!/usr/bin/env bash
# FIRST-TIME linking: connect existing local folders to their GitHub repos
# WITHOUT losing local files. Run once after `gh auth login` + filling ORG.
# After this, use agency/scripts/sync.sh for day-to-day sync.
set -uo pipefail
cd "$(dirname "$0")/../.."
if [ ! -f agency/scripts/repos.env ]; then
  echo "agency/scripts/repos.env not found." >&2
  echo "Copy the example and fill it in:  cp agency/scripts/repos.env.example agency/scripts/repos.env" >&2
  exit 1
fi
source agency/scripts/repos.env
[ "$ORG" = "REPLACE_ME" ] && { echo "Set ORG in agency/scripts/repos.env first."; exit 1; }

link() { # $1 = folder, $2 = repo name
  [ -d "$1/.git" ] && { echo "· $1 already linked"; return; }
  gh repo view "$ORG/$2" >/dev/null 2>&1 || { echo "· skip $1 (no repo or no access)"; return; }
  echo "→ link $1 ↔ $ORG/$2"
  git -C "$1" init -q
  git -C "$1" remote add origin "https://github.com/$ORG/$2.git"
  git -C "$1" fetch -q origin || true
  if git -C "$1" show-ref -q --verify refs/remotes/origin/main; then
    echo "  remote has content → review & merge manually, then agency/scripts/sync.sh"
  else
    git -C "$1" checkout -q -b main 2>/dev/null || true
    echo "  remote empty → run agency/scripts/sync.sh to push local content"
  fi
}

# wrapper
if [ ! -d .git ]; then
  git init -q && git branch -M main
  git remote add origin "https://github.com/$ORG/$WRAPPER.git"
  echo "→ wrapper initialized ($ORG/$WRAPPER)"
fi
for s in "${SECTIONS[@]}";     do link "$s" "$s"; done
for c in ${CLIENT_REPOS[@]+"${CLIENT_REPOS[@]}"}; do link "$c" "$c"; done
echo "Done. Review merges where noted, then: agency/scripts/sync.sh \"initial import\""
