USE shop_db;

/* ❌ Non-optimized: YEAR() блокує індекс; FULL SCAN */

-- 1) План
EXPLAIN
SELECT 
    u.name AS user_name,
    u.city,
    p.category,
    COUNT(o.id) AS order_count,
    SUM(o.total) AS total_spent,
    AVG(p.price) AS avg_product_price
FROM orders o
JOIN users u     ON o.user_id = u.id
JOIN products p  ON o.product_id = p.id
WHERE YEAR(o.order_date) = 2023
  AND p.category IN ('Electronics','Clothing','Books')
  AND u.city IN ('Kyiv','Lviv','Odesa','Kharkiv','Dnipro')
GROUP BY u.name, u.city, p.category
HAVING SUM(o.total) > 200
ORDER BY total_spent DESC, u.name, u.city, p.category
LIMIT 20;

-- 2) План з фактичним часом
EXPLAIN ANALYZE
SELECT 
    u.name AS user_name,
    u.city,
    p.category,
    COUNT(o.id) AS order_count,
    SUM(o.total) AS total_spent,
    AVG(p.price) AS avg_product_price
FROM orders o
JOIN users u     ON o.user_id = u.id
JOIN products p  ON o.product_id = p.id
WHERE YEAR(o.order_date) = 2023
  AND p.category IN ('Electronics','Clothing','Books')
  AND u.city IN ('Kyiv','Lviv','Odesa','Kharkiv','Dnipro')
GROUP BY u.name, u.city, p.category
HAVING SUM(o.total) > 200
ORDER BY total_spent DESC, u.name, u.city, p.category
LIMIT 20;

-- 3) Реальний результат
SELECT 
    u.name AS user_name,
    u.city,
    p.category,
    COUNT(o.id) AS order_count,
    SUM(o.total) AS total_spent,
    AVG(p.price) AS avg_product_price
FROM orders o
JOIN users u     ON o.user_id = u.id
JOIN products p  ON o.product_id = p.id
WHERE YEAR(o.order_date) = 2023
  AND p.category IN ('Electronics','Clothing','Books')
  AND u.city IN ('Kyiv','Lviv','Odesa','Kharkiv','Dnipro')
GROUP BY u.name, u.city, p.category
HAVING SUM(o.total) > 200
ORDER BY total_spent DESC, u.name, u.city, p.category
LIMIT 20;
