-- =============================================
-- E-COMMERCE BUSINESS ANALYTICS QUERIES
-- Advanced Analytics & Bonus Queries
-- =============================================

USE ecommerce_analytics;

-- =============================================
-- 1. BASKET ANALYSIS - Frequently Bought Together
-- Which products are commonly purchased together?
-- =============================================
SELECT 
    p1.product_name AS product_1,
    p2.product_name AS product_2,
    COUNT(*) AS times_bought_together
FROM order_items oi1
JOIN order_items oi2 ON oi1.order_id = oi2.order_id 
    AND oi1.product_id < oi2.product_id
JOIN products p1 ON oi1.product_id = p1.product_id
JOIN products p2 ON oi2.product_id = p2.product_id
GROUP BY p1.product_name, p2.product_name
HAVING COUNT(*) >= 2
ORDER BY times_bought_together DESC
LIMIT 10;


-- =============================================
-- 2. CUSTOMER PURCHASE FREQUENCY
-- Average days between orders for repeat customers
-- =============================================
WITH customer_orders AS (
    SELECT 
        customer_id,
        order_date,
        LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date) AS prev_order_date
    FROM orders
    WHERE order_status = 'delivered'
)
SELECT 
    customer_id,
    ROUND(AVG(DATEDIFF(order_date, prev_order_date)), 0) AS avg_days_between_orders,
    COUNT(*) AS total_repeat_purchases
FROM customer_orders
WHERE prev_order_date IS NOT NULL
GROUP BY customer_id
HAVING COUNT(*) >= 2
ORDER BY avg_days_between_orders;


-- =============================================
-- 3. REVENUE CONCENTRATION (PARETO ANALYSIS)
-- What % of customers generate 80% of revenue?
-- =============================================
WITH customer_revenue AS (
    SELECT 
        c.customer_id,
        c.name,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.name
),
ranked AS (
    SELECT 
        customer_id,
        name,
        revenue,
        SUM(revenue) OVER (ORDER BY revenue DESC) AS running_total,
        SUM(revenue) OVER () AS total_revenue,
        ROW_NUMBER() OVER (ORDER BY revenue DESC) AS rank_num
    FROM customer_revenue
)
SELECT 
    customer_id,
    name,
    revenue,
    ROUND(running_total * 100.0 / total_revenue, 2) AS cumulative_pct,
    rank_num
FROM ranked
WHERE running_total <= total_revenue * 0.8  -- Customers contributing to 80% revenue
ORDER BY rank_num;


-- =============================================
-- 4. MOVING AVERAGE REVENUE (7-Day)
-- Smoothed revenue trend
-- =============================================
WITH daily_revenue AS (
    SELECT 
        DATE(o.order_date) AS day,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY DATE(o.order_date)
)
SELECT 
    day,
    revenue,
    ROUND(AVG(revenue) OVER (
        ORDER BY day 
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ), 2) AS moving_avg_7day
FROM daily_revenue
ORDER BY day;


-- =============================================
-- 5. FIRST PURCHASE ANALYSIS
-- What do new customers buy first?
-- =============================================
WITH first_orders AS (
    SELECT 
        o.customer_id,
        o.order_id,
        o.order_date,
        ROW_NUMBER() OVER (PARTITION BY o.customer_id ORDER BY o.order_date) AS order_rank
    FROM orders o
)
SELECT 
    p.category,
    p.product_name,
    COUNT(*) AS first_purchase_count
FROM first_orders fo
JOIN order_items oi ON fo.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE fo.order_rank = 1
GROUP BY p.category, p.product_name
ORDER BY first_purchase_count DESC
LIMIT 10;


-- =============================================
-- 6. WEEKDAY vs WEEKEND ANALYSIS
-- When do customers shop more?
-- =============================================
SELECT 
    CASE 
        WHEN DAYOFWEEK(order_date) IN (1, 7) THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,
    DAYNAME(order_date) AS day_name,
    COUNT(DISTINCT order_id) AS orders,
    SUM(total_amount) AS revenue,
    ROUND(AVG(total_amount), 2) AS avg_order_value
FROM orders
WHERE order_status = 'delivered'
GROUP BY 
    CASE WHEN DAYOFWEEK(order_date) IN (1, 7) THEN 'Weekend' ELSE 'Weekday' END,
    DAYNAME(order_date)
