--INSERT INTO menu VALUES ((SELECT MAX(id)+1 FROM menu),(SELECT id FROM pizzeria WHERE name='Dominos'),'sicilian pizza',900)

-- INSERT INTO person_visits VALUES ((SELECT MAX(id)+1 FROM person_visits),(SELECT id FROM person WHERE name='Denis'),(SELECT id FROM pizzeria WHERE name='Dominos'),'2022-02-24');
-- INSERT INTO person_visits VALUES ((SELECT MAX(id)+1 FROM person_visits),(SELECT id FROM person WHERE name='Irina'),(SELECT id FROM pizzeria WHERE name='Dominos'),'2022-02-24');
-- INSERT INTO person_visits VALUES ((SELECT MAX(id)+1 FROM person_visits),(SELECT id FROM person WHERE name='Dmitriy'),(SELECT id FROM pizzeria WHERE name='DoDo Pizza'),'2022-01-08');
-- INSERT INTO person_order VALUES ((SELECT MAX(id)+1 FROM person_order),(SELECT id FROM person WHERE name='Denis'),(SELECT id FROM menu WHERE pizza_name='sicilian pizza'),'2022-02-24');
-- INSERT INTO person_order VALUES ((SELECT MAX(id)+1 FROM person_order),(SELECT id FROM person WHERE name='Irina'),(SELECT id FROM menu WHERE pizza_name='sicilian pizza'),'2022-02-24');

CREATE INDEX idx_menu_pizzeria_id ON menu (pizzeria_id);
CREATE INDEX idx_person_visits_person_id ON person_visits (person_id);
CREATE INDEX idx_person_visits_pizzeria_id ON person_visits (pizzeria_id);
CREATE INDEX idx_person_order_person_id ON person_order (person_id);
CREATE INDEX idx_person_order_menu_id ON person_order (menu_id);
