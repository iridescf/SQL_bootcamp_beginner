INSERT INTO person_order SELECT
generate_series((SELECT max(id)+1 FROM person_order),(SELECT max(person_order.id)+max(person.id) FROM person_order,person),1),
generate_series((SELECT min(id) FROM person),(SELECT max(id) FROM person),1),
(SELECT id FROM menu WHERE pizza_name='greek pizza'),
'2022-02-25'
RETURNING *;