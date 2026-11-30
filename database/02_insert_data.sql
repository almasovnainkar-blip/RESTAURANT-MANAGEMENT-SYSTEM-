INSERT INTO branches (name, city, address, opening_time, closing_time) VALUES
('Lumiere Dostyk', 'Almaty', 'Dostyk Ave 120', '09:00', '23:30'),
('Lumiere Esentai', 'Almaty', 'Al-Farabi Ave 77/8', '10:00', '00:00'),
('Lumiere Turan', 'Astana', 'Turan Ave 34', '09:00', '23:00');

INSERT INTO customers (full_name, phone, email, loyalty_points) VALUES
('Aruzhan Serik', '+77011112233', 'aruzhan@example.com', 240),
('Dias Nurpeisov', '+77022223344', 'dias@example.com', 120),
('Madina Kenzhe', '+77053334455', 'madina@example.com', 410),
('Timur Akhmetov', '+77074445566', 'timur@example.com', 50),
('Dana Tolegen', '+77085556677', 'dana@example.com', 310);

INSERT INTO tables (branch_id, table_number, seats, zone, status) VALUES
(1, 'T1', 2, 'Main Hall', 'Occupied'),
(1, 'T2', 4, 'Main Hall', 'Available'),
(1, 'VIP1', 6, 'VIP', 'Reserved'),
(2, 'T1', 4, 'Terrace', 'Occupied'),
(2, 'T2', 2, 'Main Hall', 'Available'),
(3, 'T1', 4, 'Main Hall', 'Available');

INSERT INTO reservations (customer_id, branch_id, table_id, reservation_time, guests_count, status) VALUES
(1, 1, 3, CURRENT_TIMESTAMP + INTERVAL '2 hours', 5, 'Confirmed'),
(2, 1, 2, CURRENT_TIMESTAMP + INTERVAL '4 hours', 3, 'Confirmed'),
(3, 2, 4, CURRENT_TIMESTAMP - INTERVAL '1 hour', 4, 'Seated'),
(4, 3, 6, CURRENT_TIMESTAMP + INTERVAL '1 day', 2, 'Confirmed');

INSERT INTO categories (name, description) VALUES
('Steaks & Grill', 'Prime cuts and charcoal specialties'),
('Pasta & Risotto', 'Handmade pasta and creamy risottos'),
('Desserts', 'Signature pastry selection'),
('Beverages', 'Craft cocktails, mocktails, and coffee');

INSERT INTO menu_items (category_id, name, price, prep_time_minutes, is_available) VALUES
(1, 'Ribeye Steak 300g', 14500.00, 22, TRUE),
(1, 'Herb Grilled Salmon', 9800.00, 16, TRUE),
(2, 'Truffle Tagliatelle', 6900.00, 14, TRUE),
(2, 'Mushroom Risotto', 6200.00, 18, TRUE),
(3, 'Basque Cheesecake', 3600.00, 5, TRUE),
(4, 'Matcha Tonic', 2400.00, 4, TRUE);

INSERT INTO ingredients (name, unit, reorder_level) VALUES
('Beef Ribeye', 'kg', 5.000),
('Salmon Fillet', 'kg', 4.000),
('Fresh Tagliatelle', 'kg', 3.000),
('Arborio Rice', 'kg', 4.000),
('Cream Cheese', 'kg', 2.500),
('Matcha Powder', 'kg', 0.500);

INSERT INTO recipes (item_id, ingredient_id, quantity_required) VALUES
(1, 1, 0.320),
(2, 2, 0.240),
(3, 3, 0.180),
(4, 4, 0.160),
(5, 5, 0.150),
(6, 6, 0.010);

INSERT INTO suppliers (company_name, contact_phone, lead_time_days) VALUES
('PrimeMeat Distribution', '+77273001122', 1),
('AquaFresh Seafood', '+77273002233', 2),
('GourmetSupply KZ', '+77273003344', 1);

