-- Active film catalog, newest first.
SELECT product_id, title, release_date, age_rating, price
FROM product
WHERE product_type = 'film' AND is_active
ORDER BY release_date DESC, product_id;
