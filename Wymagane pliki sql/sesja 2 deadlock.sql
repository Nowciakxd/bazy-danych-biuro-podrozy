-- SESJA 2

-- SCENARIUSZ 1

UPDATE Oferta SET Cena = 2750 WHERE Id_oferty = 2;

UPDATE Oferta SET Cena = 4400 WHERE Id_oferty = 1;

ROLLBACK;

-- SCENARIUSZ 2

UPDATE Oferta SET Cena = 4400 WHERE Id_oferty = 1; -- czeka na zwolnienie przez Sesje 1
UPDATE Oferta SET Cena = 2750 WHERE Id_oferty = 2; -- wykona sie poprawnie po Sesji 1
ROLLBACK;

-- SCENARIUSZ 3

SELECT Id_oferty, Cena FROM Oferta WHERE Id_oferty = 1;

-- SCENARIUSZ 4

SELECT Id_oferty, Cena FROM Oferta WHERE Id_oferty = 1 FOR UPDATE NOWAIT;


SELECT * FROM Oferta;
UPDATE Oferta SET Cena = 2700 WHERE Id_oferty = 2;
ROLLBACK;