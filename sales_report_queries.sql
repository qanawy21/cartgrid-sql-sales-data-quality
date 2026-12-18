-- ==============================================================================
-- Setup & Baseline Confirmation:
-- Setup complete. Executed 'cartgrid_setup.sql' in PostgreSQL (pgAdmin 4) to
-- create the customers, products, and orders tables with SERIAL primary keys,
-- populated all seeded sample data, and verified baseline CRUD operations across
-- all three tables.
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- Query 1: Executive Sales Report (High-Value Completed Tech Purchases)
-- Consolidates customers (C), orders (O), and products (P) using INNER JOINs,
-- filters for completed orders in 'Tech%' categories, and aggregates total
-- sales per customer over $50.
-- ------------------------------------------------------------------------------
SELECT 
    C.first_name, 
    C.last_name, 
    SUM(P.price) AS total_sales
FROM customers C
INNER JOIN orders O 
    ON C.id = O.customer_id
INNER JOIN products P 
    ON O.product_id = P.id
WHERE O.status = 'Completed'
  AND P.category LIKE 'Tech%'
GROUP BY 
    C.first_name, 
    C.last_name
HAVING SUM(P.price) > 50
ORDER BY total_sales DESC;

-- ------------------------------------------------------------------------------
-- Query 2: Data Quality Check (Orphan Order Records)
-- Identifies orders linked to non-existent customer IDs using a LEFT JOIN from
-- orders (O) to customers (C) and filtering where C.id IS NULL.
-- ------------------------------------------------------------------------------
SELECT 
    O.id AS order_id, 
    O.order_date, 
    O.customer_id
FROM orders O
LEFT JOIN customers C 
    ON O.customer_id = C.id
WHERE C.id IS NULL;
