SELECT city.name, country.name, city.population
FROM city
INNER JOIN country ON city.countrycode = country.code
WHERE city.population > 8000000
ORDER BY city.population DESC;