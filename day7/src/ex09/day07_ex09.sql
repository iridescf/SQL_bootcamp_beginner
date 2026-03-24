SELECT
address,formula,average,
CASE WHEN formula>average THEN 'true' ELSE 'false' END AS comparison
FROM
(SELECT 
address,
ROUND(max(age::NUMERIC)-((min(age::NUMERIC))/(max(age::NUMERIC))),2) AS formula,
ROUND(AVG(age),2) AS average
FROM person
GROUP BY address) AS temp
ORDER BY address;

