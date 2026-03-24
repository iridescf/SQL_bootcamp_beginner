
CREATE OR REPLACE FUNCTION fnc_person_visits_and_eats_on_date(
pperson varchar DEFAULT 'Dmitriy',
pprice numeric DEFAULT 500,
pdate date DEFAULT '2022-01-08') 
RETURNS TABLE (
    pizzeria_name varchar
) AS $$
BEGIN
RETURN QUERY
SELECT DISTINCT pizzeria.name FROM person_visits
JOIN person ON person.id=person_visits.person_id
JOIN pizzeria ON pizzeria.id=person_visits.pizzeria_id
JOIN menu ON pizzeria.id=menu.pizzeria_id
WHERE person.name = pperson AND price < pprice AND visit_date = pdate;
END;
$$ LANGUAGE plpgsql;

select *
from fnc_person_visits_and_eats_on_date(pprice := 800);

select *
from fnc_person_visits_and_eats_on_date
(pperson := 'Anna',pprice := 1300,pdate := '2022-01-01');


-- SELECT pizzeria.name FROM person_visits
-- JOIN person ON person.id=person_visits.person_id
-- JOIN pizzeria ON pizzeria.id=person_visits.pizzeria_id
-- JOIN menu ON pizzeria.id=menu.pizzeria_id
-- WHERE person.name = 'Dmitriy' AND price < 800 AND visit_date = '2022-01-08';

-- SELECT DISTINCT pizzeria.name FROM person_visits
-- JOIN person ON person.id=person_visits.person_id
-- JOIN pizzeria ON pizzeria.id=person_visits.pizzeria_id
-- JOIN menu ON pizzeria.id=menu.pizzeria_id
-- WHERE person.name = 'Anna' AND price < 1300 AND visit_date = '2022-01-01';