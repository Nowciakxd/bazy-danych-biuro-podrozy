-- testy integralnosci (pojedynczo, auto wylaczone)

-- rezerwacja bez ubezpieczenia (NULL) przechodzi
INSERT INTO Rezerwacja VALUES (199, 202699, DATE '2026-06-15', 2, 1, 1, NULL);
ROLLBACK;

-- nowy klient i brak ulgi przechodzi
INSERT INTO Klient VALUES (98, 'Ewa', 'Testowa', '99020212345', '+48600777888',
                           'Rzeszow, ul. Kwiatowa 5', DATE '1999-02-02', NULL);
ROLLBACK;

-- graniczne wartosci ubezpieczenia przechodza
INSERT INTO Ubezpieczenie VALUES (98, 'Promocyjne', 3, 0, 'PLN', 'Pakiet testowy');
ROLLBACK;

-- poprawne daty i typ lotniska przechodza
INSERT INTO Lot VALUES (98, 'SP-TST', 'Boeing 737', DATE '2026-10-01', DATE '2026-10-01', 'Ekonomiczna');
INSERT INTO Lot_Lotnisko VALUES (98, 1, 'Wylot');
ROLLBACK;

-- duplikat PK -> ORA-00001
INSERT INTO Oferta VALUES (1, 1000, 'PLN', 'Test', 'Test', NULL);

-- duplikat PK zlozonego -> ORA-00001
INSERT INTO Oferta_Wycieczka VALUES (1, 1);

-- brak oferty (FK) -> ORA-02291
INSERT INTO Rezerwacja VALUES (200, 202698, DATE '2026-06-15', 1, 9999, 1, NULL);

-- usuwanie oferty z powiazaniami -> ORA-02292
DELETE FROM Oferta WHERE Id_oferty = 1;

-- duplikat PESEL -> ORA-00001
INSERT INTO Klient VALUES (99, 'Test', 'Test', '98051201234', '+48600000000',
                           'Rzeszow', DATE '1999-01-01', NULL);

-- brak rodzaju ulgi -> ORA-01400
INSERT INTO Ulga VALUES (99, NULL, DATE '2028-01-01');

-- stopien poza 1..3 -> ORA-02290
INSERT INTO Ubezpieczenie VALUES (99, 'Zly', 5, 100, 'PLN', NULL);

-- ujemna cena -> ORA-02290
INSERT INTO Oferta VALUES (99, -500, 'PLN', 'Bledna cena', 'Brak', NULL);

-- 0 osob -> ORA-02290
INSERT INTO Rezerwacja VALUES (201, 202697, DATE '2026-06-15', 0, 1, 1, NULL);

-- przylot przed odlotem -> ORA-02290
INSERT INTO Lot VALUES (99, 'SP-ERR', 'Boeing 737', DATE '2026-08-10', DATE '2026-08-09', 'Ekonomiczna');

-- zatrudnienie przed urodzeniem -> ORA-02290
INSERT INTO Pracownik VALUES (99, 'Blad', 'Daty', '95050512345', '+48600123123',
                              'Rzeszow', DATE '1995-05-05', DATE '1990-01-01', 'Doradca');

-- zly typ operacji -> ORA-02290
INSERT INTO Lot_Lotnisko VALUES (1, 3, 'Tranzyt');