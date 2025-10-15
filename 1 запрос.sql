SELECT
    category.name AS category_name,
    COUNT(film_category.film_id) AS number_of_films
FROM
    category
JOIN
    film_category ON category.category_id = film_category.category_id
GROUP BY
    category.name
ORDER BY
    number_of_films DESC;