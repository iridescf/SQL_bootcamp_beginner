SELECT "name" || ' (age:' || "age"|| ',gender:''' || "gender" || ''',address:''' || "address"|| ''')' 
AS "person information" FROM person 
ORDER BY "person information" ASC