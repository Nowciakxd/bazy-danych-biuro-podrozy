-- 01_schema_oracle.sql
-- Dialekt: Oracle (FREEPDB1, schemat: biuro)

-- 1. Tabele słownikowe i encje główne (bez zależności cyklicznych)
CREATE TABLE Ulga (
    Id_ulgi                 INTEGER       CONSTRAINT pk_ulga PRIMARY KEY,
    Rodzaj                  VARCHAR2(255 CHAR) CONSTRAINT nn_ulga_rodzaj NOT NULL,
    Data_waznosci_dokumentu DATE          CONSTRAINT nn_ulga_data NOT NULL
);

CREATE TABLE Ubezpieczenie (
    Id_ubezpieczenia      INTEGER            CONSTRAINT pk_ubezp PRIMARY KEY,
    Nazwa                 VARCHAR2(255 CHAR) CONSTRAINT nn_ubezp_nazwa NOT NULL,
    Stopien               INTEGER            CONSTRAINT nn_ubezp_stopien NOT NULL,
    Cena                  INTEGER            CONSTRAINT nn_ubezp_cena NOT NULL,
    Waluta                VARCHAR2(255 CHAR) CONSTRAINT nn_ubezp_waluta NOT NULL,
    Dodatkowe_informacje  VARCHAR2(255 CHAR),
    CONSTRAINT ck_ubezp_stopien CHECK (Stopien BETWEEN 1 AND 3),
    CONSTRAINT ck_ubezp_cena    CHECK (Cena >= 0)
);

CREATE TABLE Szkolenie (
    Id_szkolenia INTEGER            CONSTRAINT pk_szkolenie PRIMARY KEY,
    Temat        VARCHAR2(255 CHAR) CONSTRAINT nn_szkolenie_temat NOT NULL
);

CREATE TABLE Miejsce_pobytu (
    Id_miejsca  INTEGER            CONSTRAINT pk_miejsce PRIMARY KEY,
    Kontynent   VARCHAR2(255 CHAR) CONSTRAINT nn_miejsce_kont NOT NULL,
    Kraj        VARCHAR2(255 CHAR) CONSTRAINT nn_miejsce_kraj NOT NULL,
    Miejscowosc VARCHAR2(255 CHAR) CONSTRAINT nn_miejsce_miejsc NOT NULL
);

CREATE TABLE Nocleg (
    Id_noclegu    INTEGER            CONSTRAINT pk_nocleg PRIMARY KEY,
    Nazwa         VARCHAR2(255 CHAR) CONSTRAINT nn_nocleg_nazwa NOT NULL,
    Adres         VARCHAR2(255 CHAR) CONSTRAINT nn_nocleg_adres NOT NULL,
    Doba_hotelowa VARCHAR2(255 CHAR) CONSTRAINT nn_nocleg_doba NOT NULL,
    Standard      VARCHAR2(255 CHAR) CONSTRAINT nn_nocleg_std NOT NULL
);

CREATE TABLE Lotniska (
    Id_lotniska INTEGER            CONSTRAINT pk_lotniska PRIMARY KEY,
    Nazwa       VARCHAR2(255 CHAR) CONSTRAINT nn_lotniska_nazwa NOT NULL,
    Adres       VARCHAR2(255 CHAR) CONSTRAINT nn_lotniska_adres NOT NULL,
    Numer       INTEGER            CONSTRAINT nn_lotniska_numer NOT NULL,
    CONSTRAINT uq_lotniska_numer UNIQUE (Numer)
);

CREATE TABLE Lot (
    Id_lotu         INTEGER            CONSTRAINT pk_lot PRIMARY KEY,
    Nazwa_samolotu  VARCHAR2(255 CHAR) CONSTRAINT nn_lot_nazwa NOT NULL,
    Rodzaj_samolotu VARCHAR2(255 CHAR) CONSTRAINT nn_lot_rodzaj NOT NULL,
    Data_odlotu     DATE               CONSTRAINT nn_lot_odlot NOT NULL,
    Data_przylotu   DATE               CONSTRAINT nn_lot_przylot NOT NULL,
    Klasa           VARCHAR2(255 CHAR) CONSTRAINT nn_lot_klasa NOT NULL,
    CONSTRAINT ck_lot_daty CHECK (Data_przylotu >= Data_odlotu)
);

