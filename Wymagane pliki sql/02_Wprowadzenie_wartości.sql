-- 02_seed_data.sql
INSERT INTO Ulga VALUES (1, 'Studencka', DATE '2027-10-31');
INSERT INTO Ulga VALUES (2, 'Seniora',   DATE '2030-01-01');
INSERT INTO Ulga VALUES (3, 'Rodzinna',  DATE '2028-12-31');

INSERT INTO Ubezpieczenie VALUES (1, 'Standard',     1, 120, 'PLN', 'KL + NNW podstawowe');
INSERT INTO Ubezpieczenie VALUES (2, 'Komfort',      2, 250, 'PLN', 'KL + NNW + Bagaz');
INSERT INTO Ubezpieczenie VALUES (3, 'VIP All-Risk', 3, 480, 'PLN', 'Pelne + koszty rezygnacji i sporty wodne');

INSERT INTO Szkolenie VALUES (1, 'Obsluga systemow rezerwacyjnych GDS Amadeus');
INSERT INTO Szkolenie VALUES (2, 'Prawo turystyczne i RODO w biurze podrozy');
INSERT INTO Szkolenie VALUES (3, 'Standardy obslugi klienta VIP');

INSERT INTO Miejsce_pobytu VALUES (1, 'Europa', 'Grecja',  'Rodos');
INSERT INTO Miejsce_pobytu VALUES (2, 'Europa', 'Czechy',  'Praga');
INSERT INTO Miejsce_pobytu VALUES (3, 'Europa', 'Austria', 'Wieden');
INSERT INTO Miejsce_pobytu VALUES (4, 'Europa', 'Grecja',  'Heraklion (Kreta)');
INSERT INTO Miejsce_pobytu VALUES (5, 'Europa', 'Grecja',  'Santorini');
INSERT INTO Miejsce_pobytu VALUES (6, 'Azja',   'Tajlandia', 'Bangkok');

INSERT INTO Nocleg VALUES (1, 'Hotel Lindos Princess', 'Rodos, Lardos Beach 1', '14:00-11:00', '4 gwiazdki');
INSERT INTO Nocleg VALUES (2, 'Hotel Panorama Praga',  'Praga, Milevska 7',      '15:00-10:00', '3 gwiazdki');
INSERT INTO Nocleg VALUES (3, 'Hotel Sacher Wieden',   'Wieden, Philharmoniker Str. 4', '15:00-12:00', '5 gwiazdek');
INSERT INTO Nocleg VALUES (4, 'Hotel Knossos Royal',   'Kreta, Hersonissos 12',  '14:00-11:00', '5 gwiazdek');
INSERT INTO Nocleg VALUES (5, 'Hotel Siam Palace',     'Bangkok, Sukhumvit Rd 88', '14:00-12:00', '4 gwiazdki');

INSERT INTO Lotniska VALUES (1, 'Lotnisko Chopina w Warszawie',           'Warszawa, ul. Zwirki i Wigury 1', 101);
INSERT INTO Lotniska VALUES (2, 'Port Lotniczy Rodos-Diagoras',           'Rodos, Paradisi 85106',           202);
INSERT INTO Lotniska VALUES (3, 'Port Lotniczy Krakow-Balice',            'Balice, ul. Kpt. M. Medweckiego 1', 103);
INSERT INTO Lotniska VALUES (4, 'Port Lotniczy Heraklion',                'Kreta, Heraklion 71601',          204);
INSERT INTO Lotniska VALUES (5, 'Port Lotniczy Bangkok-Suvarnabhumi',     'Bangkok, Racha Thewa 10540',      501);
INSERT INTO Lotniska VALUES (6, 'Port Lotniczy Praga im. Vaclava Havla',  'Praga, Aviaticka 16108',          106);

INSERT INTO Lot VALUES (1, 'SP-LWA', 'Boeing 737-800',      DATE '2026-07-10', DATE '2026-07-10', 'Ekonomiczna');
INSERT INTO Lot VALUES (2, 'SP-LWC', 'Embraer 195',         DATE '2026-07-15', DATE '2026-07-15', 'Ekonomiczna');
INSERT INTO Lot VALUES (3, 'SP-LWB', 'Airbus A321neo',      DATE '2026-08-05', DATE '2026-08-05', 'Biznesowa');
INSERT INTO Lot VALUES (4, 'SP-LRF', 'Boeing 787 Dreamliner', DATE '2026-09-12', DATE '2026-09-13', 'Ekonomiczna');
INSERT INTO Lot VALUES (5, 'SP-LRG', 'Boeing 787 Dreamliner', DATE '2026-09-24', DATE '2026-09-25', 'Ekonomiczna');

