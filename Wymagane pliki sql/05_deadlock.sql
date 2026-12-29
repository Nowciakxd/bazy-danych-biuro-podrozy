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
-- PROPOZYCJA NOWEGO / NAPRAWIONEGO KODU PONIZEJ (do porownania z powyzsza wersja)
-- ============================================================================
-- Co naprawiono wzgledem pierwotnej wersji powyzej:
--   Plik 05_deadlock.sql zawieral omylkowo skopiowana zawartosc pliku
--   04_testy_integralnosci.sql (brakowalo w nim instrukcji demonstracji
--   zakleszczenia). Ponizej umieszczono wlasciwy scenariusz demonstracji
--   zakleszczenia (deadlock) w bazie Oracle — w 100% zgodny z tabela
--   w podrozdziale 2.6 dokumentacji (main_v4.tex), a dodatkowo scenariusz
--   bezpiecznej kolejnosci blokowania (zapobieganie) oraz demonstracje
--   poziomu izolacji READ COMMITTED (brak brudnego odczytu).
--
-- JAK URUCHOMIC W DBEAVERZE:
--   1. Otworz DWA osobne okna edytora SQL polaczone jako uzytkownik BIURO
--      (Sesja 1 i Sesja 2).
--   2. W obu oknach WYLACZ Auto-Commit (przelacz na Manual Commit!), aby
--      transakcje nie zatwierdzaly sie automatycznie po kazdym UPDATE.
--   3. Wykonuj kroki dokladnie w podanej kolejnosci: Krok 1a -> Krok 1b ->
--      Krok 2 -> Krok 3 -> obserwacja Kroku 4 -> Krok 5 (sprzatanie).
--   4. Instrukcje UPDATE/ROLLBACK ponizej sa zakomentowane dla bezpieczenstwa
--      (aby przypadkowe uruchomienie calego skryptu nie zablokowalo tabeli) --
--      odkomentuj (usun '-- ') lub skopiuj wybrane polecenie do wlasciwej sesji.
-- ============================================================================

--------------------------------------------------------------------------------
-- SCENARIUSZ 1: WYWOlANIE ZAKLESZCZENIA (DEADLOCK) NA TABELI OFERTA
--------------------------------------------------------------------------------

-- [SESJA 1 - Krok 1a]
-- Co robi: Zmienia cene oferty 1 (Rodos, 4200 -> 4350) bez zatwierdzania transakcji.
-- Efekt:   Sesja 1 zaklada wylaczna blokade wierszowa (TX) na wierszu Id_oferty = 1.
-- UPDATE Oferta SET Cena = 4350 WHERE Id_oferty = 1;

-- [SESJA 2 - Krok 1b]
-- Co robi: Zmienia cene oferty 2 (Praga-Wieden, 2600 -> 2750) bez zatwierdzania.
-- Efekt:   Sesja 2 zaklada wylaczna blokade wierszowa (TX) na wierszu Id_oferty = 2.
-- UPDATE Oferta SET Cena = 2750 WHERE Id_oferty = 2;

-- [SESJA 1 - Krok 2]
-- Co robi: Sesja 1 probuje zaktualizowac wiersz Id_oferty = 2, ktory trzyma Sesja 2.
-- Efekt:   Sesja 1 ZAWIESZA SIE i czeka, az Sesja 2 zwolni blokade na Id_oferty = 2.
-- UPDATE Oferta SET Cena = 2700 WHERE Id_oferty = 2;

-- [SESJA 2 - Krok 3]
-- Co robi: Sesja 2 probuje zaktualizowac wiersz Id_oferty = 1, ktory trzyma Sesja 1.
-- Efekt:   Powstaje cykl oczekiwan T1 -> T2 -> T1 (DEADLOCK).
--          Po ok. 3 sekundach Oracle automatycznie wykrywa zakleszczenie i przerywa
--          jedno z zapytan bledem:
--          ORA-00060: deadlock detected while waiting for resource
-- UPDATE Oferta SET Cena = 4400 WHERE Id_oferty = 1;

-- [SESJA 1 oraz SESJA 2 - Krok 4 (obsluga bledu i przywrocenie stanu bazowego)]
-- Co robi: Wycofuje obie niezatwierdzone transakcje, zwalniajac wszystkie blokady
--          i przywracajac oryginalne ceny (4200 i 2600).
-- Uwaga:   W Oracle ORA-00060 wycofuje tylko pojedyncza instrukcje UPDATE, a nie
--          cala transakcje — dlatego aplikacja/uzytkownik MUSI wykonac ROLLBACK.
-- ROLLBACK;

