USE shop_db;

EXPLAIN
WITH filtered_orders AS (
  SELECT id, user_id, product_id, total
  FROM orders
  WHERE order_date >= '2023-01-01' AND order_date < '2024-01-01'
)
SELECT
  u.name    AS user_name,
  u.city,
  p.category,
  COUNT(f.id)   AS order_count,
  SUM(f.total)  AS total_spent,
  AVG(p.price)  AS avg_product_price
FROM filtered_orders f
JOIN users u    ON u.id = f.user_id
JOIN products p ON p.id = f.product_id
WHERE p.category IN ('Electronics','Clothing','Books')
  AND u.city    IN ('Kyiv','Lviv','Odesa','Kharkiv','Dnipro')
GROUP BY u.name, u.city, p.category
HAVING SUM(f.total) > 200
ORDER BY total_spent DESC, u.name, u.city, p.category
LIMIT 20;

EXPLAIN ANALYZE
WITH filtered_orders AS (
  SELECT id, user_id, product_id, total
  FROM orders
  WHERE order_date >= '2023-01-01' AND order_date < '2024-01-01'
)
SELECT
  u.name    AS user_name,
  u.city,
  p.category,
  COUNT(f.id)   AS order_count,
  SUM(f.total)  AS total_spent,
  AVG(p.price)  AS avg_product_price
FROM filtered_orders f
JOIN users u    ON u.id = f.user_id
JOIN products p ON p.id = f.product_id
WHERE p.category IN ('Electronics','Clothing','Books')
  AND u.city    IN ('Kyiv','Lviv','Odesa','Kharkiv','Dnipro')
GROUP BY u.name, u.city, p.category
HAVING SUM(f.total) > 200
ORDER BY total_spent DESC, u.name, u.city, p.category
LIMIT 20;

WITH filtered_orders AS (
  SELECT id, user_id, product_id, total
  FROM orders
  WHERE order_date >= '2023-01-01' AND order_date < '2024-01-01'
)
SELECT
  u.name    AS user_name,
  u.city,
  p.category,
  COUNT(f.id)   AS order_count,
  SUM(f.total)  AS total_spent,
  AVG(p.price)  AS avg_product_price
FROM filtered_orders f
JOIN users u    ON u.id = f.user_id
JOIN products p ON p.id = f.product_id
WHERE p.category IN ('Electronics','Clothing','Books')
  AND u.city    IN ('Kyiv','Lviv','Odesa','Kharkiv','Dnipro')
GROUP BY u.name, u.city, p.category
HAVING SUM(f.total) > 200
ORDER BY total_spent DESC, u.name, u.city, p.category
LIMIT 20;