INSERT INTO Kierowca VALUES (1, 'Jan',    'Mazur',     '80011502345', '+48609111222', 'Rzeszow, ul. Lwowska 45',     DATE '1980-01-15', DATE '2018-04-01');
INSERT INTO Kierowca VALUES (2, 'Tomasz', 'Wojcik',    '85072206789', '+48609333444', 'Krakow, ul. Wielicka 102',    DATE '1985-07-22', DATE '2020-05-12');
INSERT INTO Kierowca VALUES (3, 'Marek',  'Dabrowski', '78113005432', '+48609555666', 'Katowice, ul. Chorzowska 18', DATE '1978-11-30', DATE '2017-09-01');

INSERT INTO Pracownik VALUES (1, 'Katarzyna', 'Nowak',   '92041507890', '+48601100200', 'Rzeszow, ul. Rejtana 20',     DATE '1992-04-15', DATE '2021-03-01', 'Specjalista ds. sprzedazy');
INSERT INTO Pracownik VALUES (2, 'Michal',    'Krawczyk','89121003456', '+48602300400', 'Rzeszow, ul. Dabrowskiego 8', DATE '1989-12-10', DATE '2019-06-15', 'Konsultant wyjazdow objazdowych');
INSERT INTO Pracownik VALUES (3, 'Aleksandra','Sikora',  '01220501122', '+48603500600', 'Lancut, ul. Rynek 3',         DATE '2001-02-05', DATE '2026-01-10', 'Mlodszy doradca klienta');
INSERT INTO Pracownik VALUES (4, 'Jan',       'Testowy', '95010112345', '+48600999888', 'Rzeszow, ul. Akademicka 1', DATE '1995-01-01', DATE '2025-10-01', 'Stazysta'); -- bez szkolen (do K5)

INSERT INTO Klient VALUES (1, 'Anna',   'Kowalska',  '98051201234', '+48600111222', 'Warszawa, ul. Marszalkowska 10', DATE '1998-05-12', 1);
INSERT INTO Klient VALUES (2, 'Piotr',  'Zielinski', '75032009876', '+48501333444', 'Krakow, ul. Florianska 15',      DATE '1975-03-20', 3);
INSERT INTO Klient VALUES (3, 'John',   'Smith',     '88091401111', '+447700900077', 'Londyn, Baker Street 221B',      DATE '1988-09-14', 1);
INSERT INTO Klient VALUES (4, 'Janusz', 'Kaminski',  '55110204567', '+48604666777', 'Rzeszow, al. Cieplinskiego 4',   DATE '1955-11-02', 2);

INSERT INTO Transfer_naziemny VALUES (1, 'Solaris Urbino',        'Autobus');
INSERT INTO Transfer_naziemny VALUES (2, 'Setra S 516 HD',        'Autokar');
INSERT INTO Transfer_naziemny VALUES (3, 'Mercedes-Benz Klasa E', 'Samochod');

INSERT INTO Transfer_lotniskowy VALUES (1, 'GR 4501X', 'Bus',          'Lotnisko Rodos-Diagoras',       'Hotel Lindos Princess', 2);
INSERT INTO Transfer_lotniskowy VALUES (2, 'GR 4502X', 'Bus',          'Hotel Lindos Princess',         'Lotnisko Rodos-Diagoras', 2);
INSERT INTO Transfer_lotniskowy VALUES (3, 'CZ 3310A', 'Autokar',      'Lotnisko Praga-Ruzyne',         'Hotel Panorama Praga',  1);
INSERT INTO Transfer_lotniskowy VALUES (4, 'GR 7788A', 'Samochod VIP', 'Lotnisko Heraklion',            'Hotel Knossos Royal',   1);
INSERT INTO Transfer_lotniskowy VALUES (5, 'TH 8821B', 'Bus',          'Lotnisko Bangkok-Suvarnabhumi', 'Hotel Siam Palace',     3);

