-- Tạo bảng
-- Tạo bảng customers
USE QuanLiBanHang
GO
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone VARCHAR(15),
    email VARCHAR(50),
    street VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    zip_code VARCHAR(10)
);

-- Tạo bảng orders
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_status VARCHAR(20),
    order_date DATE,
    required_date DATE,
    shipped_date DATE,
    store_id INT,
    staff_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id),
    FOREIGN KEY (staff_id) REFERENCES staffs(staff_id)
);

-- Tạo bảng order_items
CREATE TABLE order_items (
    order_id INT,
    item_id INT,
    product_id INT,
    quantity INT,
    list_price DECIMAL(10, 2),
    discount DECIMAL(5, 2),
    PRIMARY KEY (order_id, item_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Tạo bảng staffs
CREATE TABLE staffs (
    staff_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(50),
    phone VARCHAR(15),
    active BIT,
    store_id INT,
    manager_id INT,
    FOREIGN KEY (store_id) REFERENCES stores(store_id),
    FOREIGN KEY (manager_id) REFERENCES staffs(staff_id)
);

-- Tạo bảng stores
CREATE TABLE stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(50),
    phone VARCHAR(15),
    email VARCHAR(50),
    street VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    zip_code VARCHAR(10)
);

-- Tạo bảng categories
CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);

-- Tạo bảng products
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    brand_id INT,
    category_id INT,
    model_year INT,
    list_price DECIMAL(10, 2),
    FOREIGN KEY (brand_id) REFERENCES brands(brand_id),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- Tạo bảng stocks
