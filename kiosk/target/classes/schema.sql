DROP TABLE IF EXISTS store_products;
DROP TABLE IF EXISTS product_options;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS stores;

CREATE TABLE stores (
    store_id INT AUTO_INCREMENT PRIMARY KEY,
    store_name VARCHAR(100) NOT NULL,
    address VARCHAR(255),
    phone VARCHAR(50),
    business_hours VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    store_id INT,
    login_id VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    name VARCHAR(100) NOT NULL,
    role VARCHAR(50) NOT NULL,
    status VARCHAR(50) NOT NULL,
    CONSTRAINT fk_employees_store
        FOREIGN KEY (store_id)
        REFERENCES stores(store_id)
);

CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    display_order INT NOT NULL
);

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    description VARCHAR(500),
    base_price INT NOT NULL,
    discount_rate INT DEFAULT 0,
    is_display BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_products_category
        FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
);

CREATE TABLE product_options (
    option_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    option_type VARCHAR(50) NOT NULL,
    option_name VARCHAR(100) NOT NULL,
    extra_price INT DEFAULT 0,
    max_flavor_count INT,
    CONSTRAINT fk_product_options_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

CREATE TABLE store_products (
    store_product_id INT AUTO_INCREMENT PRIMARY KEY,
    store_id INT NOT NULL,
    product_id INT NOT NULL,
    is_sold_out BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_store_products_store
        FOREIGN KEY (store_id)
        REFERENCES stores(store_id),
    CONSTRAINT fk_store_products_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);