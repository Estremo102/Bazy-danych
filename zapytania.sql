-- Znajdź uczniów, którzy mają średnią powyżej 4.5
SELECT u.imie, u.nazwisko, ROUND(AVG(o.ocena), 2)
FROM uczniowie u
JOIN oceny o ON u.id = o.uczen_id
GROUP BY u.id, u.imie, u.nazwisko
HAVING AVG(o.ocena) > 4.5;

-- Pokaż nauczycieli, którzy nie mają przypisanych przedmiotów (LEFT JOIN)
SELECT imie, nazwisko 
FROM nauczyciele n 
LEFT JOIN przedmioty p 
ON n.id = p.nauczyciel_id 
WHERE p.id IS NULL;

-- Wyświetl TOP 3 uczniów z najlepszymi średnimi
SELECT u.imie, u.nazwisko, ROUND(AVG(o.ocena), 2) AS srednia
FROM uczniowie u
JOIN oceny o ON u.id = o.uczen_id
GROUP BY u.id, u.imie, u.nazwisko
ORDER BY srednia DESC
LIMIT 3;

-- Policz ile uczniów otrzymało każdą ocenę (1-6)
SELECT ocena, COUNT(*) as liczba_uczniow
FROM oceny
GROUP BY ocena;

-- Znajdź przedmioty, z których nie ma jeszcze żadnych ocen
SELECT p.nazwa FROM przedmioty p 
LEFT JOIN oceny o ON p.id = o.przedmiot_id 
WHERE o.przedmiot_id IS NULL;

-- Stwórz ranking klas według średniej ocen
SELECT u.klasa, ROUND(AVG(o.ocena), 2) AS srednia
FROM uczniowie u
JOIN oceny o ON u.id = o.uczen_id
GROUP BY u.klasa
ORDER BY srednia DESC;

-- Zmodyfikuj zapytanie 3 tak by zamiast limitu wyświetało ranking za pomocą RANK() i DENSE_RANK()
SELECT RANK() OVER (ORDER BY AVG(o.ocena) DESC) AS ranking, 
DENSE_RANK() OVER (ORDER BY AVG(o.ocena) DESC) AS dense_ranking, u.imie, u.nazwisko, 
ROUND(AVG(o.ocena), 2) AS srednia
FROM uczniowie u
JOIN oceny o ON u.id = o.uczen_id
GROUP BY u.id, u.imie, u.nazwisko
ORDER BY srednia DESC;

-- Zmodfikuj poprzednie zapytanie usuwając RANK() i grupując uczniów w klasach
SELECT DENSE_RANK() OVER (PARTITION BY u.klasa ORDER BY AVG(o.ocena) DESC) AS dense_ranking, u.imie, u.nazwisko, u.klasa, ROUND(AVG(o.ocena), 2) AS srednia
FROM uczniowie u
JOIN oceny o ON u.id = o.uczen_id
GROUP BY u.id, u.imie, u.nazwisko
ORDER BY u.klasa, srednia DESC;