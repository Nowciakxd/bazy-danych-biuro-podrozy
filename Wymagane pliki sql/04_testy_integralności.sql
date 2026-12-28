-- 04_integrity_tests.sql (uruchamiac pojedynczo i zapisac kody bledow ORA-*)
-- Poprawne: rezerwacja bez ubezpieczenia (NULL) jest dozwolona
INSERT INTO Rezerwacja VALUES (199, 202699, DATE '2026-06-15', 1, 1, 1, NULL);
ROLLBACK;

-- Naruszenie PK (duplikat Id_oferty) -> ORA-00001
INSERT INTO Oferta VALUES (1, 1000, 'PLN', 'Test', 'Test', NULL);

-- Naruszenie FK (nieistniejacy Id_oferty) -> ORA-02291
INSERT INTO Rezerwacja VALUES (200, 202698, DATE '2026-06-15', 1, 9999, 1, NULL);

-- Naruszenie UNIQUE (duplikat PESEL) -> ORA-00001
INSERT INTO Klient VALUES (99, 'Test', 'Test', '98051201234', '+48600000000', 'Rzeszow', DATE '1999-01-01', NULL);

-- Naruszenie NOT NULL -> ORA-01400
INSERT INTO Ulga VALUES (99, NULL, DATE '2028-01-01');

-- Naruszenie CHECK (Stopien poza 1..3) -> ORA-02290
INSERT INTO Ubezpieczenie VALUES (99, 'Zly', 5, 100, 'PLN', NULL);

-- ============================================================================
-- PROPOZYCJA NOWEGO / ROZBUDOWANEGO KODU PONIZEJ (do porownania z powyzsza wersja)
-- ============================================================================
-- Co zmieniono / dodano wzgledem pierwotnej wersji powyzej:
--   1. Dodano wiecej PRZYPADKOW POPRAWNYCH (positive tests) — wytyczne (II.3)
--      wymagaja testow zarowno przypadkow poprawnych, jak i celowych prob
--      naruszenia dla PK, FK, UNIQUE, NOT NULL oraz CHECK. Kazdy test pozytywny
--      konczy sie poleceniem ROLLBACK, aby nie zasmiecac bazy danych testowych.
--   2. Dodano brakujacy test klucza obcego przy USUWANIU rekordu nadrzednego
--      (DELETE na tabeli Oferta, do ktorej odwoluje sie Rezerwacja -> ORA-02292).
--   3. Dodano test zlozonego klucza glownego w tabeli asocjacyjnej
--      (Oferta_Wycieczka -> ORA-00001).
--   4. Dodano testy pozostalych ograniczen CHECK zdefiniowanych w
--      01_Utworzenie_bazy_danych.sql (Cena <= 0, Liczba_osob <= 0,
--      Data_przylotu < Data_odlotu, Data_zatrudnienia < Data_urodzenia,
--      niedozwolona wartosc Typ_operacji w Lot_Lotnisko -> ORA-02290).
--   5. Przy kazdym tescie podano dokladna nazwe ograniczenia z 01_Utworzenie_bazy_danych.sql
--      oraz wyjasnienie, co sprawdza komenda.
-- UWAGA: Testy negatywne (naruszenia) nalezy uruchamiac POJEDYNCZO (np. Ctrl+Enter
--        w DBeaverze), poniewaz kazdy z nich celowo zglasza blad ORA-*.
-- ============================================================================

--------------------------------------------------------------------------------
-- CZESC A: PRZYPADKI POPRAWNE (powinny zakonczyc sie sukcesem; wycofywane ROLLBACK)
--------------------------------------------------------------------------------

-- [T1 - POPRAWNY / opcjonalny FK + CHECK]
-- Co robi: Wstawia nowa rezerwacje bez ubezpieczenia (Id_ubezpieczenia = NULL),
--          z dodatnia liczba osob (2) oraz istniejacym Id_oferty=1 i Id_pracownika=1.
-- Cel:     Potwierdza, ze klucz obcy fk_rez_ubezp jest opcjonalny oraz ze
--          unikalny Numer_rezerwacji i dodatnia Liczba_osob przechodza walidacje.
-- Oczekiwany wynik: 1 row inserted (nastepnie wycofany przez ROLLBACK).
INSERT INTO Rezerwacja VALUES (199, 202699, DATE '2026-06-15', 2, 1, 1, NULL);
ROLLBACK;

