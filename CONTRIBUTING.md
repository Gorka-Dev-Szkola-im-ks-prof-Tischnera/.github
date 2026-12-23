<p align="center"><img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/headers/contributing.svg" alt="Jak pomagać przy projektach Górka Dev" width="100%"></p>

Fajnie, że chcesz coś dorzucić. Ten plik opisuje zasady wspólne dla wszystkich repozytoriów organizacji. Jak uruchomić konkretny projekt, znajdziesz w jego własnym `CONTRIBUTING.md` (albo w `README.md`, jeśli tamtego jeszcze nie ma).

*English summary at the bottom.*

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/lista.svg" width="28" height="28" alt="">&nbsp;Spis treści

1. [Zanim zaczniesz](#zanim-zaczniesz)
2. [Jak wybrać zadanie](#jak-wybrać-zadanie)
3. [Fork, gałąź, pull request](#fork-gałąź-pull-request)
4. [Commity](#commity)
5. [Pull request i review](#pull-request-i-review)
6. [Czego nie wrzucamy do repo](#czego-nie-wrzucamy-do-repo)
7. [Jak uruchomić poszczególne projekty](#jak-uruchomić-poszczególne-projekty)

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/flaga.svg" width="28" height="28" alt="">&nbsp;Zanim zaczniesz

- Przeczytaj [kodeks postępowania](CODE_OF_CONDUCT.md). Krótko: bez hejtu, bez wyśmiewania pytań.
- Jeśli znalazłeś dziurę w zabezpieczeniach, **nie** pisz o niej w issue. Zobacz [SECURITY.md](SECURITY.md).
- Pytania („jak to odpalić?”, „czemu to tak działa?”) wrzucaj do [Dyskusji](https://github.com/orgs/Gorka-Dev-Szkola-im-ks-prof-Tischnera/discussions), nie do issues.
- Kto za co odpowiada, kto merguje i jak zostać opiekunem projektu: [GOVERNANCE.md](GOVERNANCE.md).
- Potrzebujesz Gita i konta na GitHubie. Jeśli nigdy nie robiłeś pull requesta, to nic. Napisz w Dyskusjach, ktoś ci pomoże przejść przez pierwszy.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/cel.svg" width="28" height="28" alt="">&nbsp;Jak wybrać zadanie

1. Wejdź w zakładkę **Issues** projektu, który cię interesuje.
2. Filtruj po etykietach:
   - **`good first issue`**: małe zadania, dobre na start. Zwykle jest w nich opisane, którego pliku dotyczą.
   - **`help wanted`**: opiekunowie projektu chętnie przyjmą pomoc, ale zadanie może być większe.
3. Sprawdź, czy nikt go już nie robi (pole *Assignees* i komentarze).
4. Napisz w komentarzu, że bierzesz zadanie (np. „biorę”). Opiekun przypisze je do ciebie.
5. Jeśli przez **2 tygodnie** nie ma żadnego postępu (commita, draftu PR, komentarza), zadanie wraca do puli. Bez urazy, po prostu ktoś inny może chcieć je zrobić.

> [!TIP]
> **Masz własny pomysł?** Najpierw opisz go w Dyskusjach w kategorii **Nowe funkcje** albo załóż issue z szablonu „Propozycja funkcji”. Oszczędzisz sobie pisania czegoś, czego potem nie da się zmergować.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/galaz.svg" width="28" height="28" alt="">&nbsp;Fork, gałąź, pull request

Pracujesz na forku. Opiekunowie projektu mogą tworzyć gałęzie bezpośrednio w swoim repo, ale flow jest ten sam: gałąź, pull request, review.

```bash
# 1. Fork przyciskiem "Fork" na GitHubie, potem:
git clone https://github.com/<twoj-login>/<repo>.git
cd <repo>
git remote add upstream https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/<repo>.git

# 2. Zawsze zaczynaj od świeżej gałęzi domyślnej (main albo master, zależnie od repo)
git fetch upstream
git switch -c fix/za-dlugi-tytul upstream/main

# 3. Zmiany, commity, potem:
git push -u origin fix/za-dlugi-tytul
# i na GitHubie "Compare & pull request"
```

**Nazwy gałęzi:** `typ/krotki-opis`, małymi literami, bez polskich znaków, np.:

- `feat/ranking-klas`
- `fix/timer-po-dzwonku`
- `docs/instrukcja-uruchomienia`

Jedna gałąź = jedna sprawa. Jeśli w trakcie znajdziesz inny błąd, zrób na niego osobną gałąź.

Gdy gałąź domyślna ucieknie do przodu, zaktualizuj swoją:

```bash
git fetch upstream
git rebase upstream/main   # albo git merge upstream/main, jeśli rebase cię stresuje
```

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/commit.svg" width="28" height="28" alt="">&nbsp;Commity

Używamy uproszczonego [Conventional Commits](https://www.conventionalcommits.org/pl/v1.0.0/):

```
typ: krótki opis w trybie rozkazującym
```

| Typ | Kiedy |
|---|---|
| `feat` | nowa funkcja |
| `fix` | naprawa błędu |
| `docs` | tylko dokumentacja |
| `style` | formatowanie, bez zmiany działania |
| `refactor` | przebudowa kodu bez zmiany działania |
| `test` | testy |
| `chore` | zależności, konfiguracja, CI |

Przykłady:

```
feat: dodaj ranking klas w trybie versus
fix: nie pokazuj timera w weekend
docs: opisz zmienne DATABASE_URL i SESSION_SECRET
```

Opis po polsku albo po angielsku, byle w jednym PR-ze w jednym języku. Pierwsza linia do około 72 znaków. Jeśli zmiana wymaga wyjaśnienia „dlaczego”, dopisz je w treści commita po pustej linii.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/pr.svg" width="28" height="28" alt="">&nbsp;Pull request i review

- Wypełnij szablon PR-a. Napisz, **co** zmieniasz i **jak to sprawdziłeś**.
- Podepnij issue słowem kluczowym, np. `Closes #12`, żeby zamknęło się samo po merge'u.
- Zmiany w wyglądzie: dodaj zrzut ekranu (przed i po).
- Mały PR jest lepszy niż wielki. Coś, co da się przejrzeć w 15 minut, wejdzie szybciej.
- Jeśli PR nie jest gotowy, otwórz go jako **Draft**.

Zasady review:

- Każdy PR potrzebuje **1 zatwierdzenia** od opiekuna projektu (lista w pliku `CODEOWNERS` w danym repo) i zielonego CI.
- Nie mergujesz własnego PR-a bez review. Ustawienia repo i tak na to nie pozwolą.
- Review dotyczy kodu, nie osoby. „Ta funkcja robi dwie rzeczy, rozbijmy ją” jest OK. „Co to za kod” nie jest.
- Odpowiedz na każdy komentarz: popraw albo napisz, czemu zostawiasz. Rozwiązane wątki zamyka osoba, która je otworzyła.
- Opiekunowie starają się odpowiedzieć w ciągu tygodnia. Wszyscy chodzimy do szkoły, więc w czasie sprawdzianów i matur może to trwać dłużej. Jeśli nic się nie dzieje przez 7 dni, śmiało oznacz opiekuna w komentarzu.
- Mergujemy przez **Squash and merge**, więc historia gałęzi domyślnej ma jeden commit na PR. Tytuł PR-a staje się tytułem commita, dlatego też trzyma się formatu `typ: opis`.

> [!IMPORTANT]
> **Narzędzia AI** (Copilot, Claude, ChatGPT itp.) są dozwolone, ale to ty odpowiadasz za PR. Kod z AI przyjmujemy tylko wtedy, gdy:
> - **jest sprawdzony**: przeczytałeś każdą linijkę, odpaliłeś to u siebie i działa (opiekun w swoim projekcie może zamiast tego pójść ścieżką opisaną niżej),
> - **jest dobrze skomentowany**: tam, gdzie coś nie jest oczywiste, komentarz mówi *dlaczego* tak,
> - **rozumiesz go**: na pytanie „czemu tak?” odpowiadasz ty, a nie „bo AI tak napisało”.
>
> Jeśli spora część kodu jest wygenerowana, napisz to w opisie PR-a, żeby recenzent wiedział, na co patrzeć uważniej. Kompletny slop (setki linijek wklejonych bez czytania, wymyślone API, martwy kod, komentarze typu `// tu dodaj logikę`) zamykamy bez review.

**Ścieżka dla opiekunów.** Opiekun projektu nie musi czytać każdej linijki kodu z AI w swoim projekcie, jeśli PR spełnia wszystkie punkty:

- AI pracowało według zasad repo (`AGENTS.md`, `CLAUDE.md` albo `CONTRIBUTING.md`), a PR robi jedną rzecz,
- testy, lint i sprawdzanie typów przechodzą na kodzie połączonym z aktualną gałęzią domyślną, a wyniki są w opisie PR-a,
- poprawka błędu ma test, który bez niej nie przechodzi,
- opis mówi wprost, że kod napisało AI, czego nikt nie przeczytał i czego nie sprawdzono,
- przy logowaniu, uprawnieniach, danych uczniów i migracjach bazy ktoś zrobił osobne review całej zmiany: człowiek albo AI w nowej sesji, a jego wynik jest w PR-ze,
- opiekun wie, co zmiana robi i jak ją cofnąć, i bierze za nią odpowiedzialność.

Nie zaznaczaj, że coś przeczytałeś, jeśli tego nie zrobiłeś. Ta ścieżka nie zastępuje zatwierdzenia PR-a ani zielonego CI.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/zakaz.svg" width="28" height="28" alt="">&nbsp;Czego nie wrzucamy do repo

- plików `.env`, haseł, tokenów, kluczy API, kluczy prywatnych (`jwks.json`, `*.pem`)
- baz danych z prawdziwymi danymi i zrzutów (`*.db`, `*.sql` z danymi uczniów)
- prawdziwych adresów e-mail, nazwisk ani zdjęć uczniów, którzy się na to nie zgodzili
- zdjęć, portretów i karykatur prawdziwych nauczycieli i uczniów bez ich zgody (też jako avatary botów czy naklejki)
- fontów, grafik i dźwięków, których licencja nie pozwala ich rozpowszechniać (fonty komercyjne, „tylko do użytku osobistego”, rzeczy z płatnych paczek). Fonty z Google Fonts na OFL są w porządku
- folderów `node_modules`, `dist`, `.venv` i innych rzeczy, które da się wygenerować

> [!WARNING]
> Jeśli coś takiego przypadkiem wypchniesz, **nie** próbuj tego po cichu usuwać. Napisz od razu do opiekunów (patrz [SECURITY.md](SECURITY.md)). Usunięcie pliku nie usuwa go z historii, więc sekret trzeba unieważnić i wygenerować nowy.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/terminal.svg" width="28" height="28" alt="">&nbsp;Jak uruchomić poszczególne projekty

Każdy projekt ma swoje wymagania i instrukcję:

| Repo | Gdzie szukać instrukcji | W skrócie |
|---|---|---|
| [gorkaapi](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/gorkaapi) | `CONTRIBUTING.md`, `README.md` | Node 22 (`.nvmrc`), PostgreSQL (albo `docker compose up`) |
| [gorkaguesser-recoded](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/gorkaguesser-recoded) | `CONTRIBUTING.md`, `README.md` | Node 20.19+, PostgreSQL, Prisma. Repo ma nową historię od 19.12.2026: stary klon usuń i sklonuj od nowa |
| [radio-gorka-v2](https://github.com/daniel-kub/radio-gorka-v2) | `CONTRIBUTING.md`, `README.md` | Python 3.10+, Node 18+, MySQL albo MariaDB |
| [GorkaGazetkaElektroniczna](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/GorkaGazetkaElektroniczna) | `CONTRIBUTING.md`, `README.md` | Node 20+, Electron. Sam podgląd w przeglądarce: `npm run dev:web` |
| [gorkasklep](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/gorkasklep) | `README.md` | Node 20+, Expo: `npm install`, potem `npm start` (Android, iOS albo web) |

Jeśli instrukcja w repo jest nieaktualna albo coś nie działa, to też jest błąd. Zgłoś go albo popraw, PR z `docs:` jest bardzo mile widziany.

---

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/english.svg" width="28" height="28" alt="">&nbsp;English summary

- Questions go to [Discussions](https://github.com/orgs/Gorka-Dev-Szkola-im-ks-prof-Tischnera/discussions), security problems go through private reporting (see [SECURITY.md](SECURITY.md)), never public issues.
- Pick an issue labelled `good first issue` or `help wanted`, comment that you are taking it. Unclaimed after 2 weeks of silence, it goes back to the pool.
- Fork, branch as `type/short-description`, open a PR against the default branch (`main` or `master`).
- Commits follow simplified Conventional Commits: `feat:`, `fix:`, `docs:`, `style:`, `refactor:`, `test:`, `chore:`. Polish or English, just be consistent within a PR.
- Every PR needs 1 approval from a project maintainer (see `CODEOWNERS`) and passing CI. We squash-merge.
- AI tools are fine, but you must read, test and understand everything you submit, and comment the parts that are not obvious. Maintainers may skip the line by line read in their own project if the PR meets every point of the maintainer path (*Ścieżka dla opiekunów*) above. Unreviewed AI slop gets closed.
- Never commit `.env` files, keys, or real student data. If you do by accident, tell a maintainer right away so the secret can be rotated.
- How to run each project is in that repo's own `CONTRIBUTING.md` or `README.md`.
