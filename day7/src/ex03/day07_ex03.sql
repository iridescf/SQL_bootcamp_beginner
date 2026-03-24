SELECT name,sum(count) AS total_count FROM (
(SELECT pizzeria.name,count(pizzeria.name),'order' AS action_type FROM person_order
JOIN menu ON menu.id=person_order.menu_id
JOIN pizzeria ON menu.pizzeria_id=pizzeria.id
GROUP BY pizzeria.name
ORDER BY count DESC
)
UNION
(SELECT pizzeria.name,count(pizzeria.name), 'visit' AS action_type FROM person_visits
JOIN pizzeria ON pizzeria.id=person_visits.pizzeria_id
GROUP BY pizzeria.name 
ORDER BY count DESC 
)) AS res
GROUP BY name
ORDER BY total_count DESC,name ASC;
