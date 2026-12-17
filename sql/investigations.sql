-- Investigation 001: Orders stuck in pending despite successful payment
-- Objective: Identify orders where payment succeeded but order processing
--             has not reached completion.

SELECT
    orders.id,
    users.username,
    orders.order_date,
    orders.status,
    orders.total_amount,
    orders.payment_status
FROM orders
JOIN users
    ON orders.user_id = users.id
WHERE orders.status = 'pending'
  AND orders.payment_status = 'paid';

-- Investigation 002: Payment status breakdown
-- Objective: Summarize transaction counts and monetary values
--             by payment status.

SELECT
    payment_status,
    COUNT(*) AS transaction_count,
    SUM(total_amount) AS total_value
FROM orders
GROUP BY payment_status
ORDER BY payment_status;


-- Investigation 003: Orders with missing customer records
-- Objective: Identify orders referencing users that do not exist.

SELECT
    orders.id AS order_id,
    orders.user_id,
    orders.order_date,
    orders.total_amount,
    orders.status
FROM orders
LEFT JOIN users
    ON orders.user_id = users.id
WHERE users.id IS NULL;
