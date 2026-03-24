SELECT
    COALESCE(utab.name,'not defined') AS name,
    COALESCE(lastname,'not defined') AS lastname,
    balance.type,
    sum(balance.money) AS volume,
    COALESCE(latest_date.name,'not defined') AS currency_name,
    COALESCE(latest_date.rate_to_usd, 1) AS last_rate_to_usd,
    CAST(
        (sum(balance.money) * COALESCE(latest_date.rate_to_usd, 1))
     AS FLOAT) AS total_volume_in_usd
FROM "user" utab
RIGHT JOIN balance ON balance.user_id=utab.id
LEFT JOIN (
    SELECT DISTINCT ON (name) *
    FROM currency
    ORDER BY name,updated DESC
    ) latest_date 
    ON balance.currency_id=latest_date.id
GROUP BY 
    utab.name,
    lastname,
    type,
    latest_date.name,
    latest_date.rate_to_usd
ORDER BY
    name DESC,
    lastname ASC,
    type ASC;