DROP DATABASE IF EXISTS samochody;
CREATE DATABASE samochody;
USE samochody;

CREATE TABLE uzytkownik (
ID int PRIMARY KEY AUTO_INCREMENT,
nazwa_uzytkownika varchar(12) NOT NULL UNIQUE,
email varchar(50),
data_rejestracji DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE post (
ID int PRIMARY KEY AUTO_INCREMENT,
zdjecie varchar(60),
data_utworzenia DATETIME DEFAULT CURRENT_TIMESTAMP,
autor int NOT NULL,
opis varchar(255),
lokalizacja POINT,
FOREIGN KEY (autor) REFERENCES uzytkownik(ID)
);