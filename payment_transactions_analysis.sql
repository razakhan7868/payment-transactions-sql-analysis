-- ============================================================
--  PAYMENT TRANSACTIONS ANALYSIS
--  Author : Md Raza Khan
--  Tools  : MySQL / PostgreSQL
--  Dataset: Simulated payment transactions (fintech domain)
-- ============================================================


-- ============================================================
-- SECTION 1 : SCHEMA & SAMPLE DATA
-- ============================================================

CREATE TABLE transactions (
    transaction_id   VARCHAR(20) PRIMARY KEY,
    user_id          VARCHAR(20),
    merchant_id      VARCHAR(20),
    amount           DECIMAL(12, 2),
    currency         VARCHAR(5),
    payment_method   VARCHAR(20),   -- UPI, CARD, NETBANKING, WALLET
    status           VARCHAR(20),   -- SUCCESS, FAILED, PENDING, REFUNDED
    created_at       DATETIME,
    settled_at       DATETIME
);

CREATE TABLE users (
    user_id          VARCHAR(20) PRIMARY KEY,
    name             VARCHAR(100),
    city             VARCHAR(50),
    signup_date      DATE
);

CREATE TABLE merchants (
    merchant_id      VARCHAR(20) PRIMARY KEY,
    merchant_name    VARCHAR(100),
    category         VARCHAR(50),   -- Food, Travel, Retail, Gaming, etc.
    city             VARCHAR(50)
);

-- Sample Data — Transactions
INSERT INTO transactions VALUES
('TXN001', 'U01', 'M01', 1200.00, 'INR', 'UPI',        'SUCCESS',  '2024-01-05 10:23:00', '2024-01-06 10:23:00'),
('TXN002', 'U02', 'M02', 4500.00, 'INR', 'CARD',       'SUCCESS',  '2024-01-05 11:00:00', '2024-01-06 11:00:00'),
('TXN003', 'U01', 'M03', 800.00,  'INR', 'WALLET',     'FAILED',   '2024-01-05 12:15:00', NULL),
('TXN004', 'U03', 'M01', 2200.00, 'INR', 'NETBANKING', 'SUCCESS',  '2024-01-06 09:00:00', '2024-01-07 09:00:00'),
('TXN005', 'U04', 'M04', 350.00,  'INR', 'UPI',        'SUCCESS',  '2024-01-06 14:30:00', '2024-01-07 14:30:00'),
('TXN006', 'U02', 'M02', 9800.00, 'INR', 'CARD',       'REFUNDED', '2024-01-07 08:00:00', NULL),
('TXN007', 'U05', 'M05', 150.00,  'INR', 'UPI',        'SUCCESS',  '2024-01-07 09:45:00', '2024-01-08 09:45:00'),
('TXN008', 'U03', 'M03', 5600.00, 'INR', 'CARD',       'SUCCESS',  '2024-01-08 11:20:00', '2024-01-09 11:20:00'),
('TXN009', 'U06', 'M01', 300.00,  'INR', 'WALLET',     'FAILED',   '2024-01-08 13:00:00', NULL),
('TXN010', 'U01', 'M04', 1750.00, 'INR', 'UPI',        'SUCCESS',  '2024-01-09 16:00:00', '2024-01-10 16:00:00'),
('TXN011', 'U07', 'M02', 2300.00, 'INR', 'NETBANKING', 'SUCCESS',  '2024-01-10 10:10:00', '2024-01-11 10:10:00'),
('TXN012', 'U08', 'M05', 670.00,  'INR', 'UPI',        'PENDING',  '2024-01-10 17:00:00', NULL),
('TXN013', 'U04', 'M03', 430.00,  'INR', 'WALLET',     'SUCCESS',  '2024-01-11 08:30:00', '2024-01-12 08:30:00'),
('TXN014', 'U09', 'M01', 8900.00, 'INR', 'CARD',       'SUCCESS',  '2024-01-11 12:00:00', '2024-01-12 12:00:00'),
('TXN015', 'U10', 'M04', 5200.00, 'INR', 'UPI',        'FAILED',   '2024-01-12 15:45:00', NULL),
('TXN016', 'U05', 'M02', 1100.00, 'INR', 'CARD',       'SUCCESS',  '2024-01-13 09:00:00', '2024-01-14 09:00:00'),
('TXN017', 'U06', 'M05', 990.00,  'INR', 'UPI',        'SUCCESS',  '2024-01-13 11:30:00', '2024-01-14 11:30:00'),
('TXN018', 'U07', 'M03', 3300.00, 'INR', 'NETBANKING', 'SUCCESS',  '2024-01-14 14:00:00', '2024-01-15 14:00:00'),
('TXN019', 'U08', 'M01', 720.00,  'INR', 'WALLET',     'REFUNDED', '2024-01-14 16:20:00', NULL),
('TXN020', 'U02', 'M04', 4100.00, 'INR', 'CARD',       'SUCCESS',  '2024-01-15 10:00:00', '2024-01-16 10:00:00');

