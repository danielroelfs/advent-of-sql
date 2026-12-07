SELECT
    DATE(logged_at) AS night,
    COUNT(*) AS entries
FROM nice_list_log
WHERE TIME(logged_at) BETWEEN '00:00:00' AND '04:59:59'
GROUP BY night
ORDER BY night
