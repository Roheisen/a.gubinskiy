-- Best-selling product by paid/fulfilled revenue; include ties at rank 1.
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
