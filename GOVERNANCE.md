<p align="center"><img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/headers/governance.svg" alt="Jak działa organizacja" width="100%"></p>

Górka Dev to grupa uczniów, która robi oprogramowanie dla własnej szkoły. Największy problem takich grup jest prosty: autorzy kończą szkołę, a projekty umierają razem z ich kontami. Ten dokument jest po to, żeby u nas tak nie było.

*English summary at the bottom.*

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/ludzie.svg" width="28" height="28" alt="">&nbsp;Role

| Rola | Kto | Co może |
|---|---|---|
| **Właściciel** (*Owner* w GitHubie) | 2 do 4 osób, w tym, jeśli się da, nauczyciel | wszystko: ustawienia organizacji, dodawanie i usuwanie ludzi, przenoszenie i archiwizacja repozytoriów, sekrety |
| **Opiekun projektu** (*maintainer*) | 1 do 3 osób na projekt | review i merge PR-ów, zarządzanie issues i etykietami, wydania, ustawienia swojego repo (rola *Maintain*) |
| **Współtwórca** (*contributor*) | każdy, kto wysłał PR | forki, PR-y, issues, Dyskusje. Członkowie zespołu `contributors` mają rolę *Triage*: mogą nadawać etykiety i przypisywać issues, ale kod dalej wysyłają z forków |

Obecny skład widać w zakładce **People** organizacji i w zakładce **Teams** (zespoły `owners`, `maintainers`, zespół każdego projektu, `contributors`). Opiekunowie każdego projektu są wpisani do pliku `.github/CODEOWNERS` w jego repo, więc GitHub sam prosi ich o review.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/gwiazda.svg" width="28" height="28" alt="">&nbsp;Jak zostać opiekunem projektu

Nie ma egzaminu. Liczy się to, że ktoś już de facto opiekuje się projektem.

1. Masz co najmniej **3 zmergowane PR-y** w danym projekcie albo podobny wkład w inny sposób (review, porządne issues, dokumentacja, grafiki).
2. Działasz w projekcie od co najmniej **miesiąca**.
3. Obecny opiekun projektu albo właściciel zgłasza cię w Dyskusjach w kategorii *Rekrutacja*. Możesz też zgłosić się sam.
4. Przez **7 dni** każdy członek organizacji może zgłosić uwagi. Jeśli nikt z opiekunów tego projektu ani właścicieli nie zgłosi sprzeciwu, właściciel dodaje cię do zespołu projektu z rolą *Maintain* i do `CODEOWNERS`.

Nie ma limitu wieku ani klasy. Pierwszoklasista może opiekować się projektem, jeśli go ogarnia.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/przekazanie.svg" width="28" height="28" alt="">&nbsp;Przekazanie projektów przed maturą

> [!IMPORTANT]
> To jest najważniejsza część tego dokumentu.
>
> **Zasada stała:** organizacja ma zawsze **co najmniej 2 właścicieli**, i co najmniej jeden z nich nie kończy szkoły w tym samym roku co reszta. Jeśli tylko się da, jednym z właścicieli jest **nauczyciel**, bo nauczyciel nie „kończy szkoły”.

Każdy projekt ma zawsze co najmniej jednego opiekuna, który **nie** jest w klasie maturalnej. Jeśli nie ma takiej osoby, projekt jest oznaczony jako szukający opiekuna (etykieta `help wanted` na przypiętym issue „Szukamy opiekuna”) i ogłaszany w szkole.

**Kalendarz dla odchodzących roczników:**

| Kiedy | Co |
|---|---|
| **wrzesień** | właściciele robią przegląd: kto jest w klasie maturalnej, które projekty i które konta zewnętrzne (hosting, domeny, poczta) zależą od tych osób |
| **do końca stycznia** | każdy odchodzący opiekun ma wskazanego następcę i zaczyna z nim robić review razem |
| **do końca marca** | następca jest w zespole projektu z rolą *Maintain* i w `CODEOWNERS`. Odchodzący opiekun spisuje w `docs/` repo wszystko, co ma tylko w głowie: jak wdrożyć, gdzie są logi, co się zwykle psuje |
| **do końca kwietnia** | konta zewnętrzne są przeniesione (patrz niżej). Odchodzący właściciel przekazuje rolę *Owner* następcy, a jeśli nie ma następcy, nauczycielowi |
| **po maturze** | absolwenci mogą zostać w organizacji jako zwykli członkowie albo *outside collaborators* i dalej pomagać. Ich uprawnienia administracyjne są zdejmowane, chyba że sami chcą dalej opiekować się projektem i obecni właściciele się zgadzają |

**Konta zewnętrzne.** Kod na GitHubie to połowa projektu. Druga połowa to rzeczy typu: konto na Railway, domena `radiogorka.pl`, klucze do Resend, Cloudflare, bazy danych. Każdy projekt ma w swoim repo (np. w `docs/wdrozenie.md`) listę takich usług z informacją, **kto** ma do nich dostęp, ale **bez** haseł i kluczy. Nic nie może być zarejestrowane wyłącznie na prywatne konto jednej osoby, która kończy szkołę. Docelowo te usługi są na koncie zespołowym albo na koncie, do którego dostęp ma nauczyciel. Hasła przekazuje się osobiście albo przez menedżer haseł, nigdy przez GitHub.

