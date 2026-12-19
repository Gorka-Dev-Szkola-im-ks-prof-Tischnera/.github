<p align="center"><img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/headers/nowy-projekt.svg" alt="Nowy projekt w Górka Dev" width="100%"></p>

Masz pomysł na apkę dla szkoły albo zrobiłeś już coś, co powinno żyć w organizacji? Tu jest cała droga: od propozycji, przez repo, aż po moment, kiedy kod może być publiczny. To, co już mamy i w jakim jest stanie, opisuje [PROJEKTY.md](PROJEKTY.md).

*English summary at the bottom.*

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/lista.svg" width="28" height="28" alt="">&nbsp;Spis treści

1. [Czy projekt pasuje do Górka Dev](#czy-projekt-pasuje-do-górka-dev)
2. [Droga A: nowy projekt od zera](#droga-a-nowy-projekt-od-zera)
3. [Droga B: przeniesienie repo, które już masz](#droga-b-przeniesienie-repo-które-już-masz)
4. [Minimum, które ma każde repo](#minimum-które-ma-każde-repo)
5. [Checklista przed upublicznieniem](#checklista-przed-upublicznieniem)
6. [Hosting, domeny i sekrety](#hosting-domeny-i-sekrety)
7. [Logowanie uczniów przez GorkaAPI](#logowanie-uczniów-przez-gorkaapi)
8. [Status projektu](#status-projektu)

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/cel.svg" width="28" height="28" alt="">&nbsp;Czy projekt pasuje do Górka Dev

**Pasuje**, jeśli:

- służy naszej szkole: uczniom, nauczycielom, radiu, samorządowi, gazetce, kółkom,
- robią go uczniowie (absolwenci mogą dalej pomagać),
- może być open source: kod na licencji MIT, a grafiki, fonty i zdjęcia na licencjach, które pozwalają je publikować,
- ktoś bierze go pod opiekę, w tym co najmniej jedna osoba spoza klasy maturalnej.

**Nie pasuje**: zlecenia komercyjne, prywatne projekty bez związku ze szkołą, narzędzia do ściągania na sprawdzianach, apki, które zbierają dane uczniów bez potrzeby, i wszystko, co ośmiesza konkretne osoby.

> [!TIP]
> Nie wiesz, czy twój pomysł się nadaje? Zapytaj w [Dyskusjach](https://github.com/orgs/Gorka-Dev-Szkola-im-ks-prof-Tischnera/discussions) w kategorii **Nowy projekt**, zanim napiszesz pierwszą linijkę. Pytanie nic nie kosztuje.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/plus.svg" width="28" height="28" alt="">&nbsp;Droga A: nowy projekt od zera

1. **Propozycja.** Załóż dyskusję w kategorii **Nowy projekt**. Formularz zapyta o to, co trzeba: co apka robi, dla kogo, kto się nią opiekuje, jaki stack, czy logowanie idzie przez GorkaAPI, jakie dane zapisuje i gdzie będzie działać.
2. **7 dni na uwagi.** Każdy może dopisać pytania i pomysły. Jeśli nikt z właścicieli nie zgłosi sprzeciwu, propozycja przechodzi (tak jak inne decyzje w [GOVERNANCE.md](GOVERNANCE.md)).
3. **Repo.** Właściciel zakłada repo w organizacji, zespół projektu z rolą *Maintain* dla opiekunów i wpis do `CODEOWNERS`. Nazwa małymi literami, słowa przez myślnik, bez polskich znaków, np. `gorka-quiz`.
4. **Pierwszy PR** dodaje [minimum](#minimum-które-ma-każde-repo). Dopóki nie ma nic do pokazania, repo może być prywatne.
5. **Wpis do [PROJEKTY.md](PROJEKTY.md)** i karta na stronie organizacji ze statusem *planowany* albo *w budowie*.
6. **Pierwsza wersja dla uczniów:** [checklista przed upublicznieniem](#checklista-przed-upublicznieniem), repo publiczne, status *beta* albo *działa*.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/polaczone.svg" width="28" height="28" alt="">&nbsp;Droga B: przeniesienie repo, które już masz

Projekt leży na twoim prywatnym koncie (np. `twoj-login/super-apka`) i chcesz, żeby należał do szkoły? Najpierw krok 1 i 2 z drogi A, żeby wszyscy wiedzieli, co wchodzi. Potem:

1. **Kopia zapasowa.** Zanim cokolwiek ruszysz:
   ```bash
   git clone --mirror https://github.com/twoj-login/super-apka.git
   git -C super-apka.git bundle create super-apka.bundle --all
   ```
2. **Checklista.** Jeśli repo ma być publiczne, przejdź [checklistę przed upublicznieniem](#checklista-przed-upublicznieniem) **przed** transferem. Łatwiej sprzątać u siebie.
3. **Transfer.** W repo: *Settings > General > Danger Zone > Transfer ownership*, nowy właściciel `Gorka-Dev-Szkola-im-ks-prof-Tischnera`. Musisz mieć w repo prawa admina i być członkiem organizacji. Jeśli jeszcze nie jesteś, właściciel doda cię na czas transferu.
4. **Przestaw lokalne klony:**
   ```bash
   git remote set-url origin https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/super-apka.git
   ```

**Co przechodzi samo:** historia, issues, pull requesty, gwiazdki, współpracownicy, sekrety Actions i webhooki. Stare linki na GitHubie oraz `git pull` i `git push` przekierowują same.

> [!WARNING]
> **Tego transfer NIE załatwia i tu najłatwiej o awarię:**
> - **GitHub Pages nie przekierowuje.** Adres `twoj-login.github.io/super-apka` przestaje działać, nowy to `gorka-dev-szkola-im-ks-prof-tischnera.github.io/super-apka`. Popraw linki w README, na stronach i w kodach QR, a potem włącz Pages w nowym repo.
> - **Aplikacje GitHuba z twojego konta** (Railway, Vercel, Netlify, Claude, Codex i inne) tracą dostęp do repo. Właściciel instaluje aplikację w organizacji, tylko dla wybranych repo, a ty przepinasz źródło wdrożenia na nowe repo (w Railway: *Settings > Source*). Działająca strona nie spada od samego transferu, ale kolejne pushe się nie wdrożą, dopóki tego nie zrobisz.
> - **Nie twórz potem na swoim koncie repo o tej samej nazwie.** To kasuje przekierowania ze starego adresu.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/ok.svg" width="28" height="28" alt="">&nbsp;Minimum, które ma każde repo

| Plik | Co ma w sobie |
|---|---|
| `README.md` | co to jest (1 do 2 zdań i zrzut ekranu), link do działającej wersji, jak uruchomić lokalnie (komendy do skopiowania), zmienne środowiskowe, stack, status, opiekunowie, licencja |
| `LICENSE` | MIT dla kodu, jak w reszcie organizacji. Zasoby na innych licencjach opisz w README albo w pliku obok zasobu |
| `.env.example` | każda zmienna z opisem i **zmyśloną** wartością |
| `.gitignore` | co najmniej `.env*` (poza `.env.example`), `node_modules/`, buildy, logi i zrzuty bazy |
| `.github/CODEOWNERS` | opiekunowie projektu, żeby GitHub sam prosił ich o review |
| `docs/wdrozenie.md` | gdzie to działa (hosting, domena, baza, poczta), kto ma dostęp, jak wdrożyć i cofnąć zmianę, gdzie są logi. **Bez haseł i kluczy** |
| CI | workflow z szablonów organizacji (*Actions > New workflow*): build i testy przy każdym PR |
| etykiety | `scripts/sync-labels.sh` z repo [`.github`](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github) |

Dobrze mieć też `AGENTS.md` (albo `CLAUDE.md`): jak zbudować projekt, jak go testować i jakie są konwencje. AI pisze wtedy kod pod nasze zasady, a nie pod swoje.

**Ustawienia repo** (opiekun albo właściciel):

- gałąź domyślna `main`, a w publicznym repo reguła: zmiany tylko przez PR z 1 zatwierdzeniem i bez force pusha,
- włączone alerty Dependabota, *secret scanning* i *push protection* (w publicznym repo są za darmo i blokują push z kluczem API),
- opis repo, link do strony i tematy (*topics*), np. `gorka-dev`, `szkola`, `nextjs`,
- Wiki wyłączone, dokumentacja siedzi w `docs/`.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/klodka.svg" width="28" height="28" alt="">&nbsp;Checklista przed upublicznieniem

Publiczne repo widzi każdy, **razem z całą historią, wszystkimi gałęziami i wszystkimi pull requestami**. Plik usunięty w nowym commicie dalej jest w historii.

- [ ] **Sekrety w całej historii.** Na świeżym `git clone --mirror` (mirror ma też gałęzie PR-ów) puść `gitleaks git . --log-opts="--all"`. Szukaj też plików `.env`, kluczy prywatnych (`*.pem`, `jwks.json`), connection stringów z hasłem i tokenów botów.
- [ ] **Fonty.** Tylko takie, które wolno rozpowszechniać: SIL OFL, Apache, CC0. Fonty komercyjne i „darmowe do użytku osobistego” nie wchodzą do repo, nawet w starej gałęzi. Szukasz zamiennika? Google Fonts ma setki fontów na OFL.
- [ ] **Grafiki, zdjęcia, dźwięki.** Własne, wygenerowane przez was albo na wolnej licencji z podpisanym autorem (CC BY, CC BY-SA). Nic z Google Grafiki ani z płatnych paczek.
- [ ] **Wizerunek ludzi.** Żadnych zdjęć, portretów ani karykatur prawdziwych uczniów i nauczycieli bez ich zgody (u niepełnoletnich także rodzica). Dotyczy też avatarów botów, naklejek i memów.
- [ ] **Dane osobowe.** Żadnych zrzutów bazy, eksportów CSV ani prawdziwych maili w testach i seedach. W przykładach używaj `jan.kowalski@example.com`.
- [ ] **Rzeczy, które psują zabawę.** Odpowiedzi do zagadek, prawdziwe położenie panoram w grze i podobne trzymaj poza repo.
- [ ] **README i LICENSE** gotowe, zrzuty ekranu bez danych osobowych.

> [!CAUTION]
> **Coś wyciekło w historii?**
> 1. **Sekret** (klucz, hasło, token): najpierw go **unieważnij i wygeneruj nowy** u dostawcy. Czyszczenie historii nie cofnie tego, że ktoś mógł go już skopiować.
> 2. **Pliki, których nie wolno publikować** (fonty, zdjęcia, dane): wytnij je z historii i wypchnij czystą wersję do **nowego** repo. Stare zostaje jako **prywatne archiwum**, bo gałęzie pull requestów (`refs/pull/*`) na GitHubie są tylko do odczytu i nie da się ich przepisać. Tak zrobiliśmy z GórkaGuesserem w grudniu 2026:
>    ```bash
>    git clone --mirror https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/super-apka.git czyste.git
>    cd czyste.git
>    git for-each-ref --format='%(refname)' refs/pull | xargs -r -n1 git update-ref -d
>    git filter-repo --invert-paths --path-glob '*NazwaFontu.otf' --path sciezka/do/zdjecia.png
>    # potem: stare repo przemianuj na super-apka-archiwum, załóż nowe super-apka i wypchnij:
>    git push https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/super-apka.git 'refs/heads/*:refs/heads/*' 'refs/tags/*:refs/tags/*'
>    ```
>    Po takiej operacji każdy musi sklonować repo od nowa. Push ze starego klona wniósłby wycięte pliki z powrotem.
> 3. Napisz do właścicieli, zanim cokolwiek upublicznisz. Jak nie wiesz, czy coś może być publiczne, zapytaj w Dyskusjach albo nauczyciela.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/terminal.svg" width="28" height="28" alt="">&nbsp;Hosting, domeny i sekrety

- **Hosting:** zwykle [Railway](https://railway.com), osobny projekt dla każdej apki. Railway App jest zainstalowana w organizacji tylko dla wybranych repo. Nowe repo dodaje właściciel w ustawieniach organizacji (*GitHub Apps > Railway App > Configure*).
- **Domeny** trzymamy w Cloudflare. Kto płaci i kto ma dostęp, opisujesz w `docs/wdrozenie.md`.
- **Sekrety** (klucze API, hasła do bazy, `SESSION_SECRET`) trzymamy **tylko** w zmiennych środowiskowych hostingu albo w sekretach GitHub Actions. Nigdy w repo, issue, PR ani na Discordzie.
- **Nic nie wisi na prywatnym koncie** osoby, która kończy szkołę. Zasady przekazania są w [GOVERNANCE.md](GOVERNANCE.md#przekazanie-projektów-przed-maturą).
- **Płatna usługa** (hosting, domena, API) to większa zmiana: najpierw Dyskusja, 7 dni na uwagi.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/ludzie.svg" width="28" height="28" alt="">&nbsp;Logowanie uczniów przez GorkaAPI

Apka potrzebuje kont uczniów? Nie pisz własnej rejestracji. [GorkaAPI](https://gorkaapi.pl) daje logowanie OAuth 2.0 i OpenID Connect na jedno szkolne konto ze zweryfikowanym mailem.

1. Zarejestruj aplikację na [gorkaapi.pl/dev/apps](https://gorkaapi.pl/dev/apps). `client_secret` zobaczysz tylko raz, więc od razu wpisz go do zmiennych środowiskowych hostingu.
2. Gotowy kod dla Node, React, Next.js, PHP i Pythona jest w [dokumentacji](https://gorkaapi.pl/docs).
3. Proś tylko o te dane (*scopes*), których apka naprawdę potrzebuje.
4. Nigdy nie proś ucznia o hasło do poczty szkolnej ani do Librusa.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/projekty.svg" width="28" height="28" alt="">&nbsp;Status projektu

Każdy projekt ma jeden status, ten sam w [PROJEKTY.md](PROJEKTY.md) i na stronie organizacji:

<img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/status/planowany.svg" alt="planowany" height="24"> <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/status/w-budowie.svg" alt="w budowie" height="24"> <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/status/beta.svg" alt="beta" height="24"> <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/status/dziala.svg" alt="działa" height="24"> <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/status/przerwa.svg" alt="przerwa" height="24"> <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/status/archiwum.svg" alt="archiwum" height="24">

Co znaczy każdy z nich, opisuje [PROJEKTY.md](PROJEKTY.md#statusy). Status zmienia opiekun projektu przez PR do repo `.github` (`PROJEKTY.md` i karta w `profile/README.md`), najlepiej w tym samym tygodniu, w którym coś się zmieniło.

---

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/english.svg" width="28" height="28" alt="">&nbsp;English summary

- **Fit:** software for our school, built by students, open source (MIT code, freely licensed assets), with at least one maintainer who is not graduating this year.
- **New project:** propose it in Discussions (category *Nowy projekt*), 7 days for objections, then an owner creates the repo, team and `CODEOWNERS`, and the project is added to [PROJEKTY.md](PROJEKTY.md).
- **Moving an existing repo:** back it up (`git clone --mirror`, `git bundle`), run the public-release checklist, transfer it to the org, update local remotes. GitHub Pages is not redirected after a transfer, and GitHub Apps such as Railway must be installed on the org and reconnected.
- **Every repo has:** README, MIT LICENSE, `.env.example`, `.gitignore`, `CODEOWNERS`, `docs/wdrozenie.md` (without secrets), CI from the org templates, shared labels.
- **Before going public:** scan the full history with gitleaks, ship only fonts and art that may be redistributed (OFL, Apache, CC0, CC BY), no photos or caricatures of real people without consent, no personal data. If something leaked: rotate secrets first, then rewrite history into a new repo and keep the old one as a private archive, because pull request refs cannot be rewritten.
- **Accounts:** use GorkaAPI (OAuth 2.0 / OpenID Connect) instead of your own sign-up.
