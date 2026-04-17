-- tạo data base

CREATE DATABASE ShopManager;
USE ShopManager;

-- tạo bảng category

CREATE TABLE Category (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL
);

-- tạo bảng 

CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    price BIGINT NOT NULL,
    stock INT NOT NULL,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

-- thêm dữ liệu

INSERT INTO Category (category_name)
VALUES 
('Điện tử'),
('Thời trang');



INSERT INTO Products (product_name, price, stock, category_id)
VALUES
('iPhone 15', 25000000, 10, 1),
('Samsung S23', 20000000, 5, 1),
('Áo sơ mi nam', 500000, 50, 2),
('Giày thể thao', 1200000, 20, 2);

-- cập nhật

UPDATE Products
SET price = 26000000
WHERE product_name = 'iPhone 15' AND product_id > 0;



UPDATE Products
SET stock = stock + 10
WHERE category_id = (
    SELECT category_id 
    FROM Category 
    WHERE category_name = 'Điện tử'
);


-- xóa 

DELETE FROM Products
WHERE product_id = 4;


DELETE FROM Products
WHERE price < 1000000;

-- lệnh select 

SELECT * FROM Products;


SELECT * FROM Products
WHERE stock > 15;

SELECT p.product_name, p.price, p.stock, c.category_name
FROM Products p
JOIN Category c ON p.category_id = c.category_id;