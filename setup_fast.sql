DROP DATABASE IF EXISTS shop_db;
CREATE DATABASE shop_db;
USE shop_db;

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    created_at DATE
) ENGINE=InnoDB;

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    product_id INT,
    order_date DATE,
    quantity INT,
    total DECIMAL(10,2)
) ENGINE=InnoDB;

DELIMITER $$

CREATE PROCEDURE fill_users_fast()
BEGIN
    DECLARE i INT DEFAULT 1;
    
    WHILE i <= 100000 DO
        INSERT INTO users (name, email, city, created_at) VALUES (
            CONCAT('User', i),
            CONCAT('user', i, '@mail.com'),
            ELT(MOD(i, 5) + 1, 'Kyiv', 'Lviv', 'Odesa', 'Kharkiv', 'Dnipro'),
            DATE_ADD('2020-01-01', INTERVAL MOD(i, 1500) DAY)
        );
        
        SET i = i + 1;
        
        IF i % 10000 = 0 THEN
            SELECT CONCAT('Users: ', i, ' / 100000') AS progress;
        END IF;
    END WHILE;
END$$

CREATE PROCEDURE fill_products_fast()
BEGIN
    DECLARE i INT DEFAULT 1;
    
    WHILE i <= 100000 DO
        INSERT INTO products (name, category, price) VALUES (
            CONCAT('Product', i),
            ELT(MOD(i, 3) + 1, 'Electronics', 'Clothing', 'Books'),
            ROUND(10 + MOD(i, 990), 2)
        );
        
        SET i = i + 1;
        
        IF i % 10000 = 0 THEN
            SELECT CONCAT('Products: ', i, ' / 100000') AS progress;
        END IF;
    END WHILE;
END$$

CREATE PROCEDURE fill_orders_fast()
BEGIN
    DECLARE i INT DEFAULT 1;
    
    WHILE i <= 150000 DO
        INSERT INTO orders (user_id, product_id, order_date, quantity, total) VALUES (
            FLOOR(1 + MOD(i * 7919, 100000)),
            FLOOR(1 + MOD(i * 7873, 100000)),
            DATE_ADD('2023-01-01', INTERVAL MOD(i, 700) DAY),
            MOD(i, 5) + 1,
            ROUND(50 + MOD(i, 450), 2)
        );
        
        SET i = i + 1;
        
        IF i % 10000 = 0 THEN
            SELECT CONCAT('Orders: ', i, ' / 150000') AS progress;
        END IF;
    END WHILE;
END$$

DELIMITER ;

CALL fill_users_fast();

CALL fill_products_fast();

CALL fill_orders_fast();


SELECT 'users' AS table_name, COUNT(*) AS cnt FROM users
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'orders', COUNT(*) FROM orders;
