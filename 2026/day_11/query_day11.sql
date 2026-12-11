SELECT
    rnd.name AS reindeer,
    MAX(flgt.flown_on) AS last_flight
FROM flights AS flgt
INNER JOIN reindeer AS rnd ON flgt.reindeer_id = rnd.id
GROUP BY flgt.reindeer_id
HAVING MAX(flgt.flown_on) < '2026-11-26'
ORDER BY rnd.name
