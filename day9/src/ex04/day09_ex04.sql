CREATE FUNCTION fnc_persons_male() 
RETURNS TABLE (
    id BIGINT,
    name varchar,
  age integer,
  gender varchar,
  address varchar
) AS $$
SELECT * FROM person WHERE gender = 'male'
$$ LANGUAGE SQL;

CREATE FUNCTION fnc_persons_female() 
RETURNS TABLE (
    id BIGINT,
    name varchar,
  age integer,
  gender varchar,
  address varchar
) AS $$
SELECT * FROM person WHERE gender = 'female'
$$ LANGUAGE SQL;

SELECT *
FROM fnc_persons_male();

SELECT *
FROM fnc_persons_female();