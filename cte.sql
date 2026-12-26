
WITH customer_spending AS (
    SELECT
        customer_id,
        SUM(amount) AS total_spent
    FROM transactions
    WHERE status = 'Success'
    GROUP BY customer_id
)

SELECT
    customer_id,
    total_spent
FROM customer_spending
WHERE total_spent > 30000
ORDER BY total_spent DESC;
