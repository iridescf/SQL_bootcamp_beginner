SELECT person.name,menu.pizza_name,ROUND(price-(price*discount/100)) AS discount_price,pizzeria.name AS pizzeria_name FROM person_order
JOIN person on person.id=person_order.person_id
JOIN menu on menu.id=person_order.menu_id
JOIN person_discounts on person_discounts.person_id=person_order.person_id AND person_discounts.pizzeria_id=menu.pizzeria_id
JOIN pizzeria on pizzeria.id=menu.pizzeria_id
ORDER BY person.name,pizza_name;