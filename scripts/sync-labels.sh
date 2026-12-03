#!/usr/bin/env bash
# Synchronizuje etykiety z labels.yml do repozytoriów organizacji.
#
# Użycie:
#   scripts/sync-labels.sh                 # wszystkie niezarchiwizowane repo w organizacji
#   scripts/sync-labels.sh gorkaapi radio-gorka-v2   # tylko wybrane repo
#   DRY_RUN=1 scripts/sync-labels.sh       # tylko pokaż, co by zrobił
#
# Wymaga: gh (zalogowane: gh auth login), python3.
# Idempotentny: tworzy brakujące etykiety, aktualizuje kolor i opis istniejących,
# przemianowuje etykiety z pola "from". Niczego nie usuwa.
set -euo pipefail

ORG="${ORG:-Gorka-Dev-Szkola-im-ks-prof-Tischnera}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LABELS_FILE="${LABELS_FILE:-$SCRIPT_DIR/../labels.yml}"
DRY_RUN="${DRY_RUN:-0}"

command -v gh >/dev/null || { echo "Brak gh CLI: https://cli.github.com" >&2; exit 1; }
command -v python3 >/dev/null || { echo "Brak python3" >&2; exit 1; }
[ -f "$LABELS_FILE" ] || { echo "Nie ma pliku $LABELS_FILE" >&2; exit 1; }

# labels.yml -> linie "name|color|description|from" (separator: znak 0x1F, nie tab,
# bo bash zlewa sąsiednie taby i puste pole przesunęłoby kolumny).
# Używa PyYAML, jeśli jest; jeśli nie, prostego parsera dla tego formatu.
parse_labels() {
  python3 - "$LABELS_FILE" <<'PY'
import sys
path = sys.argv[1]
try:
    import yaml
    with open(path, encoding="utf-8") as f:
        items = yaml.safe_load(f)
except ImportError:
    items, cur = [], None
    for raw in open(path, encoding="utf-8"):
        line = raw.rstrip("\n")
        s = line.strip()
        if not s or s.startswith("#"):
            continue
        if s.startswith("- "):
            cur = {}
            items.append(cur)
            s = s[2:]
        key, _, val = s.partition(":")
        val = val.strip()
        if len(val) >= 2 and val[0] == val[-1] and val[0] in "\"'":
            val = val[1:-1]
        cur[key.strip()] = val
for it in items:
    name = str(it["name"])
    color = str(it["color"]).lstrip("#").lower()
    desc = str(it.get("description", "") or "")
    old = str(it.get("from", "") or "")
    if any("\x1f" in x for x in (name, desc, old)):
        sys.exit(f"niedozwolony znak w etykiecie {name!r}")
    print("\x1f".join([name, color, desc, old]))
PY
}

LABELS="$(parse_labels)"

if [ "$#" -gt 0 ]; then
  REPOS="$(printf '%s\n' "$@")"
else
  REPOS="$(gh repo list "$ORG" --limit 500 --no-archived --json name --jq '.[].name')"
fi

# GitHub traktuje nazwy etykiet bez względu na wielkość liter ("Bug" = "bug").
has() { grep -Fxqi -- "$1" <<<"$existing"; }

run() {
  if [ "$DRY_RUN" = "1" ]; then
    echo "  [dry-run] $*"
  else
    # </dev/null: gh nie może zjeść listy etykiet, którą pętla czyta ze stdin.
    "$@" </dev/null
  fi
}

while IFS= read -r repo; do
  [ -n "$repo" ] || continue
  full="$ORG/$repo"
  echo "== $full"
  existing="$(gh label list -R "$full" --limit 500 --json name --jq '.[].name' </dev/null)"

  while IFS=$'\x1f' read -r name color desc old; do
    [ -n "$name" ] || continue
    if [ -n "$old" ] && ! has "$name" && has "$old"; then
      echo "  rename: $old -> $name"
      run gh label edit "$old" -R "$full" --name "$name" --color "$color" --description "$desc"
      existing="$(printf '%s\n%s' "$existing" "$name")"
    else
      # --force: jeśli etykieta istnieje, aktualizuje kolor i opis.
      echo "  upsert: $name"
      run gh label create "$name" -R "$full" --color "$color" --description "$desc" --force
    fi
  done <<<"$LABELS"
done <<<"$REPOS"

echo "Gotowe."
