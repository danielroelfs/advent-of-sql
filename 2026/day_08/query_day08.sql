SELECT
    elv.name AS elf,
    COUNT(*) AS entries
FROM nice_list_log AS nll
INNER JOIN elves AS elv ON nll.recorded_by = elv.id
WHERE TIME(nll.logged_at) BETWEEN '00:00:00' AND '04:59:59'
GROUP BY elv.name
ORDER BY COUNT(*) DESC, elv.name;
