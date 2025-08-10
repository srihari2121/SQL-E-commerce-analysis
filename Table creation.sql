CREATE DATABASE ecommerce_db;
USE ecommerce_db;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(20),
    address VARCHAR(200),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    registration_date DATE
);

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100),
    description TEXT
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(150),
    category_id INT,
    price DECIMAL(10,2),
    stock_quantity INT,
    supplier VARCHAR(100),
    created_date DATE,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    status VARCHAR(20),
    shipping_address VARCHAR(200),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE reviews (
    review_id INT PRIMARY KEY,
    product_id INT,
    customer_id INT,
    rating INT CHECK (rating >= 1 AND rating <= 5),
    review_text TEXT,
    review_date DATE,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


INSERT INTO categories VALUES 
(1, 'Electronics', 'Electronic devices and accessories'),
(2, 'Clothing', 'Apparel and fashion items'),
(3, 'Books', 'Books and educational materials'),
(4, 'Home & Garden', 'Home improvement and garden supplies'),
(5, 'Sports', 'Sports equipment and accessories');


INSERT INTO customers VALUES 
(1, 'John', 'Doe', 'john.doe@email.com', '555-0101', '123 Main St', 'New York', 'NY', 'USA', '2023-01-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '555-0102', '456 Oak Ave', 'Los Angeles', 'CA', 'USA', '2023-02-20'),
(3, 'Mike', 'Johnson', 'mike.j@email.com', '555-0103', '789 Pine Rd', 'Chicago', 'IL', 'USA', '2023-03-10'),
(4, 'Sarah', 'Wilson', 'sarah.w@email.com', '555-0104', '321 Elm St', 'Houston', 'TX', 'USA', '2023-01-25'),
(5, 'David', 'Brown', 'david.b@email.com', '555-0105', '654 Maple Dr', 'Phoenix', 'AZ', 'USA', '2023-04-05');


INSERT INTO products VALUES 
(1, 'Smartphone X1', 1, 699.99, 50, 'TechCorp', '2023-01-01'),
(2, 'Laptop Pro 15', 1, 1299.99, 25, 'TechCorp', '2023-01-01'),
(3, 'Wireless Headphones', 1, 199.99, 100, 'AudioTech', '2023-01-15'),
(4, 'Cotton T-Shirt', 2, 29.99, 200, 'FashionCo', '2023-02-01'),
(5, 'Jeans Classic', 2, 79.99, 75, 'FashionCo', '2023-02-01'),
(6, 'Programming Book', 3, 49.99, 30, 'EduBooks', '2023-01-10'),
(7, 'Garden Hose', 4, 39.99, 40, 'GardenPlus', '2023-03-01'),
(8, 'Tennis Racket', 5, 129.99, 20, 'SportsMaster', '2023-02-15');


INSERT INTO orders VALUES 
(1, 1, '2024-01-15', 729.98, 'Completed', '123 Main St, New York, NY'),
(2, 2, '2024-01-20', 1499.98, 'Shipped', '456 Oak Ave, Los Angeles, CA'),
(3, 3, '2024-02-01', 259.97, 'Completed', '789 Pine Rd, Chicago, IL'),
(4, 4, '2024-02-05', 109.98, 'Processing', '321 Elm St, Houston, TX'),
(5, 5, '2024-02-10', 169.98, 'Completed', '654 Maple Dr, Phoenix, AZ');


INSERT INTO order_items VALUES 
(1, 1, 1, 1, 699.99),
(2, 1, 4, 1, 29.99),
(3, 2, 2, 1, 1299.99),
(4, 2, 3, 1, 199.99),
(5, 3, 3, 1, 199.99),
(6, 3, 6, 1, 49.99),
(7, 3, 4, 1, 29.99),
(8, 4, 5, 1, 79.99),
(9, 4, 4, 1, 29.99),
(10, 5, 8, 1, 129.99),
(11, 5, 7, 1, 39.99);


INSERT INTO reviews VALUES 
(1, 1, 1, 5, 'Excellent smartphone, great camera!', '2024-01-20'),
(2, 2, 2, 4, 'Good laptop, fast performance', '2024-01-25'),
(3, 3, 3, 5, 'Amazing sound quality', '2024-02-05'),
(4, 4, 1, 4, 'Comfortable and good quality', '2024-01-22'),
(5, 6, 3, 5, 'Very informative book', '2024-02-08');
