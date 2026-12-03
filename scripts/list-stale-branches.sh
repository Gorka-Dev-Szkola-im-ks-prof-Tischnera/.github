#!/usr/bin/env bash
# Pokazuje (i opcjonalnie usuwa) gałęzie pasujące do wzorca, np. claude/*,
# we wszystkich repozytoriach organizacji. Domyślnie TYLKO WYPISUJE.
#
# Użycie:
#   scripts/list-stale-branches.sh                    # wypisz claude/* we wszystkich repo
#   PREFIX=claude/ scripts/list-stale-branches.sh gorkaapi
#   scripts/list-stale-branches.sh --delete gorkaapi  # usuń, po potwierdzeniu
#
# Nie usuwa gałęzi domyślnej ani gałęzi, z której jest otwarty PR
# (te wypisuje osobno, żebyś zdecydował ręcznie).
set -euo pipefail

ORG="${ORG:-Gorka-Dev-Szkola-im-ks-prof-Tischnera}"
PREFIX="${PREFIX:-claude/}"
DELETE=0
if [ "${1:-}" = "--delete" ]; then DELETE=1; shift; fi

if [ "$#" -gt 0 ]; then
  REPOS="$(printf '%s\n' "$@")"
else
  REPOS="$(gh repo list "$ORG" --limit 500 --no-archived --json name --jq '.[].name')"
fi

while IFS= read -r repo; do
  [ -n "$repo" ] || continue
  full="$ORG/$repo"
  default="$(gh repo view "$full" --json defaultBranchRef --jq '.defaultBranchRef.name')"
  # tylko gałęzie zaczynające się od PREFIX
  branches="$(gh api --paginate "repos/$full/branches?per_page=100" --jq '.[].name' | awk -v p="$PREFIX" 'index($0, p) == 1')"
  open_pr_heads="$(gh pr list -R "$full" --state open --limit 500 --json headRefName --jq '.[].headRefName')"

  echo "== $full (domyślna: $default)"
  [ -n "$branches" ] || { echo "  brak gałęzi $PREFIX*"; continue; }

  to_delete=()
  while IFS= read -r b; do
    [ -n "$b" ] || continue
    if [ "$b" = "$default" ]; then
      echo "  POMIJAM (gałąź domyślna): $b"
    elif grep -Fxq -- "$b" <<<"$open_pr_heads"; then
      echo "  POMIJAM (otwarty PR):     $b"
    else
      echo "  $b"
      to_delete+=("$b")
    fi
  done <<<"$branches"

  if [ "$DELETE" = "1" ] && [ "${#to_delete[@]}" -gt 0 ]; then
    read -r -p "  Usunąć ${#to_delete[@]} gałęzi z $full? Wpisz nazwę repo, żeby potwierdzić: " answer </dev/tty
    if [ "$answer" = "$repo" ]; then
      for b in "${to_delete[@]}"; do
        gh api -X DELETE "repos/$full/git/refs/heads/$b" >/dev/null && echo "  usunięto: $b"
      done
    else
      echo "  Nie potwierdzono, nic nie usuwam."
    fi
  fi
done <<<"$REPOS"