CREATE TABLE Kierowca (
    Id_kierowcy        INTEGER            CONSTRAINT pk_kierowca PRIMARY KEY,
    Imie               VARCHAR2(255 CHAR) CONSTRAINT nn_kier_imie NOT NULL,
    Nazwisko           VARCHAR2(255 CHAR) CONSTRAINT nn_kier_nazw NOT NULL,
    PESEL              CHAR(11)           CONSTRAINT nn_kier_pesel NOT NULL,
    Nr_telefonu        VARCHAR2(255 CHAR) CONSTRAINT nn_kier_tel NOT NULL,
    Miejsce_zamieszkania VARCHAR2(255 CHAR) CONSTRAINT nn_kier_adr NOT NULL,
    Data_urodzenia     DATE               CONSTRAINT nn_kier_ur NOT NULL,
    Data_zatrudnienia  DATE               CONSTRAINT nn_kier_zatr NOT NULL,
    CONSTRAINT uq_kier_pesel UNIQUE (PESEL),
    CONSTRAINT ck_kier_zatr  CHECK (Data_zatrudnienia >= Data_urodzenia)
);

CREATE TABLE Pracownik (
    Id_pracownika      INTEGER            CONSTRAINT pk_pracownik PRIMARY KEY,
    Imie               VARCHAR2(255 CHAR) CONSTRAINT nn_prac_imie NOT NULL,
    Nazwisko           VARCHAR2(255 CHAR) CONSTRAINT nn_prac_nazw NOT NULL,
    PESEL              CHAR(11)           CONSTRAINT nn_prac_pesel NOT NULL,
    Nr_telefonu        VARCHAR2(255 CHAR) CONSTRAINT nn_prac_tel NOT NULL,
    Miejsce_zamieszkania VARCHAR2(255 CHAR) CONSTRAINT nn_prac_adr NOT NULL,
    Data_urodzenia     DATE               CONSTRAINT nn_prac_ur NOT NULL,
    Data_zatrudnienia  DATE               CONSTRAINT nn_prac_zatr NOT NULL,
    Typ_pracownika     VARCHAR2(255 CHAR) CONSTRAINT nn_prac_typ NOT NULL,
    CONSTRAINT uq_prac_pesel UNIQUE (PESEL),
    CONSTRAINT ck_prac_zatr  CHECK (Data_zatrudnienia >= Data_urodzenia)
);

CREATE TABLE Klient (
    Id_klienta         INTEGER            CONSTRAINT pk_klient PRIMARY KEY,
    Imie               VARCHAR2(255 CHAR) CONSTRAINT nn_kl_imie NOT NULL,
    Nazwisko           VARCHAR2(255 CHAR) CONSTRAINT nn_kl_nazw NOT NULL,
    PESEL              CHAR(11)           CONSTRAINT nn_kl_pesel NOT NULL,
    Nr_telefonu        VARCHAR2(255 CHAR) CONSTRAINT nn_kl_tel NOT NULL,
    Miejsce_zamieszkania VARCHAR2(255 CHAR) CONSTRAINT nn_kl_adr NOT NULL,
    Data_urodzenia     DATE               CONSTRAINT nn_kl_ur NOT NULL,
    Id_ulgi            INTEGER,
    CONSTRAINT uq_kl_pesel UNIQUE (PESEL),
    CONSTRAINT fk_kl_ulga FOREIGN KEY (Id_ulgi) REFERENCES Ulga (Id_ulgi)
);

CREATE TABLE Transfer_naziemny (
    Id_transferu_naziemnego INTEGER            CONSTRAINT pk_tn PRIMARY KEY,
    Nazwa_pojazdu           VARCHAR2(255 CHAR) CONSTRAINT nn_tn_nazwa NOT NULL,
    Typ_pojazdu             VARCHAR2(255 CHAR) CONSTRAINT nn_tn_typ NOT NULL
);

