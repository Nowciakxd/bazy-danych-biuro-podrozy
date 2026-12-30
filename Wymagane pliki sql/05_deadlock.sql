-- 2 sesje na BIURO, wylaczony auto-commit

-- deadlock na Oferta -> ORA-00060 (na koniec ROLLBACK w obu sesjach)
-- sesja 1: UPDATE Oferta SET Cena = 4350 WHERE Id_oferty = 1;
-- sesja 2: UPDATE Oferta SET Cena = 2750 WHERE Id_oferty = 2;
-- sesja 1: UPDATE Oferta SET Cena = 2700 WHERE Id_oferty = 2;
-- sesja 2: UPDATE Oferta SET Cena = 4400 WHERE Id_oferty = 1;
-- ROLLBACK;

-- ta sama kolejnosc ID, brak deadlocka
-- sesja 1: UPDATE Oferta SET Cena = 4350 WHERE Id_oferty = 1;
-- sesja 1: UPDATE Oferta SET Cena = 2700 WHERE Id_oferty = 2;
-- ROLLBACK;
-- sesja 2: UPDATE Oferta SET Cena = 4400 WHERE Id_oferty = 1;
-- sesja 2: UPDATE Oferta SET Cena = 2750 WHERE Id_oferty = 2;
-- ROLLBACK;

-- READ COMMITTED, brak dirty read
-- sesja 1: UPDATE Oferta SET Cena = 9999 WHERE Id_oferty = 1;
-- sesja 2: SELECT Id_oferty, Cena FROM Oferta WHERE Id_oferty = 1;
-- sesja 1: ROLLBACK;

-- blokada FOR UPDATE / NOWAIT -> ORA-00054
-- sesja 1: SELECT Id_oferty, Cena FROM Oferta WHERE Id_oferty = 1 FOR UPDATE;
-- sesja 2: SELECT Id_oferty, Cena FROM Oferta WHERE Id_oferty = 1 FOR UPDATE NOWAIT;
-- sesja 1: ROLLBACK;
-- LOCK TABLE Oferta IN EXCLUSIVE MODE;
-- ROLLBACK;