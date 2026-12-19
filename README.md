<p align="center"><img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/headers/github-repo.svg" alt="Repo .github organizacji Górka Dev" width="100%"></p>

Specjalne repozytorium organizacji Górka Dev. GitHub czyta z niego:

| Plik / folder | Do czego |
|---|---|
| `profile/README.md` | strona główna organizacji (github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera) |
| `profile/assets/` | logo, baner, nagłówki dokumentów, ikonki i screeny używane w plikach `.md` (SVG generowane z kodu, tekst jako ścieżki) |
| `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `SECURITY.md`, `SUPPORT.md` | domyślne pliki dla każdego repo organizacji, które nie ma własnej wersji |
| `GOVERNANCE.md` | zasady organizacji. GitHub **nie** podpina go automatycznie do innych repo, linkujemy go ze strony organizacji i z `CONTRIBUTING.md` |
| `NOWY-PROJEKT.md` | jak dodać nowy projekt albo przenieść repo do organizacji, minimum dla każdego repo i checklista przed upublicznieniem |
| `PROJEKTY.md` | stan wszystkich projektów: status, opiekunowie, adresy, gdzie przyda się pomoc |
| `.github/ISSUE_TEMPLATE/`, `PULL_REQUEST_TEMPLATE.md` | domyślne formularze issues i szablon PR-a |
| `workflow-templates/` | szablony GitHub Actions widoczne w zakładce Actions > New workflow |
| `labels.yml`, `scripts/sync-labels.sh` | wspólny zestaw etykiet i skrypt, który nakłada go na wszystkie repo (`gh` CLI) |
| `scripts/list-stale-branches.sh` | wypisuje (i po potwierdzeniu usuwa) stare gałęzie typu `claude/*` |

Jeśli repo projektu ma własny plik (np. swój `CONTRIBUTING.md`), GitHub pokazuje jego wersję zamiast tej stąd.

Formularze Dyskusji organizacji **nie** są tutaj, tylko w repo [`discussions`](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/discussions), z którego GitHub bierze Dyskusje organizacji. Tam jest też opis kategorii.

> [!WARNING]
> **Formularze issues:** jeśli repo ma w `.github/ISSUE_TEMPLATE/` choćby jeden własny plik (też sam `config.yml`), żaden formularz stąd nie będzie w nim widoczny.

> [!IMPORTANT]
> Zmiany tutaj dotyczą wszystkich projektów, więc wymagają zgody właścicieli (patrz `.github/CODEOWNERS` i [GOVERNANCE.md](GOVERNANCE.md)).

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/gwiazda.svg" width="28" height="28" alt="">&nbsp;Logo

<table>
<tr>
<td align="center" valign="middle" width="34%"><img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/brand/gorkadev-logo.svg" alt="Logo Górka Dev" width="200"></td>
<td valign="middle">
<p><img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/brand/gorkadev-wordmark-black.svg" alt="Górka Dev" width="100%"></p>
<p>Logo to góra narysowana spadającymi symbolami: na czarnym tle leci szary deszcz znaków, a te, które wpadają w kształt góry, świecą gradientem (magenta, fiolet, cyjan) z białymi szczytami.</p>
<ul>
<li><code>profile/assets/brand/gorkadev-logo.svg</code>: animowane logo</li>
<li><code>profile/assets/brand/gorkadev-logo.gif</code>: to samo jako GIF (np. na Discorda)</li>
<li><code>profile/assets/brand/gorkadev-avatar-512.png</code>: avatar organizacji</li>
<li><code>profile/assets/brand/gorkadev-wordmark.svg</code>: napis GORKA DEV (przezroczysty, na ciemne tło), <code>gorkadev-wordmark-black.svg</code> na czarnej plakietce</li>
</ul>
</td>
</tr>
</table>
