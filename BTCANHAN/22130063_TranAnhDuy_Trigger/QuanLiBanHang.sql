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


-- BÀI TẬP TRIGGERS
--1. Tạo bảng history_price_product có các trường, product_id,
--date_change, price
CREATE TABLE history_price_product (
    product_id INT NOT NULL,
    date_change DATE NOT NULL DEFAULT GETDATE(),
    price DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (product_id, date_change),
    FOREIGN KEY (product_id) REFERENCES products (product_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
-- Tạo dữ liệu sản phẩm
INSERT INTO products (product_name, brand_id, category_id, model_year, list_price)
VALUES ('Test Product', 1, 1, 2023, 100.00);

-- Cập nhật giá sản phẩm
UPDATE products
SET list_price = 150.00
WHERE product_name = 'Test Product';

-- Kiểm tra lịch sử giá
SELECT * FROM history_price_product
WHERE product_id = (SELECT product_id FROM products WHERE product_name = 'Test Product');

--2. Tạo trigger trg_change_price cho bảng products
CREATE TRIGGER trg_change_price
ON products
AFTER UPDATE
AS
BEGIN
    IF UPDATE(list_price)
    BEGIN
        INSERT INTO history_price_product (product_id, price)
        SELECT product_id, list_price
        FROM inserted;
    END
END;
-- Cập nhật giá sản phẩm
UPDATE products
SET list_price = 200.00
WHERE product_name = 'Test Product';

-- Kiểm tra lịch sử giá
SELECT * FROM history_price_product
WHERE product_id = (SELECT product_id FROM products WHERE product_name = 'Test Product');

--3. Tạo sp_insert_order_items, nhận vào order_id, item_id, product_id,
--quantity, nếu tồng điểm tích lũy của khách hàng hơn 100 điểm khách
--hàng được giảm 10% ở phần discount, 200 điểm trở lên giảm 20%,
--list_price lấy giá hiện tại của product.
CREATE PROCEDURE sp_insert_order_items
    @order_id INT,
    @item_id INT,
    @product_id INT,
    @quantity INT
AS
BEGIN
    DECLARE @list_price DECIMAL(10, 2), @discount DECIMAL(4, 2), @customer_id INT, @points INT;

    -- Lấy giá sản phẩm
    SELECT @list_price = list_price FROM products WHERE product_id = @product_id;

    -- Lấy khách hàng và điểm tích lũy
    SELECT @customer_id = customer_id FROM orders WHERE order_id = @order_id;

    SELECT @points = ISNULL(SUM(quantity * list_price / 10), 0)
    FROM order_items
    WHERE order_id IN (SELECT order_id FROM orders WHERE customer_id = @customer_id);

    -- Tính giảm giá
    SET @discount = CASE
        WHEN @points >= 200 THEN 0.20
        WHEN @points >= 100 THEN 0.10
        ELSE 0.00
    END;

    -- Chèn vào order_items
    INSERT INTO order_items (order_id, item_id, product_id, quantity, list_price, discount)
    VALUES (@order_id, @item_id, @product_id, @quantity, @list_price, @discount);
END;
-- Tạo dữ liệu khách hàng, cửa hàng, và sản phẩm
INSERT INTO customers (first_name, last_name, email) VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO stores (store_name) VALUES ('Test Store');
INSERT INTO orders (customer_id, order_status, order_date, required_date, store_id, staff_id)
VALUES (1, 1, GETDATE(), GETDATE(), 1, 1);

-- Gọi stored procedure để thêm sản phẩm vào đơn hàng
EXEC sp_insert_order_items @order_id = 1, @item_id = 1, @product_id = 1, @quantity = 5;

-- Kiểm tra dữ liệu trong bảng order_items
SELECT * FROM order_items WHERE order_id = 1;

--4. Tạo trigger trg_insert_orderItem cho bảng order_items, nếu số lượng
--mua bé hơn hoặc bằng số lượng trong kho thì tiến hành nếu số lượng
--lớn hơn thì không cho phép insert và in ra thông báo “số lượng
--không đủ cung ứng” cho người dùng.
CREATE TRIGGER trg_insert_orderItem
ON order_items
INSTEAD OF INSERT
AS
BEGIN
    DECLARE @store_id INT, @product_id INT, @quantity INT, @stock_quantity INT;

    SELECT @store_id = store_id, @product_id = product_id, @quantity = quantity
    FROM inserted
    JOIN orders ON inserted.order_id = orders.order_id;

    SELECT @stock_quantity = quantity
    FROM stocks
    WHERE store_id = @store_id AND product_id = @product_id;

    IF @quantity > @stock_quantity
    BEGIN
        RAISERROR ('Số lượng không đủ cung ứng', 16, 1);
        ROLLBACK TRANSACTION;
    END
    ELSE
    BEGIN
        INSERT INTO order_items (order_id, item_id, product_id, quantity, list_price, discount)
        SELECT order_id, item_id, product_id, quantity, list_price, discount
        FROM inserted;
    END
END;
-- Tạo dữ liệu kho hàng
INSERT INTO stocks (store_id, product_id, quantity) VALUES (1, 1, 10);

-- Thử thêm sản phẩm vượt quá số lượng kho
INSERT INTO order_items (order_id, item_id, product_id, quantity, list_price, discount)
VALUES (1, 1, 1, 15, 150.00, 0.1);

--5. Tạo trigger trg_update_orderItem cho bảng order_items nếu số
--lượng update vượt quá kho thì báo lỗi, nếu không thì cho update biết
--rằng update thành công khi trong kho + số lượng trước cập nhật trừ
--số lượng sau cập nhật >= 0
CREATE TRIGGER trg_update_orderItem
ON order_items
INSTEAD OF UPDATE
AS
BEGIN
    DECLARE @store_id INT, @product_id INT, @old_quantity INT, @new_quantity INT, @stock_quantity INT;

    SELECT @store_id = store_id, @product_id = product_id, 
           @old_quantity = (SELECT quantity FROM deleted),
           @new_quantity = (SELECT quantity FROM inserted)
    FROM inserted
    JOIN orders ON inserted.order_id = orders.order_id;

    SELECT @stock_quantity = quantity
    FROM stocks
    WHERE store_id = @store_id AND product_id = @product_id;

    IF (@stock_quantity + @old_quantity - @new_quantity) < 0
    BEGIN
        RAISERROR ('Số lượng cập nhật vượt quá kho', 16, 1);
        ROLLBACK TRANSACTION;
    END
    ELSE
    BEGIN
        UPDATE order_items
        SET quantity = @new_quantity
        WHERE order_id = @order_id AND item_id = @item_id;
    END
END;
-- Cập nhật số lượng sản phẩm vượt quá kho
UPDATE order_items
SET quantity = 20
WHERE order_id = 1 AND item_id = 1;
-- Cập nhật số lượng hợp lệ
UPDATE order_items
SET quantity = 5
WHERE order_id = 1 AND item_id = 1;

-- Kiểm tra kết quả
SELECT * FROM order_items WHERE order_id = 1 AND item_id = 1;

--6. Tạo trigger trg_del_orderItem cho bảng order_item, sau khi delete
--thành công thì cộng số lượng delete vào kho.
CREATE TRIGGER trg_del_orderItem
ON order_items
AFTER DELETE
AS
BEGIN
    DECLARE @store_id INT, @product_id INT, @quantity INT;

    SELECT @store_id = store_id, @product_id = product_id, @quantity = quantity
    FROM deleted
    JOIN orders ON deleted.order_id = orders.order_id;

    UPDATE stocks
    SET quantity = quantity + @quantity
    WHERE store_id = @store_id AND product_id = @product_id;
END;

      
-- Xóa sản phẩm khỏi đơn hàng
DELETE FROM order_items
WHERE order_id = 1 AND item_id = 1;

-- Kiểm tra số lượng trong kho
SELECT * FROM stocks WHERE store_id = 1 AND product_id = 1;




