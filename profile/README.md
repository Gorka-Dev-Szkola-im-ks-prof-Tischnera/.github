<div align="center">

# Górka Dev

**Projekty uczniów Technikum w Rabce (Szkoła im. ks. prof. Tischnera), pisane dla naszej szkoły.**

Logowanie, gra, radio, gazetka na korytarzu. Wszystko open source, żeby kolejne roczniki mogły to rozwijać, kiedy obecni autorzy skończą szkołę.

[Dyskusje](https://github.com/orgs/Gorka-Dev-Szkola-im-ks-prof-Tischnera/discussions) ·
[Jak pomóc](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/blob/HEAD/CONTRIBUTING.md) ·
[Zasady](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/blob/HEAD/CODE_OF_CONDUCT.md) ·
[Bezpieczeństwo](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/blob/HEAD/SECURITY.md)

</div>

---

## Projekty

| Projekt | Co to jest | Stack | Status |
|---|---|---|---|
| [**gorkaapi**](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/gorkaapi) | Szkolny dostawca logowania OAuth 2.0 / OpenID Connect. Uczeń raz potwierdza szkolny e-mail, a potem loguje się do innych szkolnych aplikacji przyciskiem „Zaloguj przez Górka”. | ![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?logo=typescript&logoColor=white) ![Express](https://img.shields.io/badge/Express_5-000000?logo=express&logoColor=white) ![OpenID](https://img.shields.io/badge/OpenID_Connect-F78C40?logo=openid&logoColor=white) ![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?logo=postgresql&logoColor=white) | beta: backend gotowy, interfejs w drodze |
| [**gorkaguesser-recoded**](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/gorkaguesser-recoded) | GórkaGuesser: gra w stylu GeoGuessr na panoramach 360° naszej szkoły. Patrzysz na korytarz i zgadujesz na planie piętra, gdzie jesteś. Tryb solo, versus na żywo, sklep i battle pass. | ![Next.js](https://img.shields.io/badge/Next.js_16-000000?logo=nextdotjs&logoColor=white) ![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?logo=typescript&logoColor=white) ![Prisma](https://img.shields.io/badge/Prisma-2D3748?logo=prisma&logoColor=white) ![Socket.io](https://img.shields.io/badge/Socket.io-010101?logo=socketdotio&logoColor=white) | działa |
| [**radio-gorka-v2**](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/radio-gorka-v2) | System próśb muzycznych dla szkolnego radia ([radiogorka.pl](https://radiogorka.pl)). Uczniowie proponują utwory i głosują, DJ-e decydują, co leci. | ![Vue](https://img.shields.io/badge/Vue_3-4FC08D?logo=vuedotjs&logoColor=white) ![FastAPI](https://img.shields.io/badge/FastAPI-009688?logo=fastapi&logoColor=white) ![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white) ![MySQL](https://img.shields.io/badge/MySQL%20%2F%20MariaDB-4479A1?logo=mysql&logoColor=white) | działa |
| [**GorkaGazetkaElektroniczna**](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/GorkaGazetkaElektroniczna) | Elektroniczna gazetka na monitor przy korytarzu: wielki licznik do końca lekcji, ogłoszenia, pogoda. Działa jako kiosk w Electronie, a [podgląd w przeglądarce](https://gorka-dev-szkola-im-ks-prof-tischnera.github.io/GorkaGazetkaElektroniczna/) jest na GitHub Pages. | ![Electron](https://img.shields.io/badge/Electron-47848F?logo=electron&logoColor=white) ![React](https://img.shields.io/badge/React-20232A?logo=react&logoColor=61DAFB) ![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?logo=typescript&logoColor=white) ![Vite](https://img.shields.io/badge/Vite-646CFF?logo=vite&logoColor=white) | działa |
| [**gorkasklep**](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/gorkasklep) | Planowany szkolny sklep. Na razie tylko pomysł i puste repo, więc to dobry moment, żeby dołączyć i mieć wpływ na to, jak będzie wyglądał. | ![TBD](https://img.shields.io/badge/stack-do_ustalenia-lightgrey) | planowany |

Część aplikacji łączy się ze sobą: radio i GórkaGuesser mają opcjonalne logowanie przez **gorkaapi**, więc jeśli robisz nową szkolną aplikację, możesz od razu podpiąć „Zaloguj przez Górka”.

## Jak dołączyć

1. Załóż konto na GitHubie (jeśli jeszcze nie masz) i włącz weryfikację dwuetapową (2FA). Organizacja tego wymaga: bez 2FA nie dostaniesz dostępu do niczego, co jest tylko dla członków.
2. Przeczytaj [CONTRIBUTING.md](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/blob/HEAD/CONTRIBUTING.md) i [zasady](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/blob/HEAD/CODE_OF_CONDUCT.md).
3. Wybierz projekt i poszukaj issue z etykietą **`good first issue`**. Napisz w komentarzu, że je bierzesz.
4. Zrób forka, napraw, wyślij pull request. Ktoś z opiekunów projektu zrobi review.
5. Po kilku PR-ach możesz poprosić o dołączenie do organizacji (napisz w [Dyskusjach](https://github.com/orgs/Gorka-Dev-Szkola-im-ks-prof-Tischnera/discussions) albo zagadaj kogoś w szkole). Szczegóły w [GOVERNANCE.md](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/blob/HEAD/GOVERNANCE.md).

Nie musisz umieć programować, żeby pomóc. Przydają się też zdjęcia panoram, grafiki, teksty, testowanie na telefonie i zgłaszanie błędów.

## Pytania i pomysły

Wszystko, co nie jest konkretnym błędem, wrzucaj do [Dyskusji](https://github.com/orgs/Gorka-Dev-Szkola-im-ks-prof-Tischnera/discussions):

- **Pytania**: nie działa ci coś przy uruchamianiu, nie wiesz, od czego zacząć.
- **Pomysły**: nowa funkcja, nowy projekt dla szkoły.
- **Pokaz**: zrobiłeś coś fajnego na bazie naszego kodu, pochwal się.

## Zasady w skrócie

- Szanujemy się nawzajem. Pełna wersja: [kodeks postępowania](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/blob/HEAD/CODE_OF_CONDUCT.md).
- Dziury w zabezpieczeniach zgłaszamy prywatnie, nigdy w publicznym issue. Zobacz [SECURITY.md](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/blob/HEAD/SECURITY.md).
- Nie testujemy na produkcji z prawdziwymi danymi uczniów. Do testów jest lokalna kopia.
- Żadnych haseł, kluczy API ani plików `.env` w repozytorium.
- Każda zmiana wchodzi przez pull request z review.

## Kto to prowadzi

Organizację prowadzą uczniowie (z pomocą nauczycieli). Nie jest to oficjalny dział szkoły, tylko grupa ludzi, którzy lubią coś budować. Kto kończy szkołę, przekazuje swoje projekty młodszym rocznikom, żeby nic nie umarło po maturze. Jak to działa, opisuje [GOVERNANCE.md](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/blob/HEAD/GOVERNANCE.md).

---

**In English:** Górka Dev is a student-run group at a technical high school in Rabka, Poland. We build software for our own school: a single sign-on provider (gorkaapi), a GeoGuessr-style game on 360° photos of the building, a song request system for the school radio, and a hallway kiosk newsletter. Everything is open source so younger students can keep the projects alive after we graduate. The code and docs are mostly in Polish, but issues and pull requests in English are welcome. Start with a `good first issue` and say hi in [Discussions](https://github.com/orgs/Gorka-Dev-Szkola-im-ks-prof-Tischnera/discussions).
