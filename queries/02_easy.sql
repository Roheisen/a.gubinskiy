-- Games priced below 20 units.
SELECT sku, title, price
FROM product
WHERE product_type = 'game' AND is_active AND price < 20
ORDER BY price, title;
