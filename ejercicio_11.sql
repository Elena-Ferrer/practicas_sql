SELECT
    CASE
        WHEN runtime < 90 THEN 'Corta'
        WHEN runtime <= 120 THEN 'Normal'
        ELSE 'Larga'
    END AS tipo,
    COUNT(*) AS peliculas
FROM movies
WHERE runtime IS NOT NULL
GROUP BY tipo
ORDER BY peliculas DESC;