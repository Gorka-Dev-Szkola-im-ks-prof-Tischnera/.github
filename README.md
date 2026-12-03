# .github

Specjalne repozytorium organizacji Górka Dev. GitHub czyta z niego:

| Plik / folder | Do czego |
|---|---|
| `profile/README.md` | strona główna organizacji (github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera) |
| `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `SECURITY.md`, `SUPPORT.md` | domyślne pliki dla każdego repo organizacji, które nie ma własnej wersji |
| `GOVERNANCE.md` | zasady organizacji. GitHub **nie** podpina go automatycznie do innych repo, linkujemy go ze strony organizacji i z `CONTRIBUTING.md` |
| `.github/ISSUE_TEMPLATE/`, `PULL_REQUEST_TEMPLATE.md` | domyślne formularze issues i szablon PR-a |
| `.github/DISCUSSION_TEMPLATE/` | formularze Dyskusji organizacji (nazwa pliku = slug kategorii) |
| `workflow-templates/` | szablony GitHub Actions widoczne w zakładce Actions > New workflow |
| `labels.yml`, `scripts/sync-labels.sh` | wspólny zestaw etykiet i skrypt, który nakłada go na wszystkie repo (`gh` CLI) |
| `scripts/list-stale-branches.sh` | wypisuje (i po potwierdzeniu usuwa) stare gałęzie typu `claude/*` |

Jeśli repo projektu ma własny plik (np. swój `CONTRIBUTING.md`), GitHub pokazuje jego wersję zamiast tej stąd. Uwaga na formularze issues: jeśli repo ma w `.github/ISSUE_TEMPLATE/` choćby jeden własny plik (też sam `config.yml`), żaden formularz stąd nie będzie w nim widoczny.

Zmiany tutaj dotyczą wszystkich projektów, więc wymagają zgody właścicieli (patrz `.github/CODEOWNERS` i [GOVERNANCE.md](GOVERNANCE.md)).
