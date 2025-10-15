SELECT
    category.name AS category_name,
    SUM(payment.amount) AS total_revenue
FROM
    category
JOIN
    film_category ON category.category_id = film_category.category_id
JOIN
    inventory ON film_category.film_id = inventory.film_id
JOIN
    rental ON inventory.inventory_id = rental.inventory_id
JOIN
    payment ON rental.rental_id = payment.rental_id
GROUP BY
    category.name
ORDER BY
    total_revenue DESC
LIMIT 1;