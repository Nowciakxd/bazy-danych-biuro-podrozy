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
- **Dokumentacja (LaTeX / Overleaf):** projekt konceptualny, przejście ERD → model relacyjny, normalizacja, 12 kwerend w algebrze relacyjnej oraz analiza zakleszczeń (*deadlock*) i poziomów izolacji w Oracle.

## Zawartość repozytorium
| Plik / folder | Opis |
|---|---|
| `Dzieło w1.dmd` + `Dzieło w1/` | Projekt w Oracle SQL Developer Data Modeler (model logiczny ERD oraz poprawiony model relacyjny w 3NF) |
| `Minimalizacja.xlsx` | Pełna normalizacja bazy danych: `0NF -> 1NF -> 2NF -> 3NF` |
| `Diagram_opis_i_zaleznosci_3_Transfery.xlsx` | Opis tabel, kluczy i zależności funkcyjnych |
| `Diagram opis.xlsx` | Roboczy opis encji i atrybutów |
| `Rozszerzona_wersja_projektu_umlet.uxf` | Diagram przypadków użycia (UMLet) |
| `Diagram_hierarchi_procesów.uxf` | Diagram hierarchii procesów (UMLet) |
| `Pierwszy_projekt_umleta.uxf` | Wstępny diagram UMLet (wersja archiwalna) |
| `Diagram logiczny.png`, `Diagram relacyjny po.png`, `Diagram hierarchi procesów.png`, `Diagram którego nazwy zawsze nie pamiętam.png` | Wyeksportowane diagramy do dokumentacji |
| `main_v4.tex` + `Dokumentacja_v4_podglad.pdf` | Aktualny kod dokumentacji LaTeX (uproszczony język, pełne Części I i II) + podgląd PDF |
| `main_v3.tex` + `Dokumentacja_v3_podglad.pdf` | Wcześniejsza pełna wersja dokumentacji (Części I i II) |
| `main_v2.tex` + `Dokumentacja_v2_podglad.pdf` | Wersja dokumentacji zakończona na etapie normalizacji (`I.1–II.4`) |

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
