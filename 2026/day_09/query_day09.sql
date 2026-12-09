SELECT
    elv.name AS elf,
    COUNT(*) AS entries
FROM nice_list_log AS nll
INNER JOIN elves AS elv ON nll.recorded_by = elv.id
INNER JOIN elf_leave AS el
    ON
        nll.recorded_by = el.elf_id
        AND DATE(nll.logged_at) BETWEEN el.from_date AND el.to_date
GROUP BY elv.name
ORDER BY COUNT(*) DESC, elv.name;
