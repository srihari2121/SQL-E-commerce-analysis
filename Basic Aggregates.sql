
SELECT COUNT(*) as total_customers FROM customers;


SELECT AVG(price) as avg_price FROM products;


SELECT SUM(total_amount) as total_revenue FROM orders;


SELECT 
    MIN(price) as min_price,
    MAX(price) as max_price,
    AVG(price) as avg_price
FROM products;