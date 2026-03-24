BEGIN ;-- Сеанс 1
BEGIN;-- Сеанс 2
UPDATE pizzeria SET rating = 0.3 WHERE id = 1;-- Сеанс 1
UPDATE pizzeria SET rating = 0.4 WHERE id = 2;-- Сеанс 2
UPDATE pizzeria SET rating = 0.3 WHERE id = 2;-- Сеанс 1
UPDATE pizzeria SET rating = 0.4 WHERE id = 1;-- Сеанс 2
COMMIT ;-- Сеанс 1
COMMIT ;-- Сеанс 2