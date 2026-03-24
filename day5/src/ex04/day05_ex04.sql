CREATE UNIQUE INDEX idx_menu_unique ON menu (pizzeria_id,pizza_name);
--DROP INDEX idx_menu_unique;
SET enable_seqscan = OFF;
EXPLAIN ANALYZE

SELECT pizzeria_id,pizza_name FROM menu;