INSERT INTO inventory (branch_id, ingredient_id, quantity_on_hand) VALUES
(1, 1, 1.200),
(1, 2, 6.500),
(1, 3, 0.400),
(1, 4, 5.200),
(1, 5, 4.000),
(1, 6, 0.800),
(2, 1, 8.000),
(2, 2, 1.500),
(2, 3, 5.000),
(2, 4, 6.000),
(2, 5, 3.200),
(2, 6, 1.200),
(3, 1, 4.500),
(3, 2, 3.800),
(3, 3, 2.900),
(3, 4, 4.100),
(3, 5, 1.100),
(3, 6, 0.300);

INSERT INTO stock_movements (branch_id, ingredient_id, supplier_id, movement_type, quantity_change, note) VALUES
(1, 1, 1, 'IN', 10.000, 'Morning delivery'),
(1, 1, NULL, 'OUT', -8.800, 'Steak sales'),
(1, 3, 3, 'IN', 5.000, 'Pasta stock arrival'),
(1, 3, NULL, 'WASTE', -0.600, 'Spoilage check'),
(2, 2, 2, 'IN', 7.000, 'Seafood batch');

INSERT INTO employees (branch_id, full_name, role, hire_date, salary) VALUES
(1, 'Almasbekov Nurlan', 'Waiter', '2024-03-10', 280000.00),
(1, 'Saparova Aigerim', 'Chef', '2023-07-01', 520000.00),
(1, 'Kadyrov Marat', 'Manager', '2022-11-15', 650000.00),
(1, 'Omarov Daniyar', 'Courier', '2025-01-20', 240000.00),
(2, 'Tazhibayeva Assel', 'Waiter', '2024-05-12', 290000.00),
(2, 'Bekturov Ruslan', 'Chef', '2023-09-01', 540000.00),
(3, 'Zhumabekova Kamila', 'Waiter', '2024-08-01', 270000.00);

INSERT INTO orders (branch_id, customer_id, table_id, employee_id, order_type, kitchen_status, order_status, created_at) VALUES
(1, 1, 1, 1, 'Dine-In', 'Served', 'Closed', CURRENT_TIMESTAMP - INTERVAL '3 hours'),
(1, 2, NULL, 4, 'Delivery', 'Ready', 'Closed', CURRENT_TIMESTAMP - INTERVAL '2 hours'),
(2, 3, 4, 5, 'Dine-In', 'Cooking', 'Open', CURRENT_TIMESTAMP - INTERVAL '35 minutes'),
(1, 4, NULL, 1, 'Takeaway', 'Served', 'Closed', CURRENT_TIMESTAMP - INTERVAL '5 hours'),
(3, 5, 6, 7, 'Dine-In', 'Served', 'Closed', CURRENT_TIMESTAMP - INTERVAL '1 day');

INSERT INTO order_items (order_id, item_id, quantity, unit_price) VALUES
(1, 1, 2, 14500.00),
(1, 5, 2, 3600.00),
(1, 6, 2, 2400.00),
(2, 3, 2, 6900.00),
(2, 6, 1, 2400.00),
(3, 2, 1, 9800.00),
(3, 4, 1, 6200.00),
(4, 1, 1, 14500.00),
(5, 3, 1, 6900.00),
(5, 5, 1, 3600.00);

INSERT INTO payments (order_id, amount, payment_method, paid_at) VALUES
(1, 41000.00, 'Card', CURRENT_TIMESTAMP - INTERVAL '2 hours 20 minutes'),
(2, 16200.00, 'QR', CURRENT_TIMESTAMP - INTERVAL '1 hour 40 minutes'),
(4, 14500.00, 'Cash', CURRENT_TIMESTAMP - INTERVAL '4 hours 30 minutes'),
(5, 10500.00, 'Card', CURRENT_TIMESTAMP - INTERVAL '23 hours');

INSERT INTO deliveries (order_id, courier_id, delivery_address, delivery_status, delivered_at) VALUES
(2, 4, 'Abay Ave 45, Apt 12', 'Delivered', CURRENT_TIMESTAMP - INTERVAL '1 hour 15 minutes');

INSERT INTO customer_feedback (order_id, customer_id, rating, comment) VALUES
(1, 1, 5, 'Perfect ribeye and fast service!'),
(2, 2, 4, 'Hot pasta, arrived on time.'),
(5, 5, 5, 'Cozy atmosphere and great cheesecake.');