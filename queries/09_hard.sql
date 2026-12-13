-- Customers with at least two completed purchases, ranked by lifetime spend.
SELECT c.customer_id, c.first_name, c.last_name,
       count(DISTINCT o.order_id) AS completed_orders,
       sum(oi.quantity * oi.unit_price)::numeric(12,2) AS lifetime_spend
FROM customer c
JOIN customer_order o ON o.customer_id = c.customer_id AND o.status = 'fulfilled'
JOIN order_item oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING count(DISTINCT o.order_id) >= 2
ORDER BY lifetime_spend DESC, c.customer_id;
