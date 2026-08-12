CREATE OR REPLACE VIEW customers_orders_summary AS
SELECT
    c.id,
    c.name,
    COUNT(o.id)          AS orders,
    SUM(o.total)         AS total_spent,
    AVG(o.total)         AS average_ticket
FROM customers c
INNER JOIN orders o ON o.customer_id = c.id
WHERE o.paid_at IS NOT NULL
GROUP BY c.id, c.name
ORDER BY total_spent DESC;
