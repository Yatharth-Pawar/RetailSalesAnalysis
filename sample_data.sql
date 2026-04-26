USE retail_sales_analysis;

INSERT INTO stores (store_name, city, state, opened_date) VALUES
('Central Mart', 'New York', 'New York', '2021-01-15'),
('Lakeview Retail', 'Chicago', 'Illinois', '2021-06-10'),
('Sunrise Store', 'Los Angeles', 'California', '2022-03-20');

INSERT INTO customers (first_name, last_name, gender, city, state, join_date) VALUES
('John', 'Carter', 'Male', 'New York', 'New York', '2023-01-10'),
('Emily', 'Stone', 'Female', 'Chicago', 'Illinois', '2023-02-14'),
('Michael', 'Reed', 'Male', 'Los Angeles', 'California', '2023-03-01'),
('Sophia', 'Turner', 'Female', 'Houston', 'Texas', '2023-04-11'),
('Daniel', 'Brooks', 'Male', 'Phoenix', 'Arizona', '2023-05-05'),
('Olivia', 'Ward', 'Female', 'San Diego', 'California', '2023-06-21'),
('James', 'Price', 'Male', 'Dallas', 'Texas', '2023-07-08'),
('Ava', 'Kelly', 'Female', 'Seattle', 'Washington', '2023-08-17');

INSERT INTO products (product_name, category, brand, unit_price, unit_cost) VALUES
('Laptop Pro 15', 'Electronics', 'TechZone', 1200.00, 900.00),
('Wireless Mouse', 'Electronics', 'ClickMax', 25.00, 10.00),
('Office Chair', 'Furniture', 'ComfortSeat', 180.00, 110.00),
('Standing Desk', 'Furniture', 'WorkFit', 350.00, 240.00),
('Water Bottle', 'Accessories', 'PureSip', 18.00, 6.00),
('Running Shoes', 'Footwear', 'FastTrack', 95.00, 55.00),
('Backpack', 'Accessories', 'UrbanCarry', 60.00, 30.00),
('Smartphone X', 'Electronics', 'MobileCore', 850.00, 640.00),
('Notebook Pack', 'Stationery', 'WriteWell', 12.00, 4.00),
('Desk Lamp', 'Home Decor', 'BrightNest', 40.00, 18.00);

INSERT INTO orders (customer_id, store_id, order_date, payment_method) VALUES
(1, 1, '2024-01-05', 'Credit Card'),
(2, 2, '2024-01-09', 'Cash'),
(3, 3, '2024-01-12', 'UPI'),
(4, 1, '2024-02-02', 'Debit Card'),
(5, 2, '2024-02-10', 'Credit Card'),
(6, 3, '2024-02-15', 'UPI'),
(7, 1, '2024-03-03', 'Cash'),
(8, 2, '2024-03-08', 'Credit Card'),
(1, 3, '2024-03-15', 'UPI'),
(3, 1, '2024-04-01', 'Debit Card'),
(4, 2, '2024-04-06', 'Credit Card'),
(6, 3, '2024-04-18', 'Cash');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(2, 9, 3),
(3, 8, 1),
(3, 5, 2),
(4, 4, 1),
(4, 10, 2),
(5, 6, 2),
(5, 7, 1),
(6, 2, 1),
(6, 5, 4),
(7, 3, 1),
(7, 10, 1),
(8, 1, 1),
(8, 7, 2),
(9, 8, 1),
(9, 2, 1),
(10, 4, 1),
(10, 6, 1),
(11, 5, 3),
(11, 9, 5),
(12, 3, 2),
(12, 10, 1);

