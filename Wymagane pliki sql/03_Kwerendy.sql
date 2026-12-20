-- K1: Oferty w PLN <= 5000
SELECT Id_oferty, Cena, Harmonogram
FROM Oferta
WHERE Waluta = 'PLN' AND Cena <= 5000;

-- K2: Klienci z ulga 'Studencka'
SELECT k.Imie, k.Nazwisko, k.PESEL, u.Data_waznosci_dokumentu
FROM Klient k
JOIN Ulga u ON k.Id_ulgi = u.Id_ulgi
WHERE u.Rodzaj = 'Studencka';

-- K3: Rezerwacje Anny Kowalskiej (LEFT JOIN dla opcjonalnego ubezpieczenia)
SELECT r.Numer_rezerwacji, r.Data_rezerwacji, o.Cena AS Cena_oferty, ub.Nazwa AS Nazwa_ubezpieczenia
FROM Klient k
JOIN Klient_Rezerwacja kr ON k.Id_klienta = kr.Id_klienta
JOIN Rezerwacja r ON kr.Id_rezerwacji = r.Id_rezerwacji
JOIN Oferta o ON r.Id_oferty = o.Id_oferty
LEFT JOIN Ubezpieczenie ub ON r.Id_ubezpieczenia = ub.Id_ubezpieczenia
WHERE k.Imie = 'Anna' AND k.Nazwisko = 'Kowalska';

-- K4: Oferty w Grecji z noclegiem '5 gwiazdek'
SELECT DISTINCT o.Id_oferty, mp.Miejscowosc, n.Nazwa AS Nazwa_hotelu, o.Cena
FROM Oferta o
JOIN Oferta_Miejsce_pobytu omp ON o.Id_oferty = omp.Id_oferty
JOIN Miejsce_pobytu mp ON omp.Id_miejsca = mp.Id_miejsca
JOIN Oferta_Nocleg onocl ON o.Id_oferty = onocl.Id_oferty
JOIN Nocleg n ON onocl.Id_noclegu = n.Id_noclegu
WHERE mp.Kraj = 'Grecja' AND n.Standard = '5 gwiazdek';

-- K5: Pracownicy bez zadnego szkolenia (roznica zbiorow)
SELECT Id_pracownika, Imie, Nazwisko
FROM Pracownik
MINUS
SELECT p.Id_pracownika, p.Imie, p.Nazwisko
FROM Pracownik p
JOIN Szkolenie_Pracownik sp ON p.Id_pracownika = sp.Id_pracownika;

-- K6: Oferty bez rezerwacji (roznica zbiorow)
SELECT Id_oferty, Cena, Harmonogram
FROM Oferta
MINUS
SELECT DISTINCT o.Id_oferty, o.Cena, o.Harmonogram
FROM Oferta o
JOIN Rezerwacja r ON o.Id_oferty = r.Id_oferty;

-- K7: Loty z lotniskiem wylotu i przylotu w jednym wierszu
SELECT l.Id_lotu,
       l.Nazwa_samolotu,
       l.Data_odlotu,
       lw.Nazwa AS Lotn_wylotu,
       lp.Nazwa AS Lotn_przylotu
FROM Lot l
JOIN Lot_Lotnisko llw ON l.Id_lotu = llw.Id_lotu AND llw.Typ_operacji = 'Wylot'
JOIN Lotniska lw ON llw.Id_lotniska = lw.Id_lotniska
JOIN Lot_Lotnisko llp ON l.Id_lotu = llp.Id_lotu AND llp.Typ_operacji = 'Przylot'
JOIN Lotniska lp ON llp.Id_lotniska = lp.Id_lotniska;

-- K8: Wycieczki rodzaju 'Morska' z transferem i kierowca
SELECT w.Nazwa_wycieczki, tw.Nazwa AS Nazwa_transferu, k.Imie, k.Nazwisko
FROM Wycieczka w
JOIN Wycieczka_Transfer_wycieczkowy wtw ON w.Id_wycieczki = wtw.Id_wycieczki
JOIN Transfer_wycieczkowy tw ON wtw.Id_transferu_wycieczkowego = tw.Id_transferu_wycieczkowego
JOIN Kierowca k ON tw.Id_kierowcy = k.Id_kierowcy
WHERE w.Rodzaj = 'Morska';

-- K9: Kierowcy obslugujacy transfer lotniskowy lub naziemny (UNION)
SELECT k.Id_kierowcy, k.Imie, k.Nazwisko
FROM Kierowca k
JOIN Transfer_lotniskowy tl ON k.Id_kierowcy = tl.Id_kierowcy
UNION
SELECT k.Id_kierowcy, k.Imie, k.Nazwisko
FROM Kierowca k
JOIN Transfer_naziemny_Kierowca tnk ON k.Id_kierowcy = tnk.Id_kierowcy;

-- K10: Liczba rezerwacji i suma osob dla kazdej oferty
SELECT o.Id_oferty,
       COUNT(r.Id_rezerwacji) AS Liczba_rez,
       NVL(SUM(r.Liczba_osob), 0) AS Suma_osob
FROM Oferta o
LEFT JOIN Rezerwacja r ON o.Id_oferty = r.Id_oferty
GROUP BY o.Id_oferty;

-- K11: Pracownicy z wiecej niz jedna rezerwacja
SELECT p.Imie, p.Nazwisko, p.Typ_pracownika, COUNT(r.Id_rezerwacji) AS Liczba_rez
FROM Pracownik p
JOIN Rezerwacja r ON p.Id_pracownika = r.Id_pracownika
GROUP BY p.Id_pracownika, p.Imie, p.Nazwisko, p.Typ_pracownika
HAVING COUNT(r.Id_rezerwacji) > 1;

-- K12: Srednia i maksymalna cena oferty dla kazdego kraju
SELECT mp.Kraj,
       AVG(o.Cena) AS Srednia_cena,
       MAX(o.Cena) AS Maks_cena
FROM Miejsce_pobytu mp
JOIN Oferta_Miejsce_pobytu omp ON mp.Id_miejsca = omp.Id_miejsca
JOIN Oferta o ON omp.Id_oferty = o.Id_oferty
GROUP BY mp.Kraj;


SELECT table_name, num_rows
FROM user_tables
ORDER BY table_name;