INSERT INTO Transfer_wycieczkowy VALUES (1, 'Statek Posejdon',       'Wodny',  'Statek',         2);
INSERT INTO Transfer_wycieczkowy VALUES (2, 'Solaris Urbino Tourist','Ladowy', 'Autobus',        2);
INSERT INTO Transfer_wycieczkowy VALUES (3, 'Setra S 516 HD',        'Ladowy', 'Autokar',        1);
INSERT INTO Transfer_wycieczkowy VALUES (4, 'Prom Blue Star Ferry',  'Wodny',  'Prom',           3);
INSERT INTO Transfer_wycieczkowy VALUES (5, 'Statek Siam Princess',  'Wodny',  'Statek',         3);
INSERT INTO Transfer_wycieczkowy VALUES (6, 'Lodz Siam Speedboat',   'Wodny',  'Lodz motorowa',  3);

INSERT INTO Wycieczka VALUES (1, 'Rejs morski na wyspe Symi',             'Port Mandraki (Rodos)', 'Wyspa Symi',               'Morska');
INSERT INTO Wycieczka VALUES (2, 'Zwiedzanie Akropolu w Lindos',          'Hotel Lindos Princess', 'Wzgorze Akropolu w Lindos','Krajoznawcza');
INSERT INTO Wycieczka VALUES (3, 'Objazd zamkow Pragi i Wiednia',         'Praga, Hradczany',      'Wieden, Schoenbrunn',        'Objazdowa');
INSERT INTO Wycieczka VALUES (4, 'Wyprawa morska z Krety na Santorini',   'Port Heraklion (Kreta)','Wyspa Santorini (Oia)',    'Miedzywyspowa');
INSERT INTO Wycieczka VALUES (5, 'Rejs po wyspach Zatoki Tajlandzkiej',   'Port Bangkok',          'Wyspa Koh Samet',            'Egzotyczna');

INSERT INTO Oferta VALUES (1, 4200, 'PLN', '7 dni: przelot, wypoczynek, rejs na Symi', 'Baseny, All Inclusive',     1);
INSERT INTO Oferta VALUES (2, 2600, 'PLN', '5 dni: przelot do Pragi, objazd Praga-Wieden','Zwiedzanie zamkow (HB)',  2);
INSERT INTO Oferta VALUES (3, 5900, 'PLN', '10 dni: Kreta + rejs promem na Santorini',   'SPA, Ultra All Inclusive',  3);
INSERT INTO Oferta VALUES (4, 7800, 'PLN', '12 dni: Bangkok i wyspy Zatoki Tajlandzkiej', 'Swiatynie, rejsy (BB)',   1);
INSERT INTO Oferta VALUES (5, 3100, 'PLN', '4 dni: oferta testowa bez rezerwacji',       'Zwiedzanie',                NULL); -- do K6

INSERT INTO Rezerwacja VALUES (101, 202601, DATE '2026-06-01', 2, 1, 1, 2);
INSERT INTO Rezerwacja VALUES (102, 202602, DATE '2026-06-03', 4, 2, 3, 1);
INSERT INTO Rezerwacja VALUES (103, 202603, DATE '2026-06-05', 2, 3, 1, 3);
INSERT INTO Rezerwacja VALUES (104, 202604, DATE '2026-06-08', 1, 4, 2, 1);
INSERT INTO Rezerwacja VALUES (105, 202605, DATE '2026-06-10', 1, 1, 3, NULL); -- test opcjonalnego ubezpieczenia

INSERT INTO Oferta_Wycieczka VALUES (1, 1);
INSERT INTO Oferta_Wycieczka VALUES (1, 2);
INSERT INTO Oferta_Wycieczka VALUES (2, 3);
INSERT INTO Oferta_Wycieczka VALUES (3, 4);
INSERT INTO Oferta_Wycieczka VALUES (4, 5);

INSERT INTO Wycieczka_Transfer_wycieczkowy VALUES (1, 1);
INSERT INTO Wycieczka_Transfer_wycieczkowy VALUES (2, 1);
INSERT INTO Wycieczka_Transfer_wycieczkowy VALUES (2, 2);
INSERT INTO Wycieczka_Transfer_wycieczkowy VALUES (3, 3);
INSERT INTO Wycieczka_Transfer_wycieczkowy VALUES (4, 4);
INSERT INTO Wycieczka_Transfer_wycieczkowy VALUES (5, 5);
INSERT INTO Wycieczka_Transfer_wycieczkowy VALUES (5, 6);

INSERT INTO Oferta_Transfer_lotniskowy VALUES (1, 1);
INSERT INTO Oferta_Transfer_lotniskowy VALUES (1, 2);
INSERT INTO Oferta_Transfer_lotniskowy VALUES (2, 3);
INSERT INTO Oferta_Transfer_lotniskowy VALUES (3, 4);
INSERT INTO Oferta_Transfer_lotniskowy VALUES (4, 5);

