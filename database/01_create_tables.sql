DROP TABLE IF EXISTS customer_feedback CASCADE;
DROP TABLE IF EXISTS deliveries CASCADE;
DROP TABLE IF EXISTS payments CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS stock_movements CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS recipes CASCADE;
DROP TABLE IF EXISTS reservations CASCADE;
DROP TABLE IF EXISTS tables CASCADE;
DROP TABLE IF EXISTS menu_items CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS ingredients CASCADE;
DROP TABLE IF EXISTS suppliers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS branches CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    phone VARCHAR(25) UNIQUE NOT NULL,
    email VARCHAR(120) UNIQUE,
    loyalty_points INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE branches (
    branch_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(60) NOT NULL,
    address VARCHAR(200) NOT NULL,
    opening_time TIME NOT NULL,
    closing_time TIME NOT NULL
);

CREATE TABLE tables (
    table_id SERIAL PRIMARY KEY,
    branch_id INT NOT NULL REFERENCES branches(branch_id) ON DELETE CASCADE,
    table_number VARCHAR(20) NOT NULL,
    seats INT NOT NULL,
    zone VARCHAR(40) DEFAULT 'Main Hall',
    status VARCHAR(20) DEFAULT 'Available',
    UNIQUE (branch_id, table_number)
);

CREATE TABLE reservations (
    reservation_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    branch_id INT NOT NULL REFERENCES branches(branch_id),
    table_id INT NOT NULL REFERENCES tables(table_id),
    reservation_time TIMESTAMP NOT NULL,
    guests_count INT NOT NULL,
    status VARCHAR(20) DEFAULT 'Confirmed'
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(80) UNIQUE NOT NULL,
    description TEXT
);

CREATE TABLE menu_items (
    item_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES categories(category_id),
    name VARCHAR(120) NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    prep_time_minutes INT NOT NULL,
    is_available BOOLEAN DEFAULT TRUE
);

CREATE TABLE ingredients (
    ingredient_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    unit VARCHAR(20) NOT NULL,
    reorder_level NUMERIC(10, 3) NOT NULL
);

CREATE TABLE recipes (
    recipe_id SERIAL PRIMARY KEY,
    item_id INT NOT NULL REFERENCES menu_items(item_id) ON DELETE CASCADE,
    ingredient_id INT NOT NULL REFERENCES ingredients(ingredient_id),
    quantity_required NUMERIC(10, 3) NOT NULL,
    UNIQUE (item_id, ingredient_id)
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(120) NOT NULL,
    contact_phone VARCHAR(25) NOT NULL,
    lead_time_days INT DEFAULT 1
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    branch_id INT NOT NULL REFERENCES branches(branch_id) ON DELETE CASCADE,
    ingredient_id INT NOT NULL REFERENCES ingredients(ingredient_id),
    quantity_on_hand NUMERIC(10, 3) NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (branch_id, ingredient_id)
);

CREATE TABLE stock_movements (
    movement_id SERIAL PRIMARY KEY,
    branch_id INT NOT NULL REFERENCES branches(branch_id),
    ingredient_id INT NOT NULL REFERENCES ingredients(ingredient_id),
    supplier_id INT REFERENCES suppliers(supplier_id),
    movement_type VARCHAR(20) NOT NULL,
    quantity_change NUMERIC(10, 3) NOT NULL,
    movement_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    note TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    branch_id INT NOT NULL REFERENCES branches(branch_id),
    full_name VARCHAR(120) NOT NULL,
    role VARCHAR(40) NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    branch_id INT NOT NULL REFERENCES branches(branch_id),
    customer_id INT REFERENCES customers(customer_id),
    table_id INT REFERENCES tables(table_id),
    employee_id INT NOT NULL REFERENCES employees(employee_id),
    order_type VARCHAR(20) NOT NULL,
    kitchen_status VARCHAR(20) DEFAULT 'Received',
    order_status VARCHAR(20) DEFAULT 'Open',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    item_id INT NOT NULL REFERENCES menu_items(item_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INT UNIQUE NOT NULL REFERENCES orders(order_id),
    amount NUMERIC(10, 2) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    paid_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE deliveries (
    delivery_id SERIAL PRIMARY KEY,
    order_id INT UNIQUE NOT NULL REFERENCES orders(order_id),
    courier_id INT REFERENCES employees(employee_id),
    delivery_address VARCHAR(220) NOT NULL,
    delivery_status VARCHAR(20) DEFAULT 'Assigned',
    delivered_at TIMESTAMP
);

CREATE TABLE customer_feedback (
    feedback_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id),
    customer_id INT REFERENCES customers(customer_id),
    rating INT NOT NULL,
    comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);