-- [T2 - POPRAWNY / opcjonalny FK + UNIQUE] (NOWY)
-- Co robi: Wstawia nowego klienta z unikalnym 11-znakowym PESEL-em oraz bez ulgi (NULL).
-- Cel:     Potwierdza, ze klucz obcy fk_kl_ulga pozwala na brak ulgi oraz ze
--          ograniczenie uq_kl_pesel akceptuje nowy, niepowtarzajacy sie numer PESEL.
-- Oczekiwany wynik: 1 row inserted (nastepnie wycofany przez ROLLBACK).
INSERT INTO Klient VALUES (98, 'Ewa', 'Testowa', '99020212345', '+48600777888',
                           'Rzeszow, ul. Kwiatowa 5', DATE '1999-02-02', NULL);
ROLLBACK;

-- [T3 - POPRAWNY / wartosci graniczne CHECK] (NOWY)
-- Co robi: Wstawia ubezpieczenie z granicznymi poprawnymi wartosciami:
--          Stopien = 3 (granica przedzialu 1..3) oraz Cena = 0 (granica Cena >= 0).
-- Cel:     Potwierdza poprawne dzialanie ograniczen ck_ubezp_stopien i ck_ubezp_cena
--          na wartosciach brzegowych.
-- Oczekiwany wynik: 1 row inserted (nastepnie wycofany przez ROLLBACK).
INSERT INTO Ubezpieczenie VALUES (98, 'Promocyjne', 3, 0, 'PLN', 'Pakiet testowy');
ROLLBACK;

-- [T4 - POPRAWNY / CHECK dla dat i wartosci slownikowej] (NOWY)
-- Co robi: Wstawia lot z data przylotu rowna dacie odlotu (ck_lot_daty: >=)
--          oraz powiazanie z lotniskiem z dozwolonym Typ_operacji = 'Wylot' (ck_ll_typ).
-- Cel:     Potwierdza, ze ograniczenia ck_lot_daty i ck_ll_typ akceptuja poprawne dane.
-- Oczekiwany wynik: 2x 1 row inserted (nastepnie wycofane przez ROLLBACK).
INSERT INTO Lot VALUES (98, 'SP-TST', 'Boeing 737', DATE '2026-10-01', DATE '2026-10-01', 'Ekonomiczna');
INSERT INTO Lot_Lotnisko VALUES (98, 1, 'Wylot');
ROLLBACK;

--------------------------------------------------------------------------------
-- CZESC B: CELOWE PROBY NARUSZENIA OGRANICZEN (powinny zglosic blad ORA-*)
--------------------------------------------------------------------------------

-- [T5 - NARUSZENIE PK (prosty)] (z wersji bazowej)
-- Co robi: Probuje dodac oferte z istniejacym juz Id_oferty = 1.
-- Naruszane ograniczenie: pk_oferta (PRIMARY KEY).
-- Oczekiwany blad: ORA-00001: unique constraint (BIURO.PK_OFERTA) violated.
INSERT INTO Oferta VALUES (1, 1000, 'PLN', 'Test', 'Test', NULL);

-- [T6 - NARUSZENIE PK (zlozony w tabeli asocjacyjnej)] (NOWY)
-- Co robi: Probuje dodac zduplikowana pare (Id_oferty=1, Id_wycieczki=1),
--          ktora juz istnieje w tabeli laczacej Oferta_Wycieczka.
-- Naruszane ograniczenie: pk_of_wyc (zlozony PRIMARY KEY).
-- Oczekiwany blad: ORA-00001: unique constraint (BIURO.PK_OF_WYC) violated.
INSERT INTO Oferta_Wycieczka VALUES (1, 1);

-- [T7 - NARUSZENIE FK przy INSERT] (z wersji bazowej)
-- Co robi: Probuje utworzyc rezerwacje dla nieistniejacej oferty (Id_oferty = 9999).
-- Naruszane ograniczenie: fk_rez_oferta (FOREIGN KEY).
-- Oczekiwany blad: ORA-02291: integrity constraint (BIURO.FK_REZ_OFERTA) violated - parent key not found.
INSERT INTO Rezerwacja VALUES (200, 202698, DATE '2026-06-15', 1, 9999, 1, NULL);

-- [T8 - NARUSZENIE FK przy DELETE rekordu nadrzednego] (NOWY)
-- Co robi: Probuje usunac oferte nr 1, do ktorej nadal odwoluja sie rekordy
--          w tabelach podrzednych (m.in. Rezerwacja, Oferta_Wycieczka).
-- Naruszane ograniczenie: fk_rez_oferta / klucze obce wskazujace na Oferta.
-- Oczekiwany blad: ORA-02292: integrity constraint (...) violated - child record found.
DELETE FROM Oferta WHERE Id_oferty = 1;

