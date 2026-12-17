#!/usr/bin/env bash
# Scan the repository for things that must not be public.
# Run: bash scripts/check-public.sh [banned-strings-file]
# Exit 1 on any hit. Binary files are skipped.
#
# Built-in checks: email addresses (except *.example and example.com),
# local paths, Slack / Google Drive / Fireflies / Notion links, Slack and Google ids,
# credential-shaped strings, client-folder names other than the placeholder.
# Extra check: every line of the banned-strings file (one string per line, case-insensitive,
# '#' comments allowed), for people, companies and domains that are specific to you.
# Keep that file outside the repo: listing the names here would publish them.
# Default location: $PUBLIC_BANNED_FILE, else ../saas-marketing-os-banned.txt next to the repo.
set -uo pipefail
cd "$(dirname "$0")/.."
banned="${1:-${PUBLIC_BANNED_FILE:-../saas-marketing-os-banned.txt}}"
hits=0
G="grep -rIn --exclude-dir=.git --exclude-dir=node_modules --exclude=check-public.sh"

check() { # label, grep args...
  local label="$1"; shift
  local out
  out="$($G "$@" . 2>/dev/null || true)"
  if [ -n "$out" ]; then
    printf '\n== %s ==\n%s\n' "$label" "$out"
    hits=$((hits + $(printf '%s\n' "$out" | wc -l)))
  fi
}

out="$($G -E '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[a-z]{2,}' . | grep -vE '@[a-z.-]*\.example\b|example\.(com|org)|@acme\.com|\.local\b|@digital-hunch\.com' || true)"
[ -n "$out" ] && { printf '\n== email addresses ==\n%s\n' "$out"; hits=$((hits + $(printf '%s\n' "$out" | wc -l))); }
check "local paths"              -E '/Users/[a-z]|/home/[a-z]|C:\\Users'
check "chat, drive, meeting links" -E 'slack\.com/(archives|team)|hooks\.slack\.com|drive\.google\.com/drive/(u/[0-9]+/)?folders/[A-Za-z0-9_-]{15,}|docs\.google\.com/(document|spreadsheets|presentation)/d/[A-Za-z0-9_-]{15,}|app\.fireflies\.ai|notion\.so/[A-Za-z0-9-]{20,}|asana\.com/0/'
check "Slack and Google ids"     -E '\b[CU][A-Z0-9]{9,10}\b.*slack|\b1[A-Za-z0-9_-]{43}\b'
check "credential patterns"      -E 'sk-[A-Za-z0-9]{20,}|xox[bpa]-[A-Za-z0-9-]{10,}|AKIA[A-Z0-9]{16}|ghp_[A-Za-z0-9]{36}|AIza[0-9A-Za-z_-]{35}|-----BEGIN (RSA|OPENSSH|EC) PRIVATE KEY'
out="$($G -oE 'CL-[A-Za-z][A-Za-z0-9]+' . | grep -vE 'CL-(Client|Example|Acme)\b' || true)"
[ -n "$out" ] && { printf '\n== client folder names ==\n%s\n' "$out"; hits=$((hits + $(printf '%s\n' "$out" | wc -l))); }

if [ -f "$banned" ]; then
  while IFS= read -r s; do
    s="${s%%#*}"; s="$(printf '%s' "$s" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
    [ -n "$s" ] || continue
    out="$($G -iF -- "$s" . || true)"
    [ -n "$out" ] && { printf '\n== banned: %s ==\n%s\n' "$s" "$out"; hits=$((hits + $(printf '%s\n' "$out" | wc -l))); }
  done < "$banned"
else
  printf 'note: no banned-strings file at %s (built-in checks only)\n' "$banned"
fi

printf '\n%s hit(s)\n' "$hits"
[ "$hits" -eq 0 ]
