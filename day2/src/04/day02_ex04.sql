SELECT 
tmp.pizza_name,
pizzeria.name AS pizzeria_name,
tmp.price
FROM 
(SELECT pizza_name,price,pizzeria_id FROM menu WHERE pizza_name='pepperoni pizza' OR pizza_name='mushroom pizza') AS "tmp"
JOIN pizzeria ON pizzeria.id = tmp.pizzeria_id
ORDER BY pizza_name ASC,pizzeria_name ASC;