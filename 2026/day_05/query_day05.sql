WITH child_score AS (
    SELECT
        child_id,
        SUM(points) AS score
    FROM nice_list_log
    GROUP BY child_id
)

SELECT
    CASE
        WHEN score >= 0 THEN 'nice'
        ELSE 'naughty'
    END AS status,
    COUNT(*) AS children
FROM child_score
GROUP BY status
