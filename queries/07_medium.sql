-- Game platforms and developers from the shared catalog and typed details.
SELECT p.title, p.release_date, d.platform, d.developer
FROM product p
JOIN product_detail d ON d.product_id = p.product_id
WHERE p.product_type = 'game' AND p.is_active
ORDER BY p.title;

-- Three complex queries (multi-table aggregates and ranking)
