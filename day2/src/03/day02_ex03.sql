WITH "tmp" AS (
    SELECT generate_series('2022-01-01'::DATE,'2022-01-10'::DATE,'1 day'::INTERVAL)::DATE AS "missing_date"
),
vsdate AS (
    SELECT visit_date,person_id FROM person_visits WHERE person_id=1 OR person_id=2
)

SELECT tmp.missing_date FROM tmp
LEFT JOIN vsdate
ON tmp.missing_date = vsdate.visit_date
WHERE vsdate.visit_date ISNULL
ORDER BY missing_date ASC;