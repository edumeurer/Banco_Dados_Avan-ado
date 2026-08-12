-- =====================================================
-- View 1: orders_paid_on_current_month
-- =====================================================
CREATE OR REPLACE VIEW orders_paid_on_current_month AS
SELECT
    o.id,
    o.paid_at,
    o.total
FROM orders o
WHERE o.paid_at IS NOT NULL
  AND o.paid_at >= DATE_TRUNC('month', CURRENT_DATE)
  AND o.paid_at <  DATE_TRUNC('month', CURRENT_DATE) + INTERVAL '1 month'
ORDER BY o.paid_at;

-- =====================================================
-- View 2: products_best_sellers_24h
-- =====================================================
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

-- =====================================================
-- View 3: customers_ranking_30d
-- =====================================================
CREATE OR REPLACE VIEW customers_ranking_30d AS
SELECT
    c.id,
    c.name,
    SUM(o.total) AS total
FROM orders o
INNER JOIN customers c ON c.id = o.customer_id
WHERE o.paid_at IS NOT NULL
  AND o.paid_at >= NOW() - INTERVAL '30 days'
GROUP BY c.id, c.name
ORDER BY total DESC;
