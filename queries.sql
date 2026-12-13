-- Four simple queries (single-table selections)
-- 1. Active film catalog, newest first.
SELECT product_id, title, release_date, age_rating, price
FROM product
WHERE product_type = 'film' AND is_active
ORDER BY release_date DESC, product_id;

-- 2. Games priced below 20 units.
SELECT sku, title, price
FROM product
WHERE product_type = 'game' AND is_active AND price < 20
ORDER BY price, title;

-- 3. Recent paid or pending customer_order.
SELECT order_id, customer_id, ordered_at, status, currency
FROM customer_order
WHERE status IN ('paid','pending')
ORDER BY ordered_at DESC, order_id;

-- 4. Genres applicable to games.
SELECT genre_id, name
FROM genre
WHERE applies_to IN ('game','both')
ORDER BY name;

-- Three medium queries (ordinary joins and grouping)
-- 5. Customer order history with line count and order value.
SELECT c.customer_id, c.first_name, c.last_name, o.order_id, o.ordered_at,
       count(oi.order_item_id) AS line_count,
       coalesce(sum(oi.quantity * oi.unit_price), 0)::numeric(12,2) AS order_total
FROM customer c
JOIN customer_order o ON o.customer_id = c.customer_id
LEFT JOIN order_item oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, c.first_name, c.last_name, o.order_id, o.ordered_at
ORDER BY o.ordered_at DESC;

-- 6. Catalog titles grouped by genre.
SELECT g.name AS genre, p.product_type, p.title, p.release_date
FROM genre g
JOIN product_genre pg ON pg.genre_id = g.genre_id
JOIN product p ON p.product_id = pg.product_id
WHERE p.is_active
ORDER BY g.name, p.product_type, p.title;

-- 7. Game platforms and developers from the shared catalog and typed details.
SELECT p.title, p.release_date, d.platform, d.developer
FROM product p
JOIN product_detail d ON d.product_id = p.product_id
WHERE p.product_type = 'game' AND p.is_active
ORDER BY p.title;

-- Three complex queries (multi-table aggregates and ranking)
-- 8. Best-selling product by paid/fulfilled revenue; include ties at rank 1.
WITH product_sales AS (
    SELECT p.product_id, p.title, p.product_type,
           sum(oi.quantity * oi.unit_price)::numeric(12,2) AS revenue,
           sum(oi.quantity) AS units_sold
    FROM product p
    JOIN order_item oi ON oi.product_id = p.product_id
    JOIN customer_order o ON o.order_id = oi.order_id
    WHERE o.status IN ('paid','fulfilled')
    GROUP BY p.product_id, p.title, p.product_type
), ranked AS (
    SELECT *, dense_rank() OVER (ORDER BY revenue DESC) AS revenue_rank
    FROM product_sales
)
SELECT product_id, title, product_type, revenue, units_sold
FROM ranked
WHERE revenue_rank = 1
ORDER BY title;

-- 9. Customers with at least two completed purchases, ranked by lifetime spend.
SELECT c.customer_id, c.first_name, c.last_name,
       count(DISTINCT o.order_id) AS completed_orders,
       sum(oi.quantity * oi.unit_price)::numeric(12,2) AS lifetime_spend
FROM customer c
JOIN customer_order o ON o.customer_id = c.customer_id AND o.status = 'fulfilled'
JOIN order_item oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING count(DISTINCT o.order_id) >= 2
ORDER BY lifetime_spend DESC, c.customer_id;

-- 10. Film genre with at least two sold titles and their average line price.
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
