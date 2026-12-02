SELECT
    country,
    COUNT(*) AS children
FROM children
GROUP BY country
ORDER BY COUNT(*) DESC, country;
