-- Customer order history with line count and order value.
SELECT c.customer_id, c.first_name, c.last_name, o.order_id, o.ordered_at,
       count(oi.order_item_id) AS line_count,
       coalesce(sum(oi.quantity * oi.unit_price), 0)::numeric(12,2) AS order_total
FROM customer c
JOIN customer_order o ON o.customer_id = c.customer_id
LEFT JOIN order_item oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, c.first_name, c.last_name, o.order_id, o.ordered_at
ORDER BY o.ordered_at DESC;
