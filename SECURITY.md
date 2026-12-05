<p align="center"><img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/headers/security.svg?v=2" alt="Bezpieczeństwo" width="100%"></p>

Nasze aplikacje działają w prawdziwej szkole i trzymają dane prawdziwych uczniów: adresy e-mail, klasy, hasła (w postaci skrótów), wyniki z gier, prośby do radia. Dlatego dziury w zabezpieczeniach traktujemy poważnie i prosimy o zgłaszanie ich prywatnie.

*English version below.*

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/klodka.svg?v=2" width="28" height="28" alt="">&nbsp;Jak zgłosić podatność

> [!CAUTION]
> **Nie zakładaj publicznego issue, nie pisz o tym w Dyskusjach ani na grupie klasowej.** Publiczny opis dziury to instrukcja dla każdego, kto chce ją wykorzystać, zanim zdążymy ją załatać.

Zamiast tego:

1. Wejdź do repozytorium, którego dotyczy problem.
2. Kliknij zakładkę **Security**.
3. Kliknij **Report a vulnerability** (zgłoś podatność).
4. Wypełnij formularz. Zgłoszenie widzisz tylko ty i opiekunowie tego repozytorium.

Bezpośredni link ma postać:
`https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/<repo>/security/advisories/new`

Jeśli nie wiesz, którego repo dotyczy problem (np. coś na styku logowania i aplikacji), wybierz [gorkaapi](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/gorkaapi/security/advisories/new). Przeniesiemy zgłoszenie, gdzie trzeba.

Jeśli przycisk **Report a vulnerability** nie jest widoczny, podejdź do któregoś z opiekunów w szkole albo załóż issue z szablonu [„Prośba o prywatny kontakt”](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/issues/new?template=contact.yml), **bez szczegółów**.

### Co warto napisać w zgłoszeniu

- którego projektu i której wersji (gałąź, commit) dotyczy problem
- co da się zrobić dzięki tej dziurze (np. „zalogować się jako inny uczeń”, „zobaczyć współrzędne panoramy przed zgadnięciem”)
- kroki, żeby to odtworzyć na **lokalnej** kopii projektu
- jeśli masz pomysł na poprawkę, opisz go albo dołącz łatkę

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/zegar.svg?v=2" width="28" height="28" alt="">&nbsp;Co się dzieje dalej

Jesteśmy uczniami, nie firmą z dyżurem 24/7, ale:

- postaramy się potwierdzić, że widzimy zgłoszenie, w ciągu **7 dni**
- poważne sprawy (wyciek danych, przejęcie konta, logowanie bez hasła) poprawiamy przed wszystkim innym
- po naprawie publikujemy advisory w zakładce Security i, jeśli chcesz, wpisujemy cię jako osobę, która znalazła problem

Jeśli przez 14 dni nikt nie odpowie, przypomnij się w zgłoszeniu albo powiedz o tym nauczycielowi, który jest właścicielem organizacji.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/cel.svg?v=2" width="28" height="28" alt="">&nbsp;Co obejmuje ta polityka

**Tak:**

- kod we wszystkich repozytoriach organizacji Górka Dev
- działające wdrożenia tych projektów, ale tylko w zakresie opisanym niżej w „Zasadach testowania”:
  - logowanie „Zaloguj przez GorkaAPI” (gorkaapi)
  - GórkaGuesser
  - radiogorka.pl i jego API
  - panel admina Gazetki dostępny w szkolnej sieci
- przypadkowo opublikowane sekrety (klucze, hasła, tokeny) w repozytoriach albo ich historii

**Nie:**

- serwisy innych firm, z których korzystamy (YouTube Music, Railway, Resend, Cloudflare, GitHub). Problemy z nimi zgłaszaj ich twórcom.
- systemy szkoły, których nie robimy (e-dziennik, szkolna sieć Wi-Fi, strona szkoły, komputery w pracowniach). Takie sprawy zgłaszaj administratorowi szkoły.
- ataki DoS, spam, zalewanie formularzy
- socjotechnika wobec uczniów, nauczycieli czy opiekunów
- fizyczny dostęp do komputera z kioskiem albo do pokoju radia
- brakujące nagłówki czy „najlepsze praktyki” bez pokazania realnego skutku. Takie rzeczy możesz zgłosić jako zwykłe issue z etykietą `security`.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/kolba.svg?v=2" width="28" height="28" alt="">&nbsp;Zasady testowania

To są systemy, z których codziennie korzystają uczniowie naszej szkoły. Dlatego:

- **Testuj na lokalnej kopii.** Każdy projekt da się uruchomić u siebie z testową bazą danych. Instrukcja jest w README.
- **Nie testuj na produkcji** z użyciem prawdziwych kont i danych. Nie loguj się na cudze konta, nie zgaduj haseł, nie pobieraj danych innych uczniów.
- Jeśli przypadkiem trafisz na cudze dane, **przestań**, nie zapisuj ich, nikomu ich nie pokazuj i napisz o tym w zgłoszeniu.
- Nie zmieniaj ani nie usuwaj niczego w działających systemach (wyników, próśb, ogłoszeń, kont).
- Nie publikuj szczegółów, dopóki poprawka nie zostanie wdrożona i nie umówimy się co do ujawnienia.

> [!NOTE]
> Jeśli działasz w dobrej wierze i trzymasz się tych zasad, nie będziemy mieć do ciebie pretensji o samo szukanie dziur. Wręcz przeciwnie, dziękujemy. Pamiętaj jednak, że my nie możemy zdecydować za szkołę ani za prawo: wejście na cudze konto albo grzebanie w prawdziwych danych to coś zupełnie innego niż zgłoszenie błędu.

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/tag.svg?v=2" width="28" height="28" alt="">&nbsp;Wspierane wersje

Poprawki bezpieczeństwa robimy tylko na gałęzi domyślnej każdego repozytorium (`main` albo `master`). Starsze wersje i forki nie są wspierane.

---

## <img src="https://raw.githubusercontent.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/.github/main/profile/assets/icons/english.svg?v=2" width="28" height="28" alt="">&nbsp;English

Please report security issues **privately**: open the affected repository, go to **Security > Report a vulnerability**, and fill in the form. Do not open public issues or discussions about vulnerabilities. If you are unsure which repo is affected, use [gorkaapi](https://github.com/Gorka-Dev-Szkola-im-ks-prof-Tischnera/gorkaapi/security/advisories/new).

In scope: code in this organization's repositories, our own deployments (the "Zaloguj przez GorkaAPI" login, GórkaGuesser, radiogorka.pl, the kiosk admin panel), and leaked secrets. Out of scope: third-party services, the school's own IT systems, DoS, social engineering, physical access.

These are live school systems used by real students. Test against a local copy only. Do not use real accounts, do not access other people's data, do not modify anything in production. If you stumble on personal data, stop and tell us. We are students and aim to acknowledge reports within 7 days. Only the default branch of each repository gets security fixes.
