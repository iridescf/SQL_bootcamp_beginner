SELECT tab1.name AS person_name1, tab2.name AS person_name2, tab1.address AS common_address FROM person tab1
JOIN person tab2 ON tab1.address=tab2.address AND tab1.id>tab2.id
ORDER BY person_name1, person_name2, common_address;