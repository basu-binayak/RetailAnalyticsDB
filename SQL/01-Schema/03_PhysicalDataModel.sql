-- Create schema
CREATE SCHEMA retail;

-- ========================
-- Sequences
-- ========================
CREATE SEQUENCE retail.customer_id_seq START 1001;
CREATE SEQUENCE retail.product_id_seq START 5001;
CREATE SEQUENCE retail.category_id_seq START 201;
CREATE SEQUENCE retail.supplier_id_seq START 301;
CREATE SEQUENCE retail.employee_id_seq START 401;
CREATE SEQUENCE retail.order_id_seq START 10001;
CREATE SEQUENCE retail.order_item_id_seq START 20001;
CREATE SEQUENCE retail.payment_id_seq START 30001;
CREATE SEQUENCE retail.shipment_id_seq START 40001;

-- ========================
-- Tables with constraint names
-- ========================

-- Customers
CREATE TABLE retail.customers (
    customer_id INT CONSTRAINT pk_customers PRIMARY KEY DEFAULT nextval('retail.customer_id_seq'),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) CONSTRAINT uq_customers_email UNIQUE NOT NULL,
    phone VARCHAR(20),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50) DEFAULT 'India',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Categories
CREATE TABLE retail.categories (
    category_id INT CONSTRAINT pk_categories PRIMARY KEY DEFAULT nextval('retail.category_id_seq'),
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INT CONSTRAINT fk_categories_parent REFERENCES retail.categories(category_id) ON DELETE SET NULL
);

-- Suppliers
CREATE TABLE retail.suppliers (
    supplier_id INT CONSTRAINT pk_suppliers PRIMARY KEY DEFAULT nextval('retail.supplier_id_seq'),
    supplier_name VARCHAR(100) NOT NULL,
    contact_email VARCHAR(100),
    phone VARCHAR(20),
    city VARCHAR(50),
    country VARCHAR(50)
);

-- Products
CREATE TABLE retail.products (
    product_id INT CONSTRAINT pk_products PRIMARY KEY DEFAULT nextval('retail.product_id_seq'),
    product_name VARCHAR(150) NOT NULL,
    category_id INT CONSTRAINT fk_products_category REFERENCES retail.categories(category_id) ON DELETE CASCADE,
    supplier_id INT CONSTRAINT fk_products_supplier REFERENCES retail.suppliers(supplier_id) ON DELETE SET NULL,
    unit_price NUMERIC(10,2) CONSTRAINT chk_products_unit_price CHECK (unit_price >= 0) NOT NULL,
    stock_quantity INT CONSTRAINT chk_products_stock CHECK (stock_quantity >= 0) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Employees
CREATE TABLE retail.employees (
    employee_id INT CONSTRAINT pk_employees PRIMARY KEY DEFAULT nextval('retail.employee_id_seq'),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) CONSTRAINT uq_employees_email UNIQUE NOT NULL,
    manager_id INT CONSTRAINT fk_employees_manager REFERENCES retail.employees(employee_id) ON DELETE SET NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    role VARCHAR(50) CONSTRAINT chk_employees_role CHECK (role IN ('Sales Rep','Manager','Admin'))
);

-- Orders
CREATE TABLE retail.orders (
    order_id INT CONSTRAINT pk_orders PRIMARY KEY DEFAULT nextval('retail.order_id_seq'),
    customer_id INT CONSTRAINT fk_orders_customer REFERENCES retail.customers(customer_id) ON DELETE CASCADE,
    employee_id INT CONSTRAINT fk_orders_employee REFERENCES retail.employees(employee_id) ON DELETE SET NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) CONSTRAINT chk_orders_status CHECK (status IN ('Pending','Shipped','Cancelled','Completed')),
    total_amount NUMERIC(12,2) CONSTRAINT chk_orders_total CHECK (total_amount >= 0)
);

-- Order Items
CREATE TABLE retail.order_items (
    order_item_id INT CONSTRAINT pk_order_items PRIMARY KEY DEFAULT nextval('retail.order_item_id_seq'),
    order_id INT CONSTRAINT fk_order_items_order REFERENCES retail.orders(order_id) ON DELETE CASCADE,
    product_id INT CONSTRAINT fk_order_items_product REFERENCES retail.products(product_id) ON DELETE CASCADE,
    quantity INT CONSTRAINT chk_order_items_quantity CHECK (quantity > 0) NOT NULL,
    unit_price NUMERIC(10,2) CONSTRAINT chk_order_items_unit_price CHECK (unit_price >= 0) NOT NULL,
    subtotal NUMERIC(12,2) GENERATED ALWAYS AS (quantity * unit_price) STORED
);

-- Payments
CREATE TABLE retail.payments (
    payment_id INT CONSTRAINT pk_payments PRIMARY KEY DEFAULT nextval('retail.payment_id_seq'),
    order_id INT CONSTRAINT fk_payments_order REFERENCES retail.orders(order_id) ON DELETE CASCADE,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount NUMERIC(12,2) CONSTRAINT chk_payments_amount CHECK (amount >= 0) NOT NULL,
    method VARCHAR(20) CONSTRAINT chk_payments_method CHECK (method IN ('Credit Card','Debit Card','UPI','Cash','NetBanking'))
);

-- Shipments
CREATE TABLE retail.shipments (
    shipment_id INT CONSTRAINT pk_shipments PRIMARY KEY DEFAULT nextval('retail.shipment_id_seq'),
    order_id INT CONSTRAINT fk_shipments_order REFERENCES retail.orders(order_id) ON DELETE CASCADE,
    shipped_date TIMESTAMP,
    delivery_date TIMESTAMP,
    carrier VARCHAR(50),
    tracking_number VARCHAR(100) CONSTRAINT uq_shipments_tracking UNIQUE
);
