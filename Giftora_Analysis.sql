/* ============================================================================
   PROJECT: Giftora — E-Commerce Customer Behaviour & Purchase Journey Analysis
   DATABASE: MySQL (9 Relational Tables)
   AUTHOR: [Your Name]
   DESCRIPTION: End-to-end SQL queries answering 8 core product & business 
                questions covering conversion funnels, traffic acquisition, 
                product revenue, cohort retention, payment failures, and refunds.
   ============================================================================ */


USE giftora;

-- 0. Schema & Row Count Verification
SELECT 
    TABLE_NAME, 
    GROUP_CONCAT(COLUMN_NAME ORDER BY ORDINAL_POSITION SEPARATOR ', ') AS columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
GROUP BY TABLE_NAME;

SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'sessions', COUNT(*) FROM sessions
UNION ALL SELECT 'events', COUNT(*) FROM events
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'payment_attempts', COUNT(*) FROM payment_attempts
UNION ALL SELECT 'refunds', COUNT(*) FROM refunds
UNION ALL SELECT 'product_reviews', COUNT(*) FROM product_reviews;

-- Q1. Overall Visitor-to-Buyer Conversion Rate
SELECT 
    COUNT(DISTINCT s.session_id) AS total_sessions,
    COUNT(DISTINCT s.customer_id) AS total_visitors,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT o.customer_id) AS purchasing_customers,
    ROUND(COUNT(DISTINCT o.session_id) * 100.0 / COUNT(DISTINCT s.session_id), 2) AS session_conversion_rate_pct
FROM sessions s
LEFT JOIN orders o ON s.session_id = o.session_id;

-- Q2. Purchase Journey Funnel Drop-off Analysis
SELECT 
    event_name,
    COUNT(DISTINCT session_id) AS unique_sessions,
    COUNT(*) AS total_events
FROM events
GROUP BY event_name
ORDER BY unique_sessions DESC;

-- Q3. Acquisition Channel & Traffic Source Performance
SELECT 
    s.traffic_source,
    COUNT(DISTINCT s.session_id) AS total_sessions,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(COUNT(DISTINCT o.order_id) * 100.0 / COUNT(DISTINCT s.session_id), 2) AS conversion_rate_pct
FROM sessions s
LEFT JOIN orders o ON s.session_id = o.session_id
GROUP BY s.traffic_source
ORDER BY total_orders DESC;

-- Q4a. Top 10 Best-Performing Products by Gross Revenue
SELECT 
    p.category,
    p.product_name,
    SUM(oi.quantity) AS total_units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS gross_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category, p.product_name
ORDER BY gross_revenue DESC
LIMIT 10;

-- Q4b. Category-Level Revenue & Volume Summary
SELECT 
    p.category,
    COUNT(DISTINCT p.product_id) AS active_skus,
    SUM(oi.quantity) AS total_units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;

-- Q5. Gross Revenue, Net Revenue, Refunds & AOV
SELECT 
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(o.total_amount), 2) AS gross_revenue,
    ROUND(AVG(o.total_amount), 2) AS avg_order_value,
    ROUND(COALESCE(SUM(r.refund_amount), 0), 2) AS total_refunded,
    ROUND(SUM(o.total_amount) - COALESCE(SUM(r.refund_amount), 0), 2) AS net_revenue
FROM orders o
LEFT JOIN refunds r ON o.order_id = r.order_id;

-- Q6. Customer Retention & Repeat Purchase LTV Multiplier
WITH customer_orders AS (
    SELECT 
        customer_id,
        COUNT(DISTINCT order_id) AS order_count,
        SUM(total_amount) AS customer_ltv
    FROM orders
    GROUP BY customer_id
)
SELECT 
    CASE WHEN order_count = 1 THEN 'One-Time Buyer' ELSE 'Repeat Buyer (2+ Orders)' END AS customer_segment,
    COUNT(customer_id) AS customer_count,
    ROUND(COUNT(customer_id) * 100.0 / SUM(COUNT(customer_id)) OVER(), 2) AS pct_of_buyers,
    ROUND(AVG(customer_ltv), 2) AS avg_ltv
FROM customer_orders
GROUP BY customer_segment;

-- Q7a. Payment Gateway Failure Analysis by Payment Method
SELECT 
    payment_method,
    COUNT(*) AS total_attempts,
    SUM(CASE WHEN payment_status = 'failed' THEN 1 ELSE 0 END) AS failed_attempts,
    ROUND(SUM(CASE WHEN payment_status = 'failed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS failure_rate_pct
FROM payment_attempts
GROUP BY payment_method
ORDER BY total_attempts DESC;

-- Q7b. Refund Leakage & Root Cause Breakdown
SELECT 
    refund_reason,
    COUNT(*) AS refund_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS pct_of_refunds,
    ROUND(SUM(refund_amount), 2) AS total_refunded_inr,
    ROUND(AVG(refund_amount), 2) AS avg_refund_inr
FROM refunds
GROUP BY refund_reason
ORDER BY refund_count DESC;

-- Q7c. Customer Satisfaction & Negative Review Rate by Category
SELECT 
    p.category,
    COUNT(r.review_id) AS total_reviews,
    ROUND(AVG(r.rating), 2) AS avg_rating,
    SUM(CASE WHEN r.rating <= 2 THEN 1 ELSE 0 END) AS negative_reviews_1_2_star,
    ROUND(SUM(CASE WHEN r.rating <= 2 THEN 1 ELSE 0 END) * 100.0 / COUNT(r.review_id), 2) AS negative_review_pct
FROM product_reviews r
JOIN products p ON r.product_id = p.product_id
GROUP BY p.category
ORDER BY avg_rating ASC;

-- Q7d. Impact of Refunds on Customer Ratings
SELECT 
    CASE WHEN rf.refund_id IS NOT NULL THEN 'Refunded Order' ELSE 'Non-Refunded Order' END AS order_type,
    COUNT(rv.review_id) AS review_count,
    ROUND(AVG(rv.rating), 2) AS avg_rating
FROM product_reviews rv
LEFT JOIN refunds rf ON rv.order_id = rf.order_id
GROUP BY order_type;
