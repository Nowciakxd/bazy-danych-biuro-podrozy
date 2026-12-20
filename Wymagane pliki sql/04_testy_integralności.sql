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