CREATE TABLE Transfer_lotniskowy (
    Id_transferu_lotniskowego     INTEGER            CONSTRAINT pk_tl PRIMARY KEY,
    Numer_identyfikacyjny_pojazdu VARCHAR2(255 CHAR) CONSTRAINT nn_tl_nr NOT NULL,
    Rodzaj_pojazdu                VARCHAR2(255 CHAR) CONSTRAINT nn_tl_rodzaj NOT NULL,
    Adres_poczatkowy              VARCHAR2(255 CHAR) CONSTRAINT nn_tl_pocz NOT NULL,
    Adres_docelowy                VARCHAR2(255 CHAR) CONSTRAINT nn_tl_doc NOT NULL,
    Id_kierowcy                   INTEGER            CONSTRAINT nn_tl_kier NOT NULL,
    CONSTRAINT fk_tl_kier FOREIGN KEY (Id_kierowcy) REFERENCES Kierowca (Id_kierowcy)
);

CREATE TABLE Transfer_wycieczkowy (
    Id_transferu_wycieczkowego INTEGER            CONSTRAINT pk_tw PRIMARY KEY,
    Nazwa                       VARCHAR2(255 CHAR) CONSTRAINT nn_tw_nazwa NOT NULL,
    Typ                         VARCHAR2(255 CHAR) CONSTRAINT nn_tw_typ NOT NULL,
    Rodzaj                      VARCHAR2(255 CHAR) CONSTRAINT nn_tw_rodzaj NOT NULL,
    Id_kierowcy                 INTEGER            CONSTRAINT nn_tw_kier NOT NULL,
    CONSTRAINT fk_tw_kier FOREIGN KEY (Id_kierowcy) REFERENCES Kierowca (Id_kierowcy)
);

CREATE TABLE Wycieczka (
    Id_wycieczki     INTEGER            CONSTRAINT pk_wyc PRIMARY KEY,
    Nazwa_wycieczki  VARCHAR2(255 CHAR) CONSTRAINT nn_wyc_nazwa NOT NULL,
    Adres_poczatkowy VARCHAR2(255 CHAR) CONSTRAINT nn_wyc_pocz NOT NULL,
    Adres_koncowy    VARCHAR2(255 CHAR) CONSTRAINT nn_wyc_konc NOT NULL,
    Rodzaj           VARCHAR2(255 CHAR) CONSTRAINT nn_wyc_rodzaj NOT NULL
);

CREATE TABLE Oferta (
    Id_oferty               INTEGER            CONSTRAINT pk_oferta PRIMARY KEY,
    Cena                    INTEGER            CONSTRAINT nn_oferta_cena NOT NULL,
    Waluta                  VARCHAR2(255 CHAR) CONSTRAINT nn_oferta_waluta NOT NULL,
    Harmonogram             VARCHAR2(255 CHAR) CONSTRAINT nn_oferta_harm NOT NULL,
    Atrakcje                VARCHAR2(255 CHAR) CONSTRAINT nn_oferta_atrak NOT NULL,
    Id_transferu_naziemnego INTEGER,
    CONSTRAINT ck_oferta_cena CHECK (Cena > 0),
    CONSTRAINT fk_oferta_tn FOREIGN KEY (Id_transferu_naziemnego)
        REFERENCES Transfer_naziemny (Id_transferu_naziemnego)
);

CREATE TABLE Rezerwacja (
    Id_rezerwacji    INTEGER CONSTRAINT pk_rez PRIMARY KEY,
    Numer_rezerwacji INTEGER CONSTRAINT nn_rez_nr NOT NULL,
    Data_rezerwacji  DATE    CONSTRAINT nn_rez_data NOT NULL,
    Liczba_osob      INTEGER CONSTRAINT nn_rez_osob NOT NULL,
    Id_oferty        INTEGER CONSTRAINT nn_rez_oferta NOT NULL,
    Id_pracownika    INTEGER CONSTRAINT nn_rez_prac NOT NULL,
    Id_ubezpieczenia INTEGER, -- opcjonalne (NULL = brak ubezpieczenia)
    CONSTRAINT uq_rez_nr UNIQUE (Numer_rezerwacji),
    CONSTRAINT ck_rez_osob CHECK (Liczba_osob > 0),
    CONSTRAINT fk_rez_oferta FOREIGN KEY (Id_oferty) REFERENCES Oferta (Id_oferty),
    CONSTRAINT fk_rez_prac   FOREIGN KEY (Id_pracownika) REFERENCES Pracownik (Id_pracownika),
    CONSTRAINT fk_rez_ubezp  FOREIGN KEY (Id_ubezpieczenia) REFERENCES Ubezpieczenie (Id_ubezpieczenia)
);

