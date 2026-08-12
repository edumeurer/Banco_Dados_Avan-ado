CREATE OR REPLACE VIEW products_best_sellers_24h AS
SELECT
    p.id,
    p.name,
    SUM(oi.quantity) AS quantity
FROM order_items oi
INNER JOIN orders o   ON o.id = oi.order_id
INNER JOIN products p ON p.id = oi.product_id
WHERE o.paid_at IS NOT NULL
  AND o.paid_at >= NOW() - INTERVAL '24 hours'
GROUP BY p.id, p.name
HAVING SUM(oi.quantity) > 25
ORDER BY quantity DESC;
