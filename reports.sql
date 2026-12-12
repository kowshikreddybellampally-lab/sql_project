USE retail_store;

-- 1. View all products with supplier names.
SELECT
    p.product_id,
    p.product_name,
    p.category,
    s.supplier_name,
    p.unit_price,
    p.stock_quantity
FROM products p
LEFT JOIN suppliers s ON p.supplier_id = s.supplier_id
ORDER BY p.product_name;

-- 2. Calculate total revenue from non-cancelled orders.
SELECT
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status <> 'Cancelled';

-- 3. Display each order with customer name and order value.
SELECT
    ot.order_id,
    c.customer_name,
    ot.order_date,
    ot.status,
    ot.order_total
FROM order_totals ot
JOIN customers c ON ot.customer_id = c.customer_id
ORDER BY ot.order_date;

-- 4. Find the best-selling products by quantity.
SELECT
    p.product_name,
    SUM(oi.quantity) AS units_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status <> 'Cancelled'
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC;

-- 5. Calculate revenue by product category.
SELECT
    p.category,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS category_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.status <> 'Cancelled'
GROUP BY p.category
ORDER BY category_revenue DESC;

-- 6. Find customers and their total spending.
SELECT
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_spent
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id AND o.status <> 'Cancelled'
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;

-- 7. List products that need restocking.
SELECT
    product_name,
    stock_quantity,
    reorder_level
FROM products
WHERE stock_quantity <= reorder_level
ORDER BY stock_quantity;

-- 8. Find products that have never appeared in an order.
SELECT
    p.product_id,
    p.product_name
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;

-- 9. Monthly sales summary (excluding cancelled orders).
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    COUNT(DISTINCT o.order_id) AS number_of_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS monthly_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status <> 'Cancelled'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;

-- 10. Find orders whose value is above the average order value.
SELECT
    order_id,
    order_total
FROM order_totals
WHERE order_total > (SELECT AVG(order_total) FROM order_totals)
ORDER BY order_total DESC;

-- 11. Classify products by stock level using CASE.
SELECT
    product_name,
    stock_quantity,
    CASE
        WHEN stock_quantity = 0 THEN 'Out of stock'
        WHEN stock_quantity <= reorder_level THEN 'Reorder now'
        ELSE 'Stock available'
    END AS stock_status
FROM products
ORDER BY stock_quantity;

-- 12. Average order value for completed sales.
SELECT
    ROUND(AVG(order_total), 2) AS average_order_value
FROM order_totals
WHERE status IN ('Shipped', 'Delivered');
