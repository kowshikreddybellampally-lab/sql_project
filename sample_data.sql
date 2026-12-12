USE retail_store;

INSERT INTO suppliers (supplier_name, contact_email, phone, city) VALUES
('Bright Tech Supplies', 'sales@brighttech.example', '9000000001', 'Hyderabad'),
('Daily Home Traders', 'hello@dailyhome.example', '9000000002', 'Warangal'),
('Urban Stationery Co', 'orders@urbanstationery.example', '9000000003', 'Vijayawada');

INSERT INTO products
(product_name, category, supplier_id, unit_price, stock_quantity, reorder_level) VALUES
('Wireless Mouse', 'Electronics', 1, 650.00, 35, 10),
('Keyboard', 'Electronics', 1, 950.00, 18, 8),
('USB-C Cable', 'Electronics', 1, 250.00, 7, 10),
('Water Bottle', 'Home', 2, 300.00, 42, 12),
('Desk Lamp', 'Home', 2, 850.00, 9, 10),
('Notebook Pack', 'Stationery', 3, 180.00, 60, 15),
('Pen Set', 'Stationery', 3, 120.00, 5, 10),
('Office Organizer', 'Stationery', 3, 420.00, 14, 6);

INSERT INTO customers (customer_name, email, phone, city, registered_on) VALUES
('Ananya Rao', 'ananya.rao@example.com', '9111110001', 'Hyderabad', '2025-01-10'),
('Kiran Kumar', 'kiran.kumar@example.com', '9111110002', 'Warangal', '2025-02-14'),
('Sneha Reddy', 'sneha.reddy@example.com', '9111110003', 'Karimnagar', '2025-03-02'),
('Arjun Patel', 'arjun.patel@example.com', '9111110004', 'Hyderabad', '2025-03-18'),
('Megha Das', 'megha.das@example.com', '9111110005', 'Warangal', '2025-04-05');

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2025-05-01', 'Delivered'),
(2, '2025-05-03', 'Delivered'),
(1, '2025-05-12', 'Shipped'),
(3, '2025-06-02', 'Delivered'),
(4, '2025-06-10', 'Pending'),
(5, '2025-06-15', 'Cancelled');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 2, 650.00),
(1, 3, 1, 250.00),
(2, 4, 2, 300.00),
(2, 6, 3, 180.00),
(3, 2, 1, 950.00),
(3, 8, 1, 420.00),
(4, 5, 1, 850.00),
(4, 7, 2, 120.00),
(5, 1, 1, 650.00),
(5, 6, 2, 180.00),
(6, 4, 1, 300.00);

INSERT INTO stock_movements
(product_id, movement_type, quantity, movement_date, notes) VALUES
(1, 'IN', 20, '2025-04-20', 'New stock received'),
(2, 'IN', 10, '2025-04-21', 'Supplier delivery'),
(3, 'OUT', 3, '2025-05-01', 'Sample sales movement'),
(5, 'IN', 5, '2025-05-15', 'Restocked desk lamps'),
(7, 'OUT', 2, '2025-06-02', 'Damaged stock adjustment');
