# Bazy danych — Projekt nr 5: Biuro Podróży

Projekt relacyjnej bazy danych wspomagającej obsługę biura podróży realizowany w ramach przedmiotu **Bazy danych** (Politechnika Rzeszowska, Zakład Systemów Złożonych).

## Zespół projektowy
- **Kacper Nowak** (`184269`)
- **Maciej Mietła** (`184261`)
- **Kacper Nykiel** (`184270`)
- **Grupa:** `L5` | **Rok studiów:** `2`
- **Prowadzący:** mgr inż. Bartosz Kowal

## Zakres projektu
- **Model konceptualny (ERD):** 16 encji i 18 związków (notacja Barkera, Oracle SQL Developer Data Modeler).
- **Model logiczny i normalizacja do 3NF:** 27 tabel (16 tabel głównych + 11 tabel łączących) oraz 29 kluczy obcych, pełne przejście `0NF -> 1NF -> 2NF -> 3NF`.
- **Dokumentacja (LaTeX / Overleaf):** projekt konceptualny (wymagania, przypadki użycia UML, hierarchia procesów, DFD, ERD), projekt logiczny (schemat relacyjny, normalizacja do 3NF, 12 kwerend w algebrze relacyjnej, analiza zakleszczeń i blokad) oraz projekt implementacyjny (Oracle Database Free, skrypty SQL, wyniki kwerend, testy integralności i współbieżności).
- **Implementacja SQL (Oracle Database Free):** komplet 5 skryptów w katalogu `Wymagane pliki sql/` — struktura DDL (27 tabel, 29 FK, ograniczenia `PK`/`FK`/`UNIQUE`/`NOT NULL`/`CHECK`, 9 indeksów), dane testowe (134 wiersze), 12 kwerend SQL, testy integralności oraz scenariusze zakleszczeń i blokad transakcyjnych.

## Zawartość repozytorium
| Plik / folder | Opis |
|---|---|
| `Logiczny_i_relacyjny.dmd` + `Logiczny_i_relacyjny/` | Projekt w Oracle SQL Developer Data Modeler (model logiczny ERD oraz poprawiony model relacyjny w 3NF) |
| `Minimalizacja.xlsx` | Pełna normalizacja bazy danych: `0NF -> 1NF -> 2NF -> 3NF` |
| `Diagram_opis_i_zaleznosci_3_Transfery.xlsx` | Opis tabel, kluczy i zależności funkcyjnych |
| `Opisy_encji_i_atrybutów.xlsx` | Opis wszystkich 16 encji, atrybutów i 18 związków ERD |
| `Wytyczne projektu.pdf` | Wytyczne projektowe z przedmiotu Bazy danych |
| `Diagram_przypadków_użycia.uxf` | Diagram przypadków użycia (UMLet) |
| `Diagram_hierarchi_procesów.uxf` | Diagram hierarchii procesów (UMLet) |
| `Diagram_DFD.drawio` | Edytowalny plik źródłowy diagramów DFD (Poziom 0 i 1 — draw.io) |
| `Zdjęcia w overleaf/` | Wyeksportowane diagramy PNG do Overleaf (`Diagram przypadków użycia.png`, `Diagram hierarchi procesów.png`, `Diagram DFD poziom 0.png`, `Diagram DFD poziom 1.png`, `Diagram logiczny.png`, `Diagram relacyjny.png`, `Diagram relacyjny po.png`) |
| `Wymagane pliki sql/` | Komplet 5 skryptów Oracle SQL: `01_Utworzenie_bazy_danych.sql` (DDL), `02_Wprowadzenie_wartości.sql` (DML), `03_Kwerendy.sql` (`K1`–`K12`), `04_testy_integralności.sql` (testy integralności) oraz `05_deadlock.sql` (zakleszczenia, blokady i izolacja transakcji) |
| `main_v4.tex` | Aktualny kod dokumentacji LaTeX (kompletne Części I, II i III, wnioski, literatura i załączniki) |
| `docker-compose.yml` | Konfiguracja kontenera Oracle Database Free (`oracle-biuro`) do uruchomienia bazy lokalnie |

## Uruchomienie bazy danych (Docker + DBeaver)
1. Włącz **Docker Desktop** i uruchom kontener z głównego folderu projektu:
   ```bash
   docker compose up -d
   ```
   *(Sprawdzenie gotowości bazy: `docker ps` — status `healthy` lub `docker logs -f oracle-biuro` do komunikatu `DATABASE IS READY TO USE!`.)*
2. Połącz się w **DBeaverze** (`New Database Connection -> Oracle`):
   - **Host:** `localhost`, **Port:** `1521`
   - **Database (Service Name):** `FREEPDB1`
   - **Username:** `SYSTEM`, **Password:** `Biuro123`
3. Utwórz konto robocze projektu `biuro` (w edytorze SQL):
   ```sql
   CREATE USER biuro IDENTIFIED BY Biuro123;
   GRANT CONNECT, RESOURCE, UNLIMITED TABLESPACE TO biuro;
   ```
4. Utwórz nowe połączenie w DBeaverze na konto `biuro` / `Biuro123` (`FREEPDB1`) i uruchom skrypty z katalogu `Wymagane pliki sql/` w kolejności:
   1. `01_Utworzenie_bazy_danych.sql` — utworzenie 27 tabel, ograniczeń i indeksów,
   2. `02_Wprowadzenie_wartości.sql` — załadowanie danych testowych (134 wiersze),
   3. `03_Kwerendy.sql` — wykonanie 12 kwerend SQL (`K1`–`K12`),
   4. `04_testy_integralności.sql` — uruchomienie testów integralności (testy negatywne wykonywać pojedynczo),
   5. `05_deadlock.sql` — demonstracja zakleszczeń, izolacji `READ COMMITTED` i blokady `SELECT ... FOR UPDATE NOWAIT` w dwóch sesjach w trybie *Manual Commit*.

## Szybka ściągawka pracy z Git (dla zespołu)
```bash
# 1. Pobranie repozytorium na swój komputer (jednorazowo)
git clone https://github.com/Nowciakxd/bazy-danych-biuro-podrozy.git

# 2. Przed rozpoczęciem pracy — pobierz najnowsze zmiany
git pull

# 3. Po zapisaniu zmian — dodaj, opisz i wyślij na GitHub
git status
git add .
git commit -m "Krótki opis zmian, np. Dodanie skryptu DDL Oracle"
git push
```
