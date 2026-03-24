BEGIN ISOLATION LEVEL REPEATABLE READ;-- Сеанс 1
BEGIN ISOLATION LEVEL REPEATABLE READ;-- Сеанс 2
SELECT SUM(rating) FROM pizzeria;-- Сеанс 1
INSERT INTO pizzeria VALUES ('11','Kazan Pizza 2','4');-- Сеанс 2
COMMIT;-- Сеанс 2
SELECT SUM(rating) FROM pizzeria;-- Сеанс 1
COMMIT;-- Сеанс 1
SELECT SUM(rating) FROM pizzeria;-- Сеанс 1
SELECT SUM(rating) FROM pizzeria;-- Сеанс 2

