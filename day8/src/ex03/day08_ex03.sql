BEGIN ISOLATION LEVEL READ COMMITTED; -- Сеанс 1
BEGIN ISOLATION LEVEL READ COMMITTED; -- Сеанс 2
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- Сеанс 1
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';-- Сеанс 2
COMMIT;-- Сеанс 2
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';-- Сеанс 1
COMMIT;-- Сеанс 1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';-- Сеанс 1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';-- Сеанс 2