-- 2. 11 tabel asocjacyjnych (relacje M:N)
CREATE TABLE Oferta_Wycieczka (
    Id_oferty    INTEGER NOT NULL,
    Id_wycieczki INTEGER NOT NULL,
    CONSTRAINT pk_of_wyc PRIMARY KEY (Id_oferty, Id_wycieczki),
    CONSTRAINT fk_of_wyc_of  FOREIGN KEY (Id_oferty) REFERENCES Oferta (Id_oferty),
    CONSTRAINT fk_of_wyc_wyc FOREIGN KEY (Id_wycieczki) REFERENCES Wycieczka (Id_wycieczki)
);

CREATE TABLE Wycieczka_Transfer_wycieczkowy (
    Id_wycieczki                INTEGER NOT NULL,
    Id_transferu_wycieczkowego INTEGER NOT NULL,
    CONSTRAINT pk_wyc_tw PRIMARY KEY (Id_wycieczki, Id_transferu_wycieczkowego),
    CONSTRAINT fk_wyc_tw_wyc FOREIGN KEY (Id_wycieczki) REFERENCES Wycieczka (Id_wycieczki),
    CONSTRAINT fk_wyc_tw_tw  FOREIGN KEY (Id_transferu_wycieczkowego) REFERENCES Transfer_wycieczkowy (Id_transferu_wycieczkowego)
);

CREATE TABLE Oferta_Transfer_lotniskowy (
    Id_oferty                 INTEGER NOT NULL,
    Id_transferu_lotniskowego INTEGER NOT NULL,
    CONSTRAINT pk_of_tl PRIMARY KEY (Id_oferty, Id_transferu_lotniskowego),
    CONSTRAINT fk_of_tl_of FOREIGN KEY (Id_oferty) REFERENCES Oferta (Id_oferty),
    CONSTRAINT fk_of_tl_tl FOREIGN KEY (Id_transferu_lotniskowego) REFERENCES Transfer_lotniskowy (Id_transferu_lotniskowego)
);

CREATE TABLE Transfer_naziemny_Kierowca (
    Id_transferu_naziemnego INTEGER NOT NULL,
    Id_kierowcy             INTEGER NOT NULL,
    CONSTRAINT pk_tn_kier PRIMARY KEY (Id_transferu_naziemnego, Id_kierowcy),
    CONSTRAINT fk_tn_kier_tn   FOREIGN KEY (Id_transferu_naziemnego) REFERENCES Transfer_naziemny (Id_transferu_naziemnego),
    CONSTRAINT fk_tn_kier_kier FOREIGN KEY (Id_kierowcy) REFERENCES Kierowca (Id_kierowcy)
);

CREATE TABLE Oferta_Lot (
    Id_oferty INTEGER NOT NULL,
    Id_lotu   INTEGER NOT NULL,
    CONSTRAINT pk_of_lot PRIMARY KEY (Id_oferty, Id_lotu),
    CONSTRAINT fk_of_lot_of  FOREIGN KEY (Id_oferty) REFERENCES Oferta (Id_oferty),
    CONSTRAINT fk_of_lot_lot FOREIGN KEY (Id_lotu) REFERENCES Lot (Id_lotu)
);

CREATE TABLE Lot_Lotnisko (
    Id_lotu       INTEGER            NOT NULL,
    Id_lotniska   INTEGER            NOT NULL,
    Typ_operacji  VARCHAR2(20 CHAR)  CONSTRAINT nn_ll_typ NOT NULL,
    CONSTRAINT pk_lot_lotn PRIMARY KEY (Id_lotu, Id_lotniska),
    CONSTRAINT ck_ll_typ CHECK (Typ_operacji IN ('Wylot', 'Przylot')),
    CONSTRAINT fk_ll_lot  FOREIGN KEY (Id_lotu) REFERENCES Lot (Id_lotu),
    CONSTRAINT fk_ll_lotn FOREIGN KEY (Id_lotniska) REFERENCES Lotniska (Id_lotniska)
);