-- [T9 - NARUSZENIE UNIQUE] (z wersji bazowej)
-- Co robi: Probuje dodac nowego klienta z numerem PESEL '98051201234',
--          ktory nalezy juz do klientki Anny Kowalskiej (Id_klienta = 1).
-- Naruszane ograniczenie: uq_kl_pesel (UNIQUE).
-- Oczekiwany blad: ORA-00001: unique constraint (BIURO.UQ_KL_PESEL) violated.
INSERT INTO Klient VALUES (99, 'Test', 'Test', '98051201234', '+48600000000',
                           'Rzeszow', DATE '1999-01-01', NULL);

-- [T10 - NARUSZENIE NOT NULL] (z wersji bazowej)
-- Co robi: Probuje dodac ulge z pusta (NULL) wartoscia w wymaganej kolumnie Rodzaj.
-- Naruszane ograniczenie: nn_ulga_rodzaj (NOT NULL).
-- Oczekiwany blad: ORA-01400: cannot insert NULL into ("BIURO"."ULGA"."RODZAJ").
INSERT INTO Ulga VALUES (99, NULL, DATE '2028-01-01');

-- [T11 - NARUSZENIE CHECK (zakres liczbowy)] (z wersji bazowej)
-- Co robi: Probuje dodac ubezpieczenie ze stopniem 5 (dozwolone: 1..3).
-- Naruszane ograniczenie: ck_ubezp_stopien (CHECK Stopien BETWEEN 1 AND 3).
-- Oczekiwany blad: ORA-02290: check constraint (BIURO.CK_UBEZP_STOPIEN) violated.
INSERT INTO Ubezpieczenie VALUES (99, 'Zly', 5, 100, 'PLN', NULL);

-- [T12 - NARUSZENIE CHECK (cena <= 0)] (NOWY)
-- Co robi: Probuje dodac oferte z ujemna cena (-500).
-- Naruszane ograniczenie: ck_oferta_cena (CHECK Cena > 0).
-- Oczekiwany blad: ORA-02290: check constraint (BIURO.CK_OFERTA_CENA) violated.
INSERT INTO Oferta VALUES (99, -500, 'PLN', 'Bledna cena', 'Brak', NULL);

-- [T13 - NARUSZENIE CHECK (liczba osob <= 0)] (NOWY)
-- Co robi: Probuje dodac rezerwacje z liczba osob rowna 0.
-- Naruszane ograniczenie: ck_rez_osob (CHECK Liczba_osob > 0).
-- Oczekiwany blad: ORA-02290: check constraint (BIURO.CK_REZ_OSOB) violated.
INSERT INTO Rezerwacja VALUES (201, 202697, DATE '2026-06-15', 0, 1, 1, NULL);

-- [T14 - NARUSZENIE CHECK (kolejnosc dat lotu)] (NOWY)
-- Co robi: Probuje dodac lot z data przylotu wczesniejsza niz data odlotu.
-- Naruszane ograniczenie: ck_lot_daty (CHECK Data_przylotu >= Data_odlotu).
-- Oczekiwany blad: ORA-02290: check constraint (BIURO.CK_LOT_DATY) violated.
INSERT INTO Lot VALUES (99, 'SP-ERR', 'Boeing 737', DATE '2026-08-10', DATE '2026-08-09', 'Ekonomiczna');

-- [T15 - NARUSZENIE CHECK (kolejnosc dat pracownika)] (NOWY)
-- Co robi: Probuje dodac pracownika zatrudnionego przed data swoich urodzin.
-- Naruszane ograniczenie: ck_prac_zatr (CHECK Data_zatrudnienia >= Data_urodzenia).
-- Oczekiwany blad: ORA-02290: check constraint (BIURO.CK_PRAC_ZATR) violated.
INSERT INTO Pracownik VALUES (99, 'Blad', 'Daty', '95050512345', '+48600123123',
                              'Rzeszow', DATE '1995-05-05', DATE '1990-01-01', 'Doradca');

-- [T16 - NARUSZENIE CHECK (niedozwolona wartosc z listy IN)] (NOWY)
-- Co robi: Probuje dodac powiazanie lotu z lotniskiem z blednym Typ_operacji = 'Tranzyt'
--          (dozwolone wylacznie: 'Wylot' lub 'Przylot').
-- Naruszane ograniczenie: ck_ll_typ (CHECK Typ_operacji IN ('Wylot', 'Przylot')).
-- Oczekiwany blad: ORA-02290: check constraint (BIURO.CK_LL_TYP) violated.
INSERT INTO Lot_Lotnisko VALUES (1, 3, 'Tranzyt');



