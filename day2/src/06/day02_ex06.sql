SELECT
menu.pizza_name,
pizzeria.name AS pizzeria_name
FROM
person_order
JOIN menu ON menu.id=person_order.menu_id
JOIN pizzeria ON pizzeria.id=menu.pizzeria_id
WHERE person_order.person_id IN (SELECT id FROM person WHERE name='Denis' OR name='Anna')
ORDER BY pizza_name ASC, pizzeria_name ASC;