ORDER BY FIELD(day_name, 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday');


-- =============================================
-- 7. CUSTOMER RECENCY-FREQUENCY-MONETARY (RFM)
-- Classic customer segmentation model
-- =============================================
WITH rfm_calc AS (
    SELECT 
        c.customer_id,
        c.name,
        DATEDIFF('2023-12-31', MAX(o.order_date)) AS recency_days,
        COUNT(DISTINCT o.order_id) AS frequency,
        SUM(oi.quantity * oi.unit_price) AS monetary
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.name
),
rfm_scores AS (
    SELECT 
        customer_id,
        name,
        recency_days,
        frequency,
        monetary,
        NTILE(5) OVER (ORDER BY recency_days DESC) AS r_score,  -- Lower recency = better
        NTILE(5) OVER (ORDER BY frequency) AS f_score,
        NTILE(5) OVER (ORDER BY monetary) AS m_score
    FROM rfm_calc
)
SELECT 
    customer_id,
    name,
    recency_days,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    CONCAT(r_score, f_score, m_score) AS rfm_segment,
    CASE 
        WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4 THEN 'Champions'
        WHEN r_score >= 3 AND f_score >= 3 THEN 'Loyal Customers'
        WHEN r_score >= 4 AND f_score <= 2 THEN 'New Customers'
        WHEN r_score <= 2 AND f_score >= 3 THEN 'At Risk'
        WHEN r_score <= 2 AND f_score <= 2 THEN 'Lost'
        ELSE 'Others'
    END AS customer_segment
FROM rfm_scores
ORDER BY monetary DESC;


-- =============================================
-- 8. YEAR-OVER-YEAR COMPARISON (Simulated)
-- If you had multi-year data
-- =============================================
SELECT 
    MONTH(order_date) AS month,
    SUM(CASE WHEN YEAR(order_date) = 2023 THEN total_amount ELSE 0 END) AS revenue_2023,
    -- If you add 2024 data later:
    -- SUM(CASE WHEN YEAR(order_date) = 2024 THEN total_amount ELSE 0 END) AS revenue_2024,
    COUNT(DISTINCT CASE WHEN YEAR(order_date) = 2023 THEN order_id END) AS orders_2023
FROM orders
GROUP BY MONTH(order_date)
ORDER BY month;


-- =============================================
-- 9. ORDER VALUE DISTRIBUTION
-- Understanding order patterns
-- =============================================
SELECT 
    CASE 
        WHEN total_amount < 10000 THEN '< ₹10K'
        WHEN total_amount BETWEEN 10000 AND 50000 THEN '₹10K - ₹50K'
        WHEN total_amount BETWEEN 50001 AND 100000 THEN '₹50K - ₹1L'
        WHEN total_amount BETWEEN 100001 AND 200000 THEN '₹1L - ₹2L'
        ELSE '> ₹2L'
    END AS order_bucket,
    COUNT(*) AS order_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders), 2) AS percentage
FROM orders
GROUP BY 
    CASE 
        WHEN total_amount < 10000 THEN '< ₹10K'
        WHEN total_amount BETWEEN 10000 AND 50000 THEN '₹10K - ₹50K'
        WHEN total_amount BETWEEN 50001 AND 100000 THEN '₹50K - ₹1L'
        WHEN total_amount BETWEEN 100001 AND 200000 THEN '₹1L - ₹2L'
        ELSE '> ₹2L'
    END
ORDER BY MIN(total_amount);


-- =============================================
-- 10. NEW vs RETURNING CUSTOMER REVENUE
-- Acquisition vs retention value
-- =============================================
WITH customer_first_order AS (
    SELECT 
        customer_id,
        MIN(order_date) AS first_order_date
    FROM orders
    GROUP BY customer_id
),
order_type AS (
    SELECT 
        o.order_id,
        o.customer_id,
        o.order_date,
        o.total_amount,
        CASE 
            WHEN o.order_date = cfo.first_order_date THEN 'New Customer'
            ELSE 'Returning Customer'
        END AS customer_type
    FROM orders o
    JOIN customer_first_order cfo ON o.customer_id = cfo.customer_id
)
SELECT 
    customer_type,
    COUNT(DISTINCT order_id) AS orders,
    COUNT(DISTINCT customer_id) AS customers,
    SUM(total_amount) AS revenue,
    ROUND(AVG(total_amount), 2) AS avg_order_value
FROM order_type
GROUP BY customer_type;
