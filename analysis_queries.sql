USE retail_sales_analysis;

-- 1. Total revenue and profit
SELECT
    ROUND(SUM(oi.quantity * p.unit_price), 2) AS total_revenue,
    ROUND(SUM(oi.quantity * (p.unit_price - p.unit_cost)), 2) AS total_profit
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id;

-- 2. Revenue by store
SELECT
    s.store_name,
    s.city,
    ROUND(SUM(oi.quantity * p.unit_price), 2) AS revenue
FROM orders o
JOIN stores s ON o.store_id = s.store_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY s.store_id, s.store_name, s.city
ORDER BY revenue DESC;

-- 3. Sales by product category
SELECT
    p.category,
    ROUND(SUM(oi.quantity * p.unit_price), 2) AS category_revenue,
    SUM(oi.quantity) AS units_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;

-- 4. Monthly sales trend
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    ROUND(SUM(oi.quantity * p.unit_price), 2) AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;

-- 5. Top 5 customers by revenue
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    ROUND(SUM(oi.quantity * p.unit_price), 2) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_id, customer_name
ORDER BY total_spent DESC
LIMIT 5;

-- 6. Top 5 products by revenue
SELECT
    p.product_name,
    p.category,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * p.unit_price), 2) AS product_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY product_revenue DESC
LIMIT 5;

-- 7. Average order value
SELECT
    ROUND(AVG(order_total), 2) AS average_order_value
FROM (
    SELECT
        o.order_id,
        SUM(oi.quantity * p.unit_price) AS order_total
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY o.order_id
) AS order_summary;

-- 8. Most used payment methods
SELECT
    payment_method,
    COUNT(*) AS total_orders
FROM orders
GROUP BY payment_method
ORDER BY total_orders DESC;

-- 9. Customer repeat purchase behavior
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, customer_name
HAVING COUNT(DISTINCT o.order_id) > 1
ORDER BY total_orders DESC, customer_name;

-- 10. Most profitable products
SELECT
    p.product_name,
    ROUND(SUM(oi.quantity * (p.unit_price - p.unit_cost)), 2) AS total_profit
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_profit DESC
LIMIT 5;

-- 11. Revenue by state
SELECT
    s.state,
    ROUND(SUM(oi.quantity * p.unit_price), 2) AS revenue
FROM orders o
JOIN stores s ON o.store_id = s.store_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY s.state
ORDER BY revenue DESC;

-- 12. Detailed order-level sales view
SELECT
    o.order_id,
    o.order_date,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    s.store_name,
    p.product_name,
    oi.quantity,
    p.unit_price,
    ROUND(oi.quantity * p.unit_price, 2) AS line_revenue,
    ROUND(oi.quantity * (p.unit_price - p.unit_cost), 2) AS line_profit
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN stores s ON o.store_id = s.store_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
ORDER BY o.order_date, o.order_id;
