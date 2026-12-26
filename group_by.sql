

SELECT
    customer_id,
    SUM(amount) AS total_spent
FROM transactions
WHERE status = 'Success'
GROUP BY customer_id
ORDER BY total_spent DESC;

SELECT
    customer_id,
    SUM(amount) AS total_spent
FROM transactions
WHERE status = 'Success'
GROUP BY customer_id
HAVING SUM(amount) > 50000;


SELECT
    AVG(amount) AS avg_transaction
FROM transactions
WHERE status = 'Success';
