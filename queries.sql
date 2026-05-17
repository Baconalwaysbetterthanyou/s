-- Activity 03: Advanced Queries Practice

-- ✅ QUERY 1: View All Customers (WORKING)
SELECT * FROM customers ORDER BY last_name, first_name;

-- ✅ QUERY 2: View All Orders (WORKING)
SELECT * FROM orders ORDER BY order_date DESC;

-- ✅ QUERY 3: INNER JOIN Customers + Orders (WORKING)
SELECT
    c.first_name,
    c.last_name,
    c.email,
    o.order_date,
    o.amount,
    o.status
FROM customers c
INNER JOIN orders o ON c.id = o.customer_id
ORDER BY o.order_date DESC;

-- ✅ QUERY 4: JOIN with Filtering (WORKING)
SELECT
    c.first_name || ' ' || c.last_name AS customer_name,
    o.order_date,
    o.amount
FROM customers c
INNER JOIN orders o ON c.id = o.customer_id
WHERE o.status = 'completed'
ORDER BY o.amount DESC;

-- ✅ QUERY 5: Count Orders per Customer (WORKING)
SELECT
    c.first_name || ' ' || c.last_name AS customer_name,
    COUNT(o.id) AS order_count
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
GROUP BY c.id
ORDER BY order_count DESC;

-- ✅ QUERY 6: Total Spending per Customer (WORKING)
SELECT
    c.first_name || ' ' || c.last_name AS customer_name,
    SUM(o.amount) AS total_spent
FROM customers c
INNER JOIN orders o ON c.id = o.customer_id
WHERE o.status = 'completed'
GROUP BY c.id
ORDER BY total_spent DESC;

-- ✅ QUERY 7: Customers in Specific States (WORKING)
SELECT
    first_name,
    last_name,
    city,
    state,
    email
FROM customers
WHERE state IN ('CA', 'TX', 'NY')
ORDER BY state, city;


-- TODO 8: Completed orders over $100, joined to customer
-- Output: customer_name, order_date, amount, status. Order by amount DESC.
-- Verify: every output row has status='completed' AND amount > 100.

SELECT
    c.first_name || ' ' || c.last_name AS customer_name,
    o.order_date,
    o.amount,
    o.status
FROM customers c
INNER JOIN orders o ON c.id = o.customer_id
WHERE o.status = 'completed' AND o.amount > 100
ORDER BY o.amount DESC;


-- TODO 9: Order count per customer (include zero-order customers)
-- Output: customer_name, order_count. Order by order_count DESC.
-- Verify: row count = 20; customers with no orders show 0, not NULL.

SELECT
    c.first_name || ' ' || c.last_name AS customer_name,
    COUNT(o.id) AS order_count
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
GROUP BY c.id
ORDER BY order_count DESC;


-- TODO 10: Top 5 customers by total completed spend
-- Output: customer_name, email, total_spent. Order by total_spent DESC, LIMIT 5.
-- Verify: only 'completed' orders contribute to total_spent.

SELECT
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email,
    SUM(o.amount) AS total_spent
FROM customers c
INNER JOIN orders o ON c.id = o.customer_id
WHERE o.status = 'completed'
GROUP BY c.id
ORDER BY total_spent DESC
LIMIT 5;


-- Stretch (optional, ungraded)
-- - Customers with zero orders.
-- - Average order value per customer.
-- - Revenue grouped by month of order_date.
