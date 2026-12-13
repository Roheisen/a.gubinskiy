-- Recent paid or pending customer_order.
SELECT order_id, customer_id, ordered_at, status, currency
FROM customer_order
WHERE status IN ('paid','pending')
ORDER BY ordered_at DESC, order_id;
