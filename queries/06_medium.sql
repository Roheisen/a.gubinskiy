-- Catalog titles grouped by genre.
SELECT g.name AS genre, p.product_type, p.title, p.release_date
FROM genre g
JOIN product_genre pg ON pg.genre_id = g.genre_id
JOIN product p ON p.product_id = pg.product_id
WHERE p.is_active
ORDER BY g.name, p.product_type, p.title;
