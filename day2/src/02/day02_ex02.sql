SELECT 
COALESCE (person.name, '-') AS person_name,
tmp.visit_date,
COALESCE (pizzeria.name, '-') AS pizzeria_name
FROM 
(SELECT visit_date,pizzeria_id,person_id FROM person_visits WHERE visit_date BETWEEN '2022-01-01' AND '2022-01-03') AS "tmp"
FULL JOIN person ON tmp.person_id = person.id 
FULL JOIN pizzeria ON tmp.pizzeria_id = pizzeria.id
ORDER BY person_name ASC, visit_date ASC, pizzeria_name ASC;