
SELECT customer_id, first_name, last_name, email, city 
FROM customers 
WHERE state = 'CA';


SELECT product_name, price, category_id 
FROM products 
WHERE price BETWEEN 50 AND 200;


SELECT order_id, customer_id, order_date, total_amount 
FROM orders 
WHERE status = 'Completed';