CREATE TABLE Oferta_Miejsce_pobytu (
    Id_oferty  INTEGER NOT NULL,
    Id_miejsca INTEGER NOT NULL,
    CONSTRAINT pk_of_miej PRIMARY KEY (Id_oferty, Id_miejsca),
    CONSTRAINT fk_of_miej_of   FOREIGN KEY (Id_oferty) REFERENCES Oferta (Id_oferty),
    CONSTRAINT fk_of_miej_miej FOREIGN KEY (Id_miejsca) REFERENCES Miejsce_pobytu (Id_miejsca)
);

CREATE TABLE Oferta_Nocleg (
    Id_oferty  INTEGER NOT NULL,
    Id_noclegu INTEGER NOT NULL,
    CONSTRAINT pk_of_nocl PRIMARY KEY (Id_oferty, Id_noclegu),
    CONSTRAINT fk_of_nocl_of   FOREIGN KEY (Id_oferty) REFERENCES Oferta (Id_oferty),
    CONSTRAINT fk_of_nocl_nocl FOREIGN KEY (Id_noclegu) REFERENCES Nocleg (Id_noclegu)
);

CREATE TABLE Klient_Rezerwacja (
    Id_klienta    INTEGER NOT NULL,
    Id_rezerwacji INTEGER NOT NULL,
    CONSTRAINT pk_kl_rez PRIMARY KEY (Id_klienta, Id_rezerwacji),
    CONSTRAINT fk_kl_rez_kl  FOREIGN KEY (Id_klienta) REFERENCES Klient (Id_klienta),
    CONSTRAINT fk_kl_rez_rez FOREIGN KEY (Id_rezerwacji) REFERENCES Rezerwacja (Id_rezerwacji)
);

CREATE TABLE Szkolenie_Pracownik (
    Id_szkolenia  INTEGER NOT NULL,
    Id_pracownika INTEGER NOT NULL,
    CONSTRAINT pk_szk_prac PRIMARY KEY (Id_szkolenia, Id_pracownika),
    CONSTRAINT fk_szk_prac_szk  FOREIGN KEY (Id_szkolenia) REFERENCES Szkolenie (Id_szkolenia),
    CONSTRAINT fk_szk_prac_prac FOREIGN KEY (Id_pracownika) REFERENCES Pracownik (Id_pracownika)
);

CREATE TABLE Pracownik_Oferta (
    Id_oferty     INTEGER NOT NULL,
    Id_pracownika INTEGER NOT NULL,
    CONSTRAINT pk_prac_of PRIMARY KEY (Id_oferty, Id_pracownika),
    CONSTRAINT fk_prac_of_prac FOREIGN KEY (Id_pracownika) REFERENCES Pracownik (Id_pracownika),
    CONSTRAINT fk_prac_of_of   FOREIGN KEY (Id_oferty) REFERENCES Oferta (Id_oferty)
);

-- 3. Indeksy na kluczach obcych i kolumnach wyszukiwania
CREATE INDEX ix_klient_ulga     ON Klient (Id_ulgi);
CREATE INDEX ix_klient_nazwisko ON Klient (Nazwisko);
CREATE INDEX ix_oferta_cena     ON Oferta (Cena);
CREATE INDEX ix_oferta_tn       ON Oferta (Id_transferu_naziemnego);
CREATE INDEX ix_rez_oferta      ON Rezerwacja (Id_oferty);
CREATE INDEX ix_rez_pracownik   ON Rezerwacja (Id_pracownika);
CREATE INDEX ix_rez_ubezpieczen ON Rezerwacja (Id_ubezpieczenia);
CREATE INDEX ix_tl_kierowca     ON Transfer_lotniskowy (Id_kierowcy);
CREATE INDEX ix_tw_kierowca     ON Transfer_wycieczkowy (Id_kierowcy);


SELECT table_name
FROM user_tables
ORDER BY table_name;