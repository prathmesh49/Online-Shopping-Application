INSERT INTO category (cat_id, cat_name) VALUES
(1, 'GROCERY'),
(2, 'ELECTRONICS'),
(3, 'CLOTH'),
(4, 'FOOTWEAR'),
(5, 'STATIONARY');

INSERT INTO product (product_id, product_name, image, price, description, manufacturer, quantity, cat_id) VALUES
(1, 'Basmati Rice 5kg', 'rice.jpg', 299.00, 'Premium long-grain basmati rice', 'India Gate', 100, 1),
(2, 'Samsung Galaxy S23', 'galaxy_s23.jpg', 74999.00, 'Latest Samsung flagship smartphone', 'Samsung', 50, 2),
(3, 'Men Slim Fit Shirt', 'shirt.jpg', 799.00, 'Cotton slim fit formal shirt', 'Arrow', 200, 3),
(4, 'Nike Air Max 270', 'airmax.jpg', 8999.00, 'Lightweight running shoes', 'Nike', 80, 4),
(5, 'Classmate Notebook', 'notebook.jpg', 60.00, '200-page ruled notebook', 'Classmate', 500, 5),
(6, 'Wooden Study Table', 'table.jpg', 4999.00, 'Solid wood study table with drawer', 'Durian', 30, 1),
(7, 'LEGO Classic Set', 'lego.jpg', 1499.00, '500-piece classic LEGO set', 'LEGO', 75, 2),
(8, 'Cricket Bat', 'bat.jpg', 1299.00, 'English willow cricket bat', 'SS Ton', 60, 4),
(9, 'Face Moisturiser SPF30', 'moisturiser.jpg', 499.00, 'Daily SPF 30 moisturiser for all skin', 'Neutrogena', 150, 5),
(10, 'Atomic Habits', 'atomic.jpg', 399.00, 'Bestselling self-improvement book', 'Penguin', 120, 5);

INSERT INTO address (address_id, street_name, building_name, city, state, country, pincode) VALUES
(1, 'MG Road', 'Sunrise Apts', 'Bengaluru', 'Karnataka', 'India', '560001'),
(2, 'Linking Road', 'Sea View Tower', 'Mumbai', 'Maharashtra', 'India', '400050'),
(3, 'Park Street', 'Elgin Residency', 'Kolkata', 'West Bengal', 'India', '700016'),
(4, 'Anna Salai', 'Kamaraj Towers', 'Chennai', 'Tamil Nadu', 'India', '600002'),
(5, 'Connaught Place', 'Plaza Chambers', 'New Delhi', 'Delhi', 'India', '110001'),
(6, 'FC Road', 'Deccan Heights', 'Pune', 'Maharashtra', 'India', '411004'),
(7, 'Banjara Hills Rd', 'Cyber Heights', 'Hyderabad', 'Telangana', 'India', '500034'),
(8, 'CG Road', 'Navrangpura Apts', 'Ahmedabad', 'Gujarat', 'India', '380009'),
(9, 'Hazratganj', 'Lucknow Tower', 'Lucknow', 'Uttar Pradesh', 'India', '226001'),
(10, 'Camac Street', 'Emerald House', 'Kolkata', 'West Bengal', 'India', '700017');

INSERT INTO customer (customer_id, first_name, last_name, image, mobile_number, email, password, is_active, caid) VALUES
(1, 'Aarav', 'Sharma', 'aarav.jpg', '9876543210', 'aarav.sharma@example.com', 'hashed_pw_1', TRUE, NULL),
(2, 'Priya', 'Mehta', 'priya.jpg', '9876543211', 'priya.mehta@example.com', 'hashed_pw_2', TRUE, NULL),
(3, 'Rohan', 'Gupta', 'rohan.jpg', '9876543212', 'rohan.gupta@example.com', 'hashed_pw_3', TRUE, NULL),
(4, 'Sneha', 'Patel', 'sneha.jpg', '9876543213', 'sneha.patel@example.com', 'hashed_pw_4', TRUE, NULL),
(5, 'Kiran', 'Reddy', 'kiran.jpg', '9876543214', 'kiran.reddy@example.com', 'hashed_pw_5', TRUE, NULL),
(6, 'Amit', 'Joshi', 'amit.jpg', '9876543215', 'amit.joshi@example.com', 'hashed_pw_6', TRUE, NULL),
(7, 'Deepa', 'Nair', 'deepa.jpg', '9876543216', 'deepa.nair@example.com', 'hashed_pw_7', TRUE, NULL),
(8, 'Vikram', 'Singh', 'vikram.jpg', '9876543217', 'vikram.singh@example.com', 'hashed_pw_8', FALSE, NULL),
(9, 'Ananya', 'Iyer', 'ananya.jpg', '9876543218', 'ananya.iyer@example.com', 'hashed_pw_9', TRUE, NULL),
(10, 'Ravi', 'Kumar', 'ravi.jpg', '9876543219', 'ravi.kumar@example.com', 'hashed_pw_10', TRUE, NULL);

INSERT INTO cart (cart_id, customer_customer_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10);

UPDATE customer SET caid = 1 WHERE customer_id = 1;
UPDATE customer SET caid = 2 WHERE customer_id = 2;
UPDATE customer SET caid = 3 WHERE customer_id = 3;
UPDATE customer SET caid = 4 WHERE customer_id = 4;
UPDATE customer SET caid = 5 WHERE customer_id = 5;
UPDATE customer SET caid = 6 WHERE customer_id = 6;
UPDATE customer SET caid = 7 WHERE customer_id = 7;
UPDATE customer SET caid = 8 WHERE customer_id = 8;
UPDATE customer SET caid = 9 WHERE customer_id = 9;
UPDATE customer SET caid = 10 WHERE customer_id = 10;

