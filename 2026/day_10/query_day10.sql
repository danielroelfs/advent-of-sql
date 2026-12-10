SELECT
    rnd.name AS reindeer,
    SUM(flt.km) AS km
FROM flights AS flt
INNER JOIN reindeer AS rnd ON flt.reindeer_id = rnd.id
WHERE flt.flown_on >= '2026-11-01' AND flt.flown_on <= '2026-11-31'
GROUP BY rnd.name
ORDER BY km DESC, rnd.name ASC;
