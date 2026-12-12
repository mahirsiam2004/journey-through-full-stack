-- 13-4: Integer and Boolean Data Types

CREATE TABLE products (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  price_in_cents INT,
  quantity SMALLINT,
  is_available BOOLEAN DEFAULT TRUE
);

INSERT INTO products (name, price_in_cents, quantity, is_available)
VALUES ('Keyboard', 2500, 10, TRUE);

SELECT * FROM products;
