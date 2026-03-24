SELECT person.name FROM person_order 
JOIN person ON person.id=person_order.person_id 
JOIN menu ON menu.id=person_order.menu_id
WHERE gender='female' 
AND pizza_name IN ('pepperoni pizza' ,'cheese pizza')
GROUP BY person.name
HAVING COUNT(DISTINCT menu.pizza_name) = 2
ORDER BY person.name ASC;