**Przegląd dostępu co wrzesień.** Właściciele przechodzą przez listę członków i zespołów: usuwają osoby, które nie są już aktywne, sprawdzają, czy każdy projekt ma opiekuna i czy co najmniej dwóch właścicieli ma działające 2FA.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/waga.svg" width="28" height="28" alt="">&nbsp;Jak podejmujemy decyzje

- **Codzienne sprawy w projekcie** (czy zmergować PR, jak nazwać funkcję) decydują opiekunowie tego projektu. Wystarczy 1 zatwierdzenie w review.
- **Większe zmiany w projekcie** (zmiana frameworka albo bazy, usunięcie funkcji, z której ktoś korzysta, nowa zależność od płatnej usługi) idą najpierw do Dyskusji. Jeśli przez **7 dni** nikt z opiekunów projektu nie zgłosi sprzeciwu, zmiana jest przyjęta (tzw. *lazy consensus*).
- **Sprawy całej organizacji** (nowe repozytorium, zmiana tych zasad, nowy właściciel) też idą do Dyskusji na 7 dni. Decyzję zatwierdzają właściciele.
- **Spór, którego nie da się rozwiązać rozmową**: rozstrzygają właściciele zwykłą większością. Przy remisie decyduje nauczyciel-właściciel, a jeśli go nie ma, zostaje tak, jak jest.
- **Sprawy pilne** (wyciek danych, aplikacja leży, ktoś łamie kodeks postępowania): każdy właściciel albo opiekun może działać od razu, a potem opisuje, co zrobił.

Wszystko, co dotyczy danych uczniów albo tego, co aplikacje pokazują w szkole publicznie (gazetka na korytarzu, ekran w radiu), w razie wątpliwości konsultujemy z nauczycielem albo dyrekcją.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/plus.svg" width="28" height="28" alt="">&nbsp;Nowe projekty

Ktoś chce zrobić nowy projekt w organizacji albo przenieść tu swój? Opisuje go w Dyskusjach w kategorii *Nowy projekt*: co to ma robić, dla kogo, kto będzie opiekunem. Po 7 dniach bez sprzeciwu właściciel tworzy repo (albo przyjmuje je transferem) i zespół projektu, a projekt trafia do [PROJEKTY.md](PROJEKTY.md) i na stronę organizacji.

Całą drogę krok po kroku, minimum, które ma każde repo, i checklistę przed upublicznieniem opisuje [NOWY-PROJEKT.md](NOWY-PROJEKT.md).

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/archiwum.svg" width="28" height="28" alt="">&nbsp;Archiwizacja

Projekt archiwizujemy (Settings > General > Danger Zone > *Archive this repository*), gdy:

- przez **12 miesięcy** nie było w nim żadnego zmergowanego PR-a i nie ma opiekuna, albo
- szkoła przestała z niego korzystać i nikt nie chce go rozwijać, albo
- został zastąpiony nowszą wersją (tak jak stary gorkaguesser przez gorkaguesser-recoded).

Procedura:

1. Ktoś proponuje archiwizację w Dyskusjach.
2. **14 dni** na sprzeciw albo zgłoszenie się nowego opiekuna.
3. Jeśli nikt się nie zgłosi: opiekun dopisuje na górze README notkę, że projekt jest zarchiwizowany i dlaczego, zamyka otwarte PR-y z podziękowaniem, wyłącza działające wdrożenie (i usuwa jego sekrety), zmienia status w [PROJEKTY.md](PROJEKTY.md) na *archiwum*, a właściciel archiwizuje repo.

> [!NOTE]
> **Nie usuwamy repozytoriów.** Zarchiwizowane repo jest tylko do odczytu, ale kod zostaje i można je w każdej chwili odarchiwizować, jeśli ktoś z młodszego rocznika chce do niego wrócić. Usunąć repo można tylko wtedy, gdy zawiera dane, których nie wolno publikować, i nie da się tego naprawić inaczej.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/olowek.svg" width="28" height="28" alt="">&nbsp;Zmiana tych zasad

Ten dokument zmienia się przez pull request w repozytorium `.github`, po 7 dniach dyskusji, za zgodą większości właścicieli.

---

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/english.svg" width="28" height="28" alt="">&nbsp;English summary

- **Roles:** owners (2 to 4 people, ideally including a teacher; full admin), project maintainers (1 to 3 per project; review, merge, triage, *Maintain* role), contributors (anyone who sends a PR).
- **Becoming a maintainer:** about 3 merged PRs or equivalent work, at least a month of activity, a nomination in Discussions, 7 days without objection.
- **Graduation handover:** there are always at least 2 owners, one of whom is not graduating that year, ideally a teacher. Every project has a maintainer who is not in the final year. Successors are named by January, given access by March; external accounts (hosting, domains, API keys) are moved off graduating students' personal accounts by April. Access is reviewed every September.
- **Decisions:** maintainers decide day-to-day; bigger changes go through Discussions with 7 days of lazy consensus; owners settle disputes by majority.
- **New projects:** proposed in Discussions (category *Nowy projekt*), 7 days for objections; the full process and checklist are in [NOWY-PROJEKT.md](NOWY-PROJEKT.md), and every project's status is in [PROJEKTY.md](PROJEKTY.md).
- **Archiving:** after 12 months without merged PRs and no maintainer, or when replaced or no longer used; 14 days notice in Discussions. We archive, we do not delete.
