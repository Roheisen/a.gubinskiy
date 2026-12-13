-- Film genre with at least two sold titles and their average line price.
SELECT g.genre_id, g.name,
       count(DISTINCT p.product_id) AS distinct_titles,
       sum(oi.quantity) AS units_sold,
       round(avg(oi.unit_price), 2) AS average_unit_price
FROM genre g
JOIN product_genre pg ON pg.genre_id = g.genre_id
JOIN product p ON p.product_id = pg.product_id AND p.product_type = 'film'
JOIN order_item oi ON oi.product_id = p.product_id
JOIN customer_order o ON o.order_id = oi.order_id AND o.status IN ('paid','fulfilled')
GROUP BY g.genre_id, g.name
HAVING count(DISTINCT p.product_id) >= 2
ORDER BY units_sold DESC, g.name;