CREATE TABLE stocks (
    store_id INT,
    product_id INT,
    quantity INT,
    PRIMARY KEY (store_id, product_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Tạo bảng brands
CREATE TABLE brands (
    brand_id INT PRIMARY KEY,
    brand_name VARCHAR(50)
);
-- INSERT VALUES
-- CUSTOMER
SELECT * FROM customers
INSERT INTO customers (customer_id, first_name, last_name, phone, email, street, city, state, zip_code)
VALUES (1, 'John', 'Doe', '1234567890', 'john.doe@example.com', '123 Main St', 'New York', 'NY', '10001');

INSERT INTO customers (customer_id, first_name, last_name, phone, email, street, city, state, zip_code)
VALUES (2, 'Jane', 'Smith', '2345678901', 'jane.smith@example.com', '456 Oak St', 'Los Angeles', 'CA', '90001');

INSERT INTO customers (customer_id, first_name, last_name, phone, email, street, city, state, zip_code)
VALUES (3, 'Mike', 'Johnson', '3456789012', 'mike.johnson@example.com', '789 Pine St', 'Chicago', 'IL', '60007');

INSERT INTO customers (customer_id, first_name, last_name, phone, email, street, city, state, zip_code)
VALUES (4, 'Emily', 'Brown', '4567890123', 'emily.brown@example.com', '101 Maple St', 'Houston', 'TX', '77001');

INSERT INTO customers (customer_id, first_name, last_name, phone, email, street, city, state, zip_code)
VALUES (5, 'David', 'Davis', '5678901234', 'david.davis@example.com', '202 Cedar St', 'Phoenix', 'AZ', '85001');

INSERT INTO customers (customer_id, first_name, last_name, phone, email, street, city, state, zip_code)
VALUES (6, 'Sara', 'Wilson', '6789012345', 'sara.wilson@example.com', '303 Elm St', 'San Antonio', 'TX', '78201');

INSERT INTO customers (customer_id, first_name, last_name, phone, email, street, city, state, zip_code)
VALUES (7, 'James', 'White', '7890123456', 'james.white@example.com', '404 Birch St', 'Philadelphia', 'PA', '19019');

INSERT INTO customers (customer_id, first_name, last_name, phone, email, street, city, state, zip_code)
VALUES (8, 'Linda', 'Hall', '8901234567', 'linda.hall@example.com', '505 Spruce St', 'San Diego', 'CA', '92101');

INSERT INTO customers (customer_id, first_name, last_name, phone, email, street, city, state, zip_code)
VALUES (9, 'Robert', 'Young', '9012345678', 'robert.young@example.com', '606 Ash St', 'Dallas', 'TX', '75201');

INSERT INTO customers (customer_id, first_name, last_name, phone, email, street, city, state, zip_code)
VALUES (10, 'Karen', 'Green', '0123456789', 'karen.green@example.com', '707 Willow St', 'San Jose', 'CA', '95101');
-- ORDERS
INSERT INTO orders (order_id, customer_id, order_status, order_date, required_date, shipped_date, store_id, staff_id)
VALUES (1, 1, 'Pending', '2024-01-01', '2024-01-05', '2024-01-04', 1, 1);

INSERT INTO orders (order_id, customer_id, order_status, order_date, required_date, shipped_date, store_id, staff_id)
VALUES (2, 2, 'Shipped', '2024-01-02', '2024-01-06', '2024-01-05', 2, 2);

INSERT INTO orders (order_id, customer_id, order_status, order_date, required_date, shipped_date, store_id, staff_id)
VALUES (3, 3, 'Completed', '2024-01-03', '2024-01-07', '2024-01-06', 3, 3);

INSERT INTO orders (order_id, customer_id, order_status, order_date, required_date, shipped_date, store_id, staff_id)
VALUES (4, 4, 'Canceled', '2024-01-04', '2024-01-08', NULL, 4, 4);

INSERT INTO orders (order_id, customer_id, order_status, order_date, required_date, shipped_date, store_id, staff_id)
VALUES (5, 5, 'Pending', '2024-01-05', '2024-01-09', '2024-01-08', 5, 5);

INSERT INTO orders (order_id, customer_id, order_status, order_date, required_date, shipped_date, store_id, staff_id)
VALUES (6, 6, 'Shipped', '2024-01-06', '2024-01-10', '2024-01-09', 6, 6);

INSERT INTO orders (order_id, customer_id, order_status, order_date, required_date, shipped_date, store_id, staff_id)
VALUES (7, 7, 'Completed', '2024-01-07', '2024-01-11', '2024-01-10', 7, 7);

INSERT INTO orders (order_id, customer_id, order_status, order_date, required_date, shipped_date, store_id, staff_id)
VALUES (8, 8, 'Canceled', '2024-01-08', '2024-01-12', NULL, 8, 8);

INSERT INTO orders (order_id, customer_id, order_status, order_date, required_date, shipped_date, store_id, staff_id)
VALUES (9, 9, 'Pending', '2024-01-09', '2024-01-13', '2024-01-12', 9, 9);

INSERT INTO orders (order_id, customer_id, order_status, order_date, required_date, shipped_date, store_id, staff_id)
VALUES (10, 10, 'Shipped', '2024-01-10', '2024-01-14', '2024-01-13', 10, 10);

--  Bảng order_items
INSERT INTO order_items (order_id, item_id, product_id, quantity, list_price, discount)
VALUES (1, 1, 1, 2, 100.00, 0.00);

INSERT INTO order_items (order_id, item_id, product_id, quantity, list_price, discount)
VALUES (2, 1, 2, 1, 150.00, 0.10);

INSERT INTO order_items (order_id, item_id, product_id, quantity, list_price, discount)
VALUES (3, 1, 3, 3, 50.00, 0.05);

INSERT INTO order_items (order_id, item_id, product_id, quantity, list_price, discount)
VALUES (4, 1, 4, 5, 75.00, 0.00);

INSERT INTO order_items (order_id, item_id, product_id, quantity, list_price, discount)
VALUES (5, 2, 1, 1, 200.00, 0.10);

INSERT INTO order_items (order_id, item_id, product_id, quantity, list_price, discount)
VALUES (6, 2, 2, 2, 120.00, 0.05);

INSERT INTO order_items (order_id, item_id, product_id, quantity, list_price, discount)
VALUES (7, 2, 3, 3, 100.00, 0.00);

INSERT INTO order_items (order_id, item_id, product_id, quantity, list_price, discount)
VALUES (8, 2, 4, 4, 180.00, 0.00);

INSERT INTO order_items (order_id, item_id, product_id, quantity, list_price, discount)
VALUES (9, 3, 1, 2, 300.00, 0.10);

INSERT INTO order_items (order_id, item_id, product_id, quantity, list_price, discount)
VALUES (10, 3, 2, 1, 90.00, 0.05);
-- BẢNG STAFFS
INSERT INTO staffs (staff_id, first_name, last_name, email, phone, active, store_id, manager_id)
VALUES (1, 'Alice', 'Smith', 'alice.smith@example.com', '1234567890', 1, 1, NULL);

INSERT INTO staffs (staff_id, first_name, last_name, email, phone, active, store_id, manager_id)
VALUES (2, 'Bob', 'Jones', 'bob.jones@example.com', '2345678901', 1, 2, 1);

INSERT INTO staffs (staff_id, first_name, last_name, email, phone, active, store_id, manager_id)
VALUES (3, 'Charlie', 'Brown', 'charlie.brown@example.com', '3456789012', 1, 3, 2);

INSERT INTO staffs (staff_id, first_name, last_name, email, phone, active, store_id, manager_id)
VALUES (4, 'Diana', 'Adams', 'diana.adams@example.com', '4567890123', 1, 4, 3);

INSERT INTO staffs (staff_id, first_name, last_name, email, phone, active, store_id, manager_id)
VALUES (5, 'Edward', 'Clark', 'edward.clark@example.com', '5678901234', 1, 5, 4);

INSERT INTO staffs (staff_id, first_name, last_name, email, phone, active, store_id, manager_id)
VALUES (6, 'Fiona', 'Miller', 'fiona.miller@example.com', '6789012345', 1, 6, 5);

INSERT INTO staffs (staff_id, first_name, last_name, email, phone, active, store_id, manager_id)
VALUES (7, 'George', 'Wright', 'george.wright@example.com', '7890123456', 1, 7, 6);

INSERT INTO staffs (staff_id, first_name, last_name, email, phone, active, store_id, manager_id)
VALUES (8, 'Hannah', 'Wilson', 'hannah.wilson@example.com', '8901234567', 1, 8, 7);

INSERT INTO staffs (staff_id, first_name, last_name, email, phone, active, store_id, manager_id)
VALUES (9, 'Isaac', 'Green', 'isaac.green@example.com', '9012345678', 1, 9, 8);

INSERT INTO staffs (staff_id, first_name, last_name, email, phone, active, store_id, manager_id)
VALUES (10, 'Julia', 'Hall', 'julia.hall@example.com', '0123456789', 1, 10, 9);

-- Bảng stores
INSERT INTO stores (store_id, store_name, phone, email, street, city, state, zip_code)
VALUES (1, 'Store One', '1234567890', 'store1@example.com', '101 Main St', 'New York', 'NY', '10001');

INSERT INTO stores (store_id, store_name, phone, email, street, city, state, zip_code)
VALUES (2, 'Store Two', '2345678901', 'store2@example.com', '202 Oak St', 'Los Angeles', 'CA', '90001');

INSERT INTO stores (store_id, store_name, phone, email, street, city, state, zip_code)
VALUES (3, 'Store Three', '3456789012', 'store3@example.com', '303 Pine St', 'Chicago', 'IL', '60007');

INSERT INTO stores (store_id, store_name, phone, email, street, city, state, zip_code)
VALUES (4, 'Store Four', '4567890123', 'store4@example.com', '404 Maple St', 'Houston', 'TX', '77001');

INSERT INTO stores (store_id, store_name, phone, email, street, city, state, zip_code)
VALUES (5, 'Store Five', '5678901234', 'store5@example.com', '505 Cedar St', 'Phoenix', 'AZ', '85001');

INSERT INTO stores (store_id, store_name, phone, email, street, city, state, zip_code)
VALUES (6, 'Store Six', '6789012345', 'store6@example.com', '606 Elm St', 'San Antonio', 'TX', '78201');

INSERT INTO stores (store_id, store_name, phone, email, street, city, state, zip_code)
VALUES (7, 'Store Seven', '7890123456', 'store7@example.com', '707 Birch St', 'Philadelphia', 'PA', '19019');

INSERT INTO stores (store_id, store_name, phone, email, street, city, state, zip_code)
VALUES (8, 'Store Eight', '8901234567', 'store8@example.com', '808 Spruce St', 'San Diego', 'CA', '92101');

INSERT INTO stores (store_id, store_name, phone, email, street, city, state, zip_code)
VALUES (9, 'Store Nine', '9012345678', 'store9@example.com', '909 Ash St', 'Dallas', 'TX', '75201');

INSERT INTO stores (store_id, store_name, phone, email, street, city, state, zip_code)
VALUES (10, 'Store Ten', '0123456789', 'store10@example.com', '1010 Willow St', 'San Jose', 'CA', '95101');
-- 6 CATEGORIES
INSERT INTO categories (category_id, category_name)
VALUES (1, 'Electronics');

INSERT INTO categories (category_id, category_name)
VALUES (2, 'Furniture');

INSERT INTO categories (category_id, category_name)
VALUES (3, 'Clothing');

INSERT INTO categories (category_id, category_name)
VALUES (4, 'Books');

INSERT INTO categories (category_id, category_name)
VALUES (5, 'Toys');

INSERT INTO categories (category_id, category_name)
VALUES (6, 'Sporting Goods');

INSERT INTO categories (category_id, category_name)
VALUES (7, 'Groceries');

INSERT INTO categories (category_id, category_name)
VALUES (8, 'Beauty Products');

INSERT INTO categories (category_id, category_name)
VALUES (9, 'Home Appliances');

INSERT INTO categories (category_id, category_name)
VALUES (10, 'Automotive');
-- BẢNG PRODUCT
INSERT INTO products (product_id, product_name, brand_id, category_id, model_year, list_price)
VALUES (1, 'Laptop', 1, 1, 2022, 1000.00);

INSERT INTO products (product_id, product_name, brand_id, category_id, model_year, list_price)
VALUES (2, 'Smartphone', 1, 1, 2023, 800.00);

INSERT INTO products (product_id, product_name, brand_id, category_id, model_year, list_price)
VALUES (3, 'Tablet', 1, 1, 2021, 600.00);

INSERT INTO products (product_id, product_name, brand_id, category_id, model_year, list_price)
VALUES (4, 'Sofa', 2, 2, 2020, 1500.00);

INSERT INTO products (product_id, product_name, brand_id, category_id, model_year, list_price)
VALUES (5, 'Dining Table', 2, 2, 2019, 1200.00);

INSERT INTO products (product_id, product_name, brand_id, category_id, model_year, list_price)
VALUES (6, 'T-shirt', 3, 3, 2022, 25.00);

INSERT INTO products (product_id, product_name, brand_id, category_id, model_year, list_price)
VALUES (7, 'Jeans', 3, 3, 2021, 50.00);

INSERT INTO products (product_id, product_name, brand_id, category_id, model_year, list_price)
VALUES (8, 'Novel', 4, 4, 2023, 10.00);

INSERT INTO products (product_id, product_name, brand_id, category_id, model_year, list_price)
VALUES (9, 'Action Figure', 5, 5, 2021, 30.00);

INSERT INTO products (product_id, product_name, brand_id, category_id, model_year, list_price)
VALUES (10, 'Basketball', 6, 6, 2020, 25.00);
-- BẢNG STOCKS
INSERT INTO stocks (store_id, product_id, quantity)
VALUES (1, 1, 10);

INSERT INTO stocks (store_id, product_id, quantity)
VALUES (2, 2, 20);

INSERT INTO stocks (store_id, product_id, quantity)
VALUES (3, 3, 15);

INSERT INTO stocks (store_id, product_id, quantity)
VALUES (4, 4, 8);

INSERT INTO stocks (store_id, product_id, quantity)
VALUES (5, 5, 12);

INSERT INTO stocks (store_id, product_id, quantity)
VALUES (6, 6, 50);

INSERT INTO stocks (store_id, product_id, quantity)
VALUES (7, 7, 40);

INSERT INTO stocks (store_id, product_id, quantity)
VALUES (8, 8, 100);

INSERT INTO stocks (store_id, product_id, quantity)
VALUES (9, 9, 60);

INSERT INTO stocks (store_id, product_id, quantity)
VALUES (10, 10, 30);
-- BRANDS
INSERT INTO brands (brand_id, brand_name)
VALUES (1, 'Apple');

INSERT INTO brands (brand_id, brand_name)
VALUES (2, 'Samsung');

INSERT INTO brands (brand_id, brand_name)
VALUES (3, 'Nike');

INSERT INTO brands (brand_id, brand_name)
VALUES (4, 'Adidas');

INSERT INTO brands (brand_id, brand_name)
VALUES (5, 'Hasbro');

INSERT INTO brands (brand_id, brand_name)
VALUES (6, 'Wilson');

INSERT INTO brands (brand_id, brand_name)
VALUES (7, 'Sony');

INSERT INTO brands (brand_id, brand_name)
VALUES (8, 'LG');

INSERT INTO brands (brand_id, brand_name)
VALUES (9, 'Honda');

INSERT INTO brands (brand_id, brand_name)
VALUES (10, 'Toyota');


-- BÀI TẬP
-- Tạo ra 2 schema sales và production
-- Tạo schema sales
CREATE SCHEMA sales;

-- Tạo schema production
CREATE SCHEMA production;
-- Tạo ra login user 1 cho schema sale với toàn quyền
CREATE LOGIN user1 WITH PASSWORD = 'duy123';
-- Tạo User cho Schema sales
USE QuanLiBanHang;  
CREATE USER user1 FOR LOGIN user1 WITH DEFAULT_SCHEMA = sales;
-- Cấp quyền toàn quyền cho User trên Schema sales
GRANT CONTROL ON SCHEMA::sales TO user1;  -- Cấp toàn quyền trên schema
-- Tạo ra login user 2 cho shema production với toàn quyền
CREATE LOGIN user2 WITH PASSWORD = 'duy12345'
CREATE USER User2 FOR LOGIN user2 WITH DEFAULT_SCHEMA = production
GRANT CONTROL ON SCHEMA::production TO user2;
-- Tạo view thống kê danh sách mặt hàng bán ra
--và số lượng đã bán, số lượng hàng tồn trong
--kho theo A-Z tên mặt hàng product_name
USE QuanLiBanHang
GO
CREATE VIEW ProductSalesStats 
AS
 SELECT 
    p.product_name,
    SUM(oi.quantity) AS total_sold,              -- Tổng số lượng đã bán
    COALESCE(s.quantity, 0) AS stock_quantity     -- Số lượng hàng tồn trong kho
 FROM 
    products p
 LEFT JOIN 
    order_items oi ON p.product_id = oi.product_id   -- Kết nối với bảng order_items
 LEFT JOIN 
    stocks s ON p.product_id = s.product_id           -- Kết nối với bảng stocks
 GROUP BY 
    p.product_name 
GO

CREATE VIEW ProductSalesStats
AS
SELECT 
    p.product_name,
    COALESCE(SUM(oi.quantity), 0) AS total_sold, 
    COALESCE(MAX(s.quantity), 0) AS stock_quantity  -- Sử dụng MAX để lấy số lượng hàng tồn kho
FROM 
    products p
LEFT JOIN 
    order_items oi ON p.product_id = oi.product_id
LEFT JOIN 
    stocks s ON p.product_id = s.product_id
GROUP BY 
    p.product_name;


      