--------------------------------------------------------------------------------
-- SCENARIUSZ 2: ZAPOBIEGANIE ZAKLESZCZENIU (STALA KOLEJNOSC BLOKOWANIA)
--------------------------------------------------------------------------------
-- Co robi: Obie sesje modyfikuja wiersze w tej samej kolejnosci rosnacego Id_oferty
--          (najpierw Id_oferty = 1, potem Id_oferty = 2).
-- Efekt:   Sesja 2 spokojnie czeka na COMMIT/ROLLBACK Sesji 1 — brak cyklu, brak deadlocka.

-- [SESJA 1]
-- UPDATE Oferta SET Cena = 4350 WHERE Id_oferty = 1;
-- UPDATE Oferta SET Cena = 2700 WHERE Id_oferty = 2;
-- ROLLBACK;  -- (lub COMMIT, gdy chcemy zapisac zmiane)

-- [SESJA 2 - uruchomiona rownolegle po pierwszym UPDATE w Sesji 1]
-- UPDATE Oferta SET Cena = 4400 WHERE Id_oferty = 1; -- czeka na zwolnienie przez Sesje 1
-- UPDATE Oferta SET Cena = 2750 WHERE Id_oferty = 2; -- wykona sie poprawnie po Sesji 1
-- ROLLBACK;

--------------------------------------------------------------------------------
-- SCENARIUSZ 3: DEMONSTRACJA POZIOMU IZOLACJI READ COMMITTED (BRAK DIRTY READ)
--------------------------------------------------------------------------------
-- Co robi: Pokazuje, ze domyslny poziom izolacji Oracle (READ COMMITTED + MVCC)
--          chroni przed brudnym odczytem — Sesja 2 nadal widzi stara, zatwierdzona
--          cene (4200), dopoki Sesja 1 nie wykona COMMIT.

-- [SESJA 1 - Krok 1]
-- UPDATE Oferta SET Cena = 9999 WHERE Id_oferty = 1; -- bez COMMIT!

-- [SESJA 2 - Krok 2]
-- SELECT Id_oferty, Cena FROM Oferta WHERE Id_oferty = 1;
-- Oczekiwany wynik w Sesji 2: Cena = 4200 (nie widzi niezatwierdzonego 9999).

-- [SESJA 1 - Krok 3 (sprzatanie)]
-- ROLLBACK;

--------------------------------------------------------------------------------
-- SCENARIUSZ 4: JAWNE WYMUSZENIE BLOKADY (SELECT ... FOR UPDATE NOWAIT / LOCK TABLE)
--------------------------------------------------------------------------------
-- Co robi: W Oracle zwykly SELECT dzieki MVCC nie zaklada blokad. Jesli aplikacja
--          chce pesymistycznie zablokowac wiersz juz w momencie odczytu (np. przed
--          rezerwacja ostatniego miejsca), musi jawnie wymusic blokade wierszowa (TX)
--          klauzula SELECT ... FOR UPDATE (lub blokade calej tabeli przez LOCK TABLE).
-- Efekt:   Sesja 2 z opcja NOWAIT nie zawiesza sie, lecz natychmiast otrzymuje blad:
--          ORA-00054: resource busy and acquire with NOWAIT specified or timeout expired

-- [SESJA 1 - Krok 1 (jawna blokada wierszowa TX przy odczycie)]
-- SELECT Id_oferty, Cena FROM Oferta WHERE Id_oferty = 1 FOR UPDATE;

-- [SESJA 2 - Krok 2 (proba pobrania tego samego wiersza do edycji bez czekania)]
-- SELECT Id_oferty, Cena FROM Oferta WHERE Id_oferty = 1 FOR UPDATE NOWAIT;
-- Oczekiwany wynik w Sesji 2: ORA-00054: resource busy and acquire with NOWAIT specified...

-- [SESJA 1 - Krok 3 (zwolnienie blokady)]
-- ROLLBACK;

-- (Przyklad jawnej blokady na poziomie CALEJ TABELI — stosowanej tylko przy pracach
--  administracyjnych/masowych zmianach; blokuje modyfikacje wszystkich wierszy tabeli):
-- LOCK TABLE Oferta IN EXCLUSIVE MODE;
-- ROLLBACK;




