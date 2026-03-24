WITH
    tab AS (
    SELECT menu.pizza_name,menu.price,pizzeria.name,pizzeria.id 
    FROM menu
    JOIN pizzeria ON menu.pizzeria_id=pizzeria.id
    )
    
SELECT
    v1.pizza_name,v1.name AS pizzeria_name_1,v2.name AS pizzeria_name_2,v1.price
FROM tab v1
JOIN tab v2 ON v1.pizza_name = v2.pizza_name AND v1.price = v2.price AND v1.id > v2.id
ORDER BY pizza_name;