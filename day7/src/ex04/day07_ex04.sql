SELECT name,count(name) AS count_of_visits FROM person_visits
JOIN person ON person.id=person_visits.person_id
GROUP BY name
HAVING count(name)>3;