BEGIN; -- Сеанс 1

BEGIN; -- Сеанс 2

SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- Сеанс 1

SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- Сеанс 2

UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut'; -- Сеанс 1

UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut'; -- Сеанс 2

COMMIT; -- Сеанс 1

COMMIT; -- Сеанс 2

SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- Сеанс 1

SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; -- Сеанс 2