CREATE TABLE products (
                          product_id SERIAL PRIMARY KEY,
                          category_id INT NOT NULL,
                          price NUMERIC(12,2) NOT NULL CHECK (price >= 0),
                          stock_quantity INT NOT NULL CHECK (stock_quantity >= 0)
);

INSERT INTO products (category_id, price, stock_quantity)
VALUES
    (1, 500000, 20),
    (1, 1200000, 10),
    (1, 800000, 15),
    (2, 2500000, 5),
    (2, 1800000, 8),
    (3, 350000, 50);

CREATE INDEX idx_category_id ON products (category_id);
CLUSTER products USING idx_category_id;

EXPLAIN ANALYSE SELECT * FROM products WHERE category_id = 1
ORDER BY price DESC;