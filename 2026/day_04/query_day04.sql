SELECT
    ty.category,
    SUM(ty.build_minutes) / 60.0 AS hours
FROM toys AS ty
INNER JOIN wishes AS wsh ON ty.id = wsh.toy_id
GROUP BY ty.category
ORDER BY SUM(ty.build_minutes) DESC;