INSERT INTO Transfer_naziemny_Kierowca VALUES (1, 2);
INSERT INTO Transfer_naziemny_Kierowca VALUES (2, 1);
INSERT INTO Transfer_naziemny_Kierowca VALUES (2, 3);
INSERT INTO Transfer_naziemny_Kierowca VALUES (3, 1);

INSERT INTO Oferta_Lot VALUES (1, 1);
INSERT INTO Oferta_Lot VALUES (2, 2);
INSERT INTO Oferta_Lot VALUES (3, 3);
INSERT INTO Oferta_Lot VALUES (4, 4);
INSERT INTO Oferta_Lot VALUES (4, 5);

INSERT INTO Lot_Lotnisko VALUES (1, 1, 'Wylot');
INSERT INTO Lot_Lotnisko VALUES (1, 2, 'Przylot');
INSERT INTO Lot_Lotnisko VALUES (2, 3, 'Wylot');
INSERT INTO Lot_Lotnisko VALUES (2, 6, 'Przylot');
INSERT INTO Lot_Lotnisko VALUES (3, 3, 'Wylot');
INSERT INTO Lot_Lotnisko VALUES (3, 4, 'Przylot');
INSERT INTO Lot_Lotnisko VALUES (4, 1, 'Wylot');
INSERT INTO Lot_Lotnisko VALUES (4, 5, 'Przylot');
INSERT INTO Lot_Lotnisko VALUES (5, 5, 'Wylot');
INSERT INTO Lot_Lotnisko VALUES (5, 1, 'Przylot');

INSERT INTO Oferta_Miejsce_pobytu VALUES (1, 1);
INSERT INTO Oferta_Miejsce_pobytu VALUES (2, 2);
INSERT INTO Oferta_Miejsce_pobytu VALUES (2, 3);
INSERT INTO Oferta_Miejsce_pobytu VALUES (3, 4);
INSERT INTO Oferta_Miejsce_pobytu VALUES (3, 5);
INSERT INTO Oferta_Miejsce_pobytu VALUES (4, 6);

INSERT INTO Oferta_Nocleg VALUES (1, 1);
INSERT INTO Oferta_Nocleg VALUES (2, 2);
INSERT INTO Oferta_Nocleg VALUES (2, 3);
INSERT INTO Oferta_Nocleg VALUES (3, 4);
INSERT INTO Oferta_Nocleg VALUES (4, 5);

INSERT INTO Klient_Rezerwacja VALUES (1, 101);
INSERT INTO Klient_Rezerwacja VALUES (2, 102);
INSERT INTO Klient_Rezerwacja VALUES (1, 103);
INSERT INTO Klient_Rezerwacja VALUES (3, 103);
INSERT INTO Klient_Rezerwacja VALUES (4, 104);
INSERT INTO Klient_Rezerwacja VALUES (1, 105);

INSERT INTO Szkolenie_Pracownik VALUES (1, 1);
INSERT INTO Szkolenie_Pracownik VALUES (2, 1);
INSERT INTO Szkolenie_Pracownik VALUES (2, 2);
INSERT INTO Szkolenie_Pracownik VALUES (3, 2);
INSERT INTO Szkolenie_Pracownik VALUES (1, 3);

INSERT INTO Pracownik_Oferta VALUES (1, 1);
INSERT INTO Pracownik_Oferta VALUES (1, 3);
INSERT INTO Pracownik_Oferta VALUES (2, 3);
INSERT INTO Pracownik_Oferta VALUES (3, 1);
INSERT INTO Pracownik_Oferta VALUES (4, 2);

COMMIT;


SELECT table_name FROM user_tables ORDER BY table_name;

SELECT 'Ulga' AS tabela, COUNT(*) AS ile FROM Ulga
UNION ALL SELECT 'Ubezpieczenie', COUNT(*) FROM Ubezpieczenie
UNION ALL SELECT 'Pracownik', COUNT(*) FROM Pracownik
UNION ALL SELECT 'Klient', COUNT(*) FROM Klient
UNION ALL SELECT 'Oferta', COUNT(*) FROM Oferta
UNION ALL SELECT 'Rezerwacja', COUNT(*) FROM Rezerwacja
UNION ALL SELECT 'Lot', COUNT(*) FROM Lot
UNION ALL SELECT 'Lot_Lotnisko', COUNT(*) FROM Lot_Lotnisko
UNION ALL SELECT 'Klient_Rezerwacja', COUNT(*) FROM Klient_Rezerwacja;