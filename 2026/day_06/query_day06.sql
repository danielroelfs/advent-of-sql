WITH child_score_before AS (
    SELECT
        child_id,
        SUM(points) AS score_before
    FROM nice_list_log
    WHERE logged_at < '2026-11-17'
    GROUP BY child_id
),

child_score_now AS (
    SELECT
        child_id,
        SUM(points) AS score_now
    FROM nice_list_log
    GROUP BY child_id
)


SELECT COUNT(*) AS children
FROM children AS cld
LEFT JOIN child_score_now AS csn ON cld.id = csn.child_id
LEFT JOIN child_score_before AS csb ON cld.id = csb.child_id
WHERE
    1 = 1
    AND COALESCE(csb.score_before, 1) >= 0
    AND COALESCE(csn.score_now, 1) < 0;