-- Sample Data — Users
INSERT INTO users VALUES
('U01', 'Ravi Kumar',    'Mumbai',    '2023-03-10'),
('U02', 'Priya Sharma',  'Delhi',     '2023-05-22'),
('U03', 'Arjun Nair',    'Bangalore', '2023-06-15'),
('U04', 'Sneha Patel',   'Ahmedabad', '2023-07-01'),
('U05', 'Karan Mehta',   'Pune',      '2023-08-19'),
('U06', 'Divya Rao',     'Hyderabad', '2023-09-05'),
('U07', 'Amit Singh',    'Chennai',   '2023-10-12'),
('U08', 'Neha Gupta',    'Kolkata',   '2023-11-03'),
('U09', 'Rohit Verma',   'Mumbai',    '2023-12-20'),
('U10', 'Anjali Mishra', 'Delhi',     '2024-01-02');

-- Sample Data — Merchants
INSERT INTO merchants VALUES
('M01', 'Zomato',        'Food',    'Mumbai'),
('M02', 'MakeMyTrip',    'Travel',  'Delhi'),
('M03', 'Amazon India',  'Retail',  'Bangalore'),
('M04', 'Dream11',       'Gaming',  'Mumbai'),
('M05', 'BookMyShow',    'Events',  'Mumbai');


-- ============================================================
-- SECTION 2 : BASIC ANALYSIS
-- ============================================================

-- Q1. Total transaction volume and count by status
SELECT
    status,
    COUNT(*)                    AS total_transactions,
    SUM(amount)                 AS total_volume,
    ROUND(AVG(amount), 2)       AS avg_transaction_value
FROM transactions
GROUP BY status
ORDER BY total_volume DESC;

-- Q2. Payment method breakdown — which method is most used?
SELECT
    payment_method,
    COUNT(*)                                            AS total_txns,
    SUM(amount)                                         AS total_volume,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2)  AS usage_pct
FROM transactions
GROUP BY payment_method
ORDER BY total_txns DESC;

-- Q3. Daily transaction trend
SELECT
    DATE(created_at)        AS txn_date,
    COUNT(*)                AS total_txns,
    SUM(amount)             AS daily_volume,
    SUM(CASE WHEN status = 'SUCCESS'  THEN 1 ELSE 0 END) AS success_count,
    SUM(CASE WHEN status = 'FAILED'   THEN 1 ELSE 0 END) AS failed_count
FROM transactions
GROUP BY DATE(created_at)
ORDER BY txn_date;


-- ============================================================
-- SECTION 3 : INTERMEDIATE ANALYSIS
-- ============================================================

