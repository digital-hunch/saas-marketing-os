#!/usr/bin/env bash
# Checks the routers and auto-loaded files of the workspace.
# Run: bash scripts/check-routers.sh
# What it checks:
#   1. broken backtick paths in every CLAUDE.md and now.md (relative to the file's folder and to the root);
#   2. size of auto-loaded files against the threshold (root CLAUDE.md <= 10,000 b, marketing/CLAUDE.md <= 12,000 b,
#      marketing/now.md <= 3,000 b, .claude/rules/*.md <= 8,000 b);
#   3. marketing/ has a CLAUDE.md and a now.md;
#   4. every .claude/skills/*/SKILL.md has a non-empty description: line.
# Print-only, changes nothing. Exit code is always 0: this is a hint, not a gate.
set -uo pipefail
cd "$(dirname "$0")/.."
root="$(pwd)"
say() { printf '  %s\n' "$*"; }

echo "- broken paths in routers and now.md"
while IFS= read -r f; do
  dir="$(dirname "$f")"
  # Take only explicit relative paths (with a slash inside): bare file names in routers
  # usually refer to a folder named earlier on the same line and give false positives.
  grep -oE '`[^`]+`' "$f" | tr -d '`' | grep -E '^[A-Za-z0-9_.][A-Za-z0-9_./ -]*$' | grep -E '/' \
    | grep -vE '^(https?:|mcp__|\$)' | grep -vE '[<>*{}]|YYYY|/$| ' | grep -vE '^python3 ' | sort -u | while IFS= read -r p; do
      # look for the path relative to the file's folder, the workspace root and one subfolder deeper
      # (a router often writes `work/x.md` inside a paragraph about channels/<channel>/)
      found=0
      [ -e "$dir/$p" ] && found=1
      [ -e "$root/$p" ] && found=1
      [ "$found" = 0 ] && for sub in "$dir"/*/ "$dir"/*/*/; do [ -e "$sub$p" ] && { found=1; break; }; done
      [ "$found" = 1 ] || say "$f -> \`$p\` not found"
    done
done < <(find . -maxdepth 3 \( -name CLAUDE.md -o -name now.md \) -not -path '*/_archive/*' -not -path '*/node_modules/*' | sort)

echo "- size of auto-loaded files"
chk() { local f="$1" lim="$2"; [ -f "$f" ] || return 0; local n; n=$(wc -c <"$f" | tr -d ' '); [ "$n" -le "$lim" ] || say "$f: $n b > $lim b"; }
chk CLAUDE.md 10000
for r in .claude/rules/*.md; do chk "$r" 8000; done
chk marketing/CLAUDE.md 12000
chk marketing/now.md 3000

echo "- marketing/ has a CLAUDE.md and a now.md"
[ -f marketing/CLAUDE.md ] || say "marketing/CLAUDE.md is missing"
[ -f marketing/now.md ] || say "marketing/now.md is missing"

echo "- skills without a description"
for s in .claude/skills/*/SKILL.md; do
  [ -f "$s" ] || continue
  name="$(basename "$(dirname "$s")")"
  # The description line itself, or (for a folded scalar: `description: >` / `>-` / `|`) the first line after it.
  desc="$(awk '
    /^description:/ { v=$0; sub(/^description:[ \t]*/, "", v); if (v ~ /^[>|][-+]?[ \t]*$/) { getline; v=$0 } print v; exit }
  ' "$s")"
  [ -n "$(printf '%s' "$desc" | tr -d '[:space:]')" ] || say "$name: SKILL.md has no description"
done

exit 0
