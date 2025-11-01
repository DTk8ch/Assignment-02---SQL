USE shop_db;

CREATE INDEX idx_order_date     ON orders(order_date);
CREATE INDEX idx_user_product   ON orders(user_id, product_id);
CREATE INDEX idx_city           ON users(city);
CREATE INDEX idx_category_price ON products(category, price);