-- Q4. Failure rate by payment method (fraud/ops signal)
SELECT
    payment_method,
    COUNT(*)                                                        AS total,
    SUM(CASE WHEN status = 'FAILED' THEN 1 ELSE 0 END)             AS failed,
    ROUND(SUM(CASE WHEN status = 'FAILED' THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 2)                                    AS failure_rate_pct
FROM transactions
GROUP BY payment_method
ORDER BY failure_rate_pct DESC;

-- Q5. Top 5 merchants by successful transaction volume
SELECT
    m.merchant_name,
    m.category,
    COUNT(t.transaction_id)     AS successful_txns,
    SUM(t.amount)               AS total_volume
FROM transactions t
JOIN merchants m ON t.merchant_id = m.merchant_id
WHERE t.status = 'SUCCESS'
GROUP BY m.merchant_name, m.category
ORDER BY total_volume DESC
LIMIT 5;

-- Q6. Users with highest spend (top 5 by successful payments)
SELECT
    u.name,
    u.city,
    COUNT(t.transaction_id)     AS txn_count,
    SUM(t.amount)               AS total_spent
FROM transactions t
JOIN users u ON t.user_id = u.user_id
WHERE t.status = 'SUCCESS'
GROUP BY u.name, u.city
ORDER BY total_spent DESC
LIMIT 5;

-- Q7. Average settlement time (hours) per payment method
SELECT
    payment_method,
    ROUND(AVG(TIMESTAMPDIFF(HOUR, created_at, settled_at)), 2) AS avg_settlement_hours
FROM transactions
WHERE status = 'SUCCESS'
  AND settled_at IS NOT NULL
GROUP BY payment_method
ORDER BY avg_settlement_hours;


-- ============================================================
-- SECTION 4 : ADVANCED ANALYSIS (Window Functions)
-- ============================================================

-- Q8. Running total of transaction volume per day
SELECT
    DATE(created_at)                    AS txn_date,
    SUM(amount)                         AS daily_volume,
    SUM(SUM(amount)) OVER (
        ORDER BY DATE(created_at)
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    )                                   AS running_total
FROM transactions
WHERE status = 'SUCCESS'
GROUP BY DATE(created_at)
ORDER BY txn_date;

-- Q9. Rank users by total spend using RANK()
SELECT
    u.name,
    u.city,
    SUM(t.amount)                           AS total_spent,
    RANK() OVER (ORDER BY SUM(t.amount) DESC) AS spend_rank
FROM transactions t
JOIN users u ON t.user_id = u.user_id
WHERE t.status = 'SUCCESS'
GROUP BY u.name, u.city;

-- Q10. Month-over-month transaction volume growth
SELECT
    DATE_FORMAT(created_at, '%Y-%m')    AS month,
    SUM(amount)                         AS monthly_volume,
    LAG(SUM(amount)) OVER (
        ORDER BY DATE_FORMAT(created_at, '%Y-%m')
    )                                   AS prev_month_volume,
    ROUND(
        (SUM(amount) - LAG(SUM(amount)) OVER (ORDER BY DATE_FORMAT(created_at, '%Y-%m')))
        * 100.0 /
        NULLIF(LAG(SUM(amount)) OVER (ORDER BY DATE_FORMAT(created_at, '%Y-%m')), 0),
    2)                                  AS mom_growth_pct
FROM transactions
WHERE status = 'SUCCESS'
GROUP BY DATE_FORMAT(created_at, '%Y-%m')
ORDER BY month;

-- Q11. Detect potential fraud — users with 3+ failed transactions
SELECT
    u.name,
    u.city,
    COUNT(t.transaction_id)     AS failed_txns,
    SUM(t.amount)               AS failed_volume
FROM transactions t
JOIN users u ON t.user_id = u.user_id
WHERE t.status = 'FAILED'
GROUP BY u.name, u.city
HAVING COUNT(t.transaction_id) >= 2
ORDER BY failed_txns DESC;

-- Q12. Payment method performance scorecard
SELECT
    payment_method,
    COUNT(*)                                                            AS total_txns,
    SUM(CASE WHEN status = 'SUCCESS'  THEN amount ELSE 0 END)          AS success_volume,
    SUM(CASE WHEN status = 'FAILED'   THEN 1 ELSE 0 END)               AS failed_count,
    SUM(CASE WHEN status = 'REFUNDED' THEN amount ELSE 0 END)          AS refund_volume,
    ROUND(SUM(CASE WHEN status = 'SUCCESS' THEN 1 ELSE 0 END)
          * 100.0 / COUNT(*), 2)                                        AS success_rate_pct
FROM transactions
GROUP BY payment_method
ORDER BY success_rate_pct DESC;