INSERT INTO users (user_id, password, type, customer_customer_id) VALUES
('1', 'hashed_pw_1', 'CUSTOMER', 1),
('2', 'hashed_pw_2', 'CUSTOMER', 2),
('3', 'hashed_pw_3', 'CUSTOMER', 3),
('4', 'hashed_pw_4', 'CUSTOMER', 4),
('5', 'hashed_pw_5', 'CUSTOMER', 5),
('6', 'hashed_pw_6', 'CUSTOMER', 6),
('7', 'hashed_pw_7', 'CUSTOMER', 7),
('8', 'hashed_pw_8', 'CUSTOMER', 8),
('9', 'hashed_pw_9', 'CUSTOMER', 9),
('10', 'hashed_pw_10', 'CUSTOMER', 10);

INSERT INTO orders (order_id, order_date, order_status, cid, aid) VALUES
(1, '2024-01-05', 'DELIVERED', 1, 1),
(2, '2024-01-12', 'DELIVERED', 2, 2),
(3, '2024-02-03', 'SHIPPED', 3, 3),
(4, '2024-02-14', 'PLACED', 4, 4),
(5, '2024-03-01', 'DELIVERED', 5, 5),
(6, '2024-03-18', 'CANCELLED', 6, 6),
(7, '2024-04-07', 'SHIPPED', 7, 7),
(8, '2024-04-22', 'PLACED', 8, 8),
(9, '2024-05-10', 'DELIVERED', 9, 9),
(10, '2024-05-29', 'PLACED', 10, 10);

INSERT INTO cart_product (cart_cart_id, product_product_id) VALUES
(1, 2),
(1, 5),
(2, 1),
(2, 9),
(3, 4),
(4, 3),
(4, 7),
(5, 10),
(6, 6),
(7, 8);

INSERT INTO orders_product_list (orders_order_id, product_id, product_name, description, manufacturer, quantity, price) VALUES
(1, 2, 'Samsung Galaxy S23', 'Latest Samsung flagship smartphone', 'Samsung', 1, 74999.00),
(2, 1, 'Basmati Rice 5kg', 'Premium long-grain basmati rice', 'India Gate', 2, 299.00),
(3, 4, 'Nike Air Max 270', 'Lightweight running shoes', 'Nike', 1, 8999.00),
(4, 3, 'Men Slim Fit Shirt', 'Cotton slim fit formal shirt', 'Arrow', 2, 799.00),
(5, 10, 'Atomic Habits', 'Bestselling self-improvement book', 'Penguin', 1, 399.00),
(6, 6, 'Wooden Study Table', 'Solid wood study table with drawer', 'Durian', 1, 4999.00),
(7, 8, 'Cricket Bat', 'English willow cricket bat', 'SS Ton', 1, 1299.00),
(8, 5, 'Classmate Notebook', '200-page ruled notebook', 'Classmate', 5, 60.00),
(9, 9, 'Face Moisturiser SPF30', 'Daily SPF 30 moisturiser for all skin', 'Neutrogena', 2, 499.00),
(10, 7, 'LEGO Classic Set', '500-piece classic LEGO set', 'LEGO', 1, 1499.00);

INSERT INTO admin (id, name, email, password) VALUES
(1, 'Super Admin', 'admin@shop.com', 'admin_hashed_1'),
(2, 'Catalog Admin', 'catalog@shop.com', 'admin_hashed_2'),
(3, 'Order Admin', 'orders@shop.com', 'admin_hashed_3'),
(4, 'Support Admin', 'support@shop.com', 'admin_hashed_4'),
(5, 'Finance Admin', 'finance@shop.com', 'admin_hashed_5'),
(6, 'Logistics Head', 'logistics@shop.com', 'admin_hashed_6'),
(7, 'Marketing Lead', 'marketing@shop.com', 'admin_hashed_7'),
(8, 'IT Admin', 'it@shop.com', 'admin_hashed_8'),
(9, 'HR Admin', 'hr@shop.com', 'admin_hashed_9'),
(10, 'Content Admin', 'content@shop.com', 'admin_hashed_10');

INSERT INTO current_user_session (user_id, uuid, local_date_time) VALUES
(1, 'uuid-aaa-0001', TIMESTAMP '2024-06-01 09:00:00'),
(2, 'uuid-bbb-0002', TIMESTAMP '2024-06-01 09:15:00'),
(3, 'uuid-ccc-0003', TIMESTAMP '2024-06-01 09:30:00'),
(4, 'uuid-ddd-0004', TIMESTAMP '2024-06-01 10:00:00'),
(5, 'uuid-eee-0005', TIMESTAMP '2024-06-01 10:20:00'),
(6, 'uuid-fff-0006', TIMESTAMP '2024-06-01 10:45:00'),
(7, 'uuid-ggg-0007', TIMESTAMP '2024-06-01 11:00:00'),
(8, 'uuid-hhh-0008', TIMESTAMP '2024-06-01 11:30:00'),
(9, 'uuid-iii-0009', TIMESTAMP '2024-06-01 12:00:00'),
(10, 'uuid-jjj-0010', TIMESTAMP '2024-06-01 12:30:00');
