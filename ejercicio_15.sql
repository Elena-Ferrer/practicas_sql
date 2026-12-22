WITH media AS (
    SELECT ROUND(AVG(lifeexpectancy), 1) AS esperanza_media
    FROM country
    WHERE continent = 'Africa'
)

SELECT name, continent, lifeexpectancy, esperanza_media
FROM country, media
WHERE continent = 'Africa'
  AND lifeexpectancy > esperanza_media
ORDER BY lifeexpectancy DESC;