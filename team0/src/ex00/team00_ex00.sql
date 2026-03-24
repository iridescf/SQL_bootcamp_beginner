CREATE TABLE nodes (
    point1 TEXT,
    point2 TEXT,
    cost INTEGER
);

INSERT INTO nodes
VALUES ('a', 'b', 10),
    ('a', 'c', 15),
('a', 'd', 20),
    ('b', 'a', 10),
('b', 'c', 35),
    ('b', 'd', 25),
    ('c', 'a', 15),
    ('c', 'b', 35),
('c', 'd', 30),
    ('d', 'a', 20),
('d', 'b', 25),
    ('d', 'c', 30);

WITH RECURSIVE tsp (route, last_node, total_cost) AS (
    --рекурсивный запрос 
    SELECT ARRAY ['a']::TEXT [],
        'a',
        0 -- изначальное значение
    UNION ALL
    SELECT --добавлем следующие города
        route || n.point2,
        n.point2,
        total_cost + n.cost
    FROM tsp
        JOIN nodes n ON tsp.last_node = n.point1
    WHERE NOT n.point2 = ANY(route) --проверяем что уже использованые города
),
final_routes AS (
    --добавляем последний узел и формируем талицу
    SELECT array_to_string(route || ARRAY ['a'], ',') AS tour,
        --переводим путь в строку и добавляем конечную
        total_cost + (
            SELECT cost
            FROM nodes
            WHERE point1 = last_node
                AND point2 = 'a'
        ) AS total_cost --формируем весь cost 
    FROM tsp
    WHERE array_length(route, 1) = (
            SELECT COUNT(DISTINCT point1)
            FROM nodes
        ) -- берем только полные пути
)

SELECT total_cost,
    '{' || tour || '}' AS tour
FROM final_routes
WHERE total_cost = (
        SELECT min(total_cost)
        FROM final_routes
    )
ORDER BY total_cost,
    tour;