SELECT person.name FROM person_order 
JOIN person ON person.id=person_order.person_id 
JOIN menu ON menu.id=person_order.menu_id
WHERE gender='male' 
AND (address='Moscow' OR address='Samara') 
AND (pizza_name='pepperoni pizza' OR pizza_name='mushroom pizza')
ORDER BY person.name DESC;