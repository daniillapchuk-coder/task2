WITH RankedCategories AS (
    SELECT
        category.name AS category_name,
        CASE
            WHEN city.city ILIKE 'a%' THEN 'Города на букву "A"'
            WHEN city.city LIKE '%-%' THEN 'Города с дефисом'
        END AS city_group,
        SUM(EXTRACT(EPOCH FROM (rental.return_date - rental.rental_date))) / 3600 AS total_rental_hours,
        RANK() OVER (
            PARTITION BY
                CASE
                    WHEN city.city ILIKE 'a%' THEN 'Города на букву "A"'
                    WHEN city.city LIKE '%-%' THEN 'Города с дефисом'
                END
            ORDER BY
                SUM(EXTRACT(EPOCH FROM (rental.return_date - rental.rental_date))) DESC
        ) AS rnk
    FROM
        rental
    JOIN
        inventory ON rental.inventory_id = inventory.inventory_id
    JOIN
        film_category ON inventory.film_id = film_category.film_id
    JOIN
        category ON film_category.category_id = category.category_id
    JOIN
        customer ON rental.customer_id = customer.customer_id
    JOIN
        address ON customer.address_id = address.address_id
    JOIN
        city ON address.city_id = city.city_id
    WHERE
        rental.return_date IS NOT NULL AND (city.city ILIKE 'a%' OR city.city LIKE '%-%')
    GROUP BY
        city_group, category.name
)
SELECT
    city_group,
    category_name,
    total_rental_hours
FROM
    RankedCategories
WHERE
    rnk = 1;