-- insert into currency values (100, 'EUR', 0.85, '2022-01-01 13:29');
-- insert into currency values (100, 'EUR', 0.79, '2022-01-08 13:29');

SELECT
    COALESCE(utab.name,'not defined') AS name,
    COALESCE(lastname,'not defined') AS lastname,
    COALESCE(cur_name.name,'not defined') AS currency_name,
    CAST(
    balance.money * COALESCE(
        (
            SELECT currency.rate_to_usd
            FROM currency 
            WHERE currency.id = balance.currency_id 
                AND currency.updated < balance.updated
            ORDER BY currency.updated DESC
            LIMIT 1
        ),
        (
            SELECT currency.rate_to_usd
            FROM currency
            WHERE   currency.id = balance.currency_id
                AND currency.updated > balance.updated
            ORDER BY currency.updated ASC
            LIMIT 1
        ),
        1
    )
     AS FLOAT) AS currency_in_usd
FROM balance
LEFT JOIN "user" utab ON balance.user_id=utab.id
JOIN (
        SELECT DISTINCT id,name FROM currency
    )
    AS cur_name ON cur_name.id=balance.currency_id
ORDER BY
    name DESC,
    lastname ASC,
    currency_name ASC;
