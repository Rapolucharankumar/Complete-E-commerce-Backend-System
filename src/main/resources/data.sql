INSERT INTO roles(name) VALUES('ROLE_USER') ON CONFLICT (name) DO NOTHING;
INSERT INTO roles(name) VALUES('ROLE_ADMIN') ON CONFLICT (name) DO NOTHING;

-- Initial Categories
INSERT INTO categories(name, description, created_at, updated_at) 
VALUES('Electronics', 'Gadgets and devices', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP) ON CONFLICT (name) DO NOTHING;
INSERT INTO categories(name, description, created_at, updated_at) 
VALUES('Clothing', 'Apparel and fashion', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP) ON CONFLICT (name) DO NOTHING;

-- Initial Products (Assuming category IDs 1 and 2 exist)
INSERT INTO products(name, description, price, stock_quantity, category_id, created_at, updated_at)
VALUES('Laptop', 'High performance laptop', 999.99, 50, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO products(name, description, price, stock_quantity, category_id, created_at, updated_at)
VALUES('Smartphone', 'Latest flagship phone', 699.99, 100, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO products(name, description, price, stock_quantity, category_id, created_at, updated_at)
VALUES('T-Shirt', 'Comfortable cotton t-shirt', 19.99, 200, 2, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
