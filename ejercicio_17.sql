SELECT
    CASE
        WHEN aboard IS NULL OR aboard = 0 THEN 'Sin datos'
        WHEN fatalities = aboard THEN 'Sin supervivientes'
        ELSE 'Con supervivientes'
    END AS resultado,
    COUNT(*) AS accidentes
FROM crash
GROUP BY resultado
ORDER BY accidentes DESC;