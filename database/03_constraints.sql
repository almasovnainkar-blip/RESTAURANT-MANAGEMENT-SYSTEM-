ALTER TABLE customers
    ADD CONSTRAINT chk_loyalty_points_nonneg CHECK (loyalty_points >= 0);

ALTER TABLE tables
    ADD CONSTRAINT chk_table_seats_pos CHECK (seats > 0),
    ADD CONSTRAINT chk_table_status CHECK (status IN ('Available', 'Occupied', 'Reserved', 'Cleaning'));

ALTER TABLE reservations
    ADD CONSTRAINT chk_guests_pos CHECK (guests_count > 0),
    ADD CONSTRAINT chk_reservation_status CHECK (status IN ('Confirmed', 'Seated', 'Completed', 'Cancelled', 'No-Show'));

ALTER TABLE menu_items
    ADD CONSTRAINT chk_item_price_pos CHECK (price > 0),
    ADD CONSTRAINT chk_prep_time_pos CHECK (prep_time_minutes > 0);

ALTER TABLE ingredients
    ADD CONSTRAINT chk_reorder_level_nonneg CHECK (reorder_level >= 0);

ALTER TABLE recipes
    ADD CONSTRAINT chk_recipe_qty_pos CHECK (quantity_required > 0);

ALTER TABLE inventory
    ADD CONSTRAINT chk_inventory_qty_nonneg CHECK (quantity_on_hand >= 0);

ALTER TABLE stock_movements
    ADD CONSTRAINT chk_movement_type CHECK (movement_type IN ('IN', 'OUT', 'WASTE')),
    ADD CONSTRAINT chk_qty_nonzero CHECK (quantity_change <> 0);

ALTER TABLE employees
    ADD CONSTRAINT chk_salary_pos CHECK (salary > 0),
    ADD CONSTRAINT chk_role_valid CHECK (role IN ('Waiter', 'Chef', 'Manager', 'Courier', 'Host'));

ALTER TABLE orders
    ADD CONSTRAINT chk_order_type CHECK (order_type IN ('Dine-In', 'Takeaway', 'Delivery')),
    ADD CONSTRAINT chk_kitchen_status CHECK (kitchen_status IN ('Received', 'Cooking', 'Ready', 'Served')),
    ADD CONSTRAINT chk_order_status CHECK (order_status IN ('Open', 'Closed', 'Cancelled'));

ALTER TABLE order_items
    ADD CONSTRAINT chk_order_item_qty_pos CHECK (quantity > 0),
    ADD CONSTRAINT chk_order_item_price_pos CHECK (unit_price > 0);

ALTER TABLE payments
    ADD CONSTRAINT chk_payment_amount_pos CHECK (amount > 0),
    ADD CONSTRAINT chk_payment_method CHECK (payment_method IN ('Card', 'Cash', 'QR'));

ALTER TABLE customer_feedback
    ADD CONSTRAINT chk_rating_range CHECK (rating BETWEEN 1 AND 5);