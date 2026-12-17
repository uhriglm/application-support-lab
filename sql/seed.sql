
-- Northstar sample data

INSERT INTO users (id, username, email, status)
VALUES
    (1, 'alice', 'alice@northstar.local', 'active'),
    (2, 'bob', 'bob@northstar.local', 'active'),
    (3, 'charlie', 'charlie@northstar.local', 'disabled'),
    (4, 'diana', 'diana@northstar.local', 'active'),
    (5, 'eric', 'eric@northstar.local', 'locked');

INSERT INTO orders
    (id, user_id, order_date, status, total_amount, payment_status)
VALUES
    (1001, 1, '2026-12-01', 'completed', 120.50, 'paid'),
    (1002, 1, '2026-12-02', 'pending', 89.99, 'paid'),
    (1003, 2, '2026-12-02', 'cancelled', 45.00, 'failed'),
    (1004, 2, '2026-12-03', 'processing', 250.00, 'paid'),
    (1005, 3, '2026-12-04', 'completed', 75.00, 'paid'),
    (1006, 4, '2026-12-05', 'pending', 199.99, 'pending'),
    (1007, 4, '2026-12-06', 'completed', 310.00, 'paid'),
    (1008, 5, '2026-12-07', 'processing', 60.00, 'paid'),
    (1009, 1, '2026-12-08', 'cancelled', 35.00, 'refunded'),
    (1010, 2, '2026-12-09', 'pending', 150.00, 'paid');

