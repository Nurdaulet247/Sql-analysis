
WITH customer_stats AS (
    SELECT
        c.customer_id,
        c.customer_name,

        COUNT(DISTINCT o.order_id) AS total_orders,

        SUM(
            oi.quantity * oi.unit_price *
            (1 - oi.discount_pct / 100)
        ) AS total_revenue,

        SUM(
            oi.quantity * oi.unit_price *
            (1 - oi.discount_pct / 100)
        ) / COUNT(DISTINCT o.order_id)
            AS average_order_value

    FROM orders o

    INNER JOIN customers c
        ON o.customer_id = c.customer_id

    INNER JOIN order_items oi
        ON o.order_id = oi.order_id

    WHERE o.status = 'Completed'

    GROUP BY
        c.customer_id,
        c.customer_name
)

SELECT
    *,
    CASE
        WHEN total_revenue >= 500000 THEN 'VIP'
        WHEN total_revenue >= 200000 THEN 'Regular'
        ELSE 'Low Value'
    END AS customer_segment

FROM customer_stats

ORDER BY total_revenue DESC;
