BEGIN ISOLATION LEVEL READ COMMITTED;-- Сеанс 1
BEGIN ISOLATION LEVEL READ COMMITTED;-- Сеанс 2
SELECT SUM(rating) FROM pizzeria;-- Сеанс 1
INSERT INTO pizzeria VALUES ('10','Kazan Pizza','5');-- Сеанс 2
COMMIT ;-- Сеанс 2
SELECT SUM(rating) FROM pizzeria;-- Сеанс 1
COMMIT;-- Сеанс 1
SELECT SUM(rating) FROM pizzeria;-- Сеанс 1
SELECT SUM(rating) FROM pizzeria;-- Сеанс 2