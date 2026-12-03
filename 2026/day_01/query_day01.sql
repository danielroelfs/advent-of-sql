SELECT
    ty.name AS toy,
    COUNT(*) AS wishes
FROM wishes AS wsh
INNER JOIN toys AS ty ON wsh.toy_id = ty.id
GROUP BY ty.name
ORDER BY COUNT(*) DESC, ty.name
LIMIT 3;
