-- Sample Data for Smart Grocery Price Comparator
-- This script inserts sample stores, products, and prices for testing

USE grocery_comparator;

-- Insert sample stores
INSERT INTO stores (name, location, description) VALUES
('Walmart', '123 Main Street, Downtown', 'Large retail chain with competitive prices'),
('Target', '456 Oak Avenue, Midtown', 'Department store with grocery section'),
('Kroger', '789 Pine Road, Suburbs', 'Traditional grocery store chain'),
('Whole Foods', '321 Elm Street, Uptown', 'Organic and natural foods store'),
('Safeway', '654 Maple Drive, Westside', 'Full-service grocery store');

-- Insert sample products
INSERT INTO products (name, category, description, unit) VALUES
('Bananas', 'Fruits', 'Fresh yellow bananas', 'lb'),
('Milk', 'Dairy', 'Whole milk, 1 gallon', 'gallon'),
('Bread', 'Bakery', 'White sandwich bread', 'loaf'),
('Eggs', 'Dairy', 'Large white eggs', 'dozen'),
('Chicken Breast', 'Meat', 'Boneless skinless chicken breast', 'lb'),
('Rice', 'Grains', 'Long grain white rice', 'lb'),
('Apples', 'Fruits', 'Red delicious apples', 'lb'),
('Potatoes', 'Vegetables', 'Russet potatoes', 'lb'),
('Onions', 'Vegetables', 'Yellow onions', 'lb'),
('Cheese', 'Dairy', 'Cheddar cheese block', 'lb'),
('Tomatoes', 'Vegetables', 'Fresh red tomatoes', 'lb'),
('Orange Juice', 'Beverages', '100% pure orange juice', '64oz'),
('Cereal', 'Breakfast', 'Corn flakes cereal', 'box'),
('Yogurt', 'Dairy', 'Greek yogurt, plain', '32oz'),
('Pasta', 'Grains', 'Spaghetti pasta', 'lb');

-- Insert sample store prices
-- Walmart prices
INSERT INTO store_prices (store_id, product_id, price) VALUES
(1, 1, 0.58), -- Bananas
(1, 2, 3.47), -- Milk
(1, 3, 1.28), -- Bread
(1, 4, 2.18), -- Eggs
(1, 5, 3.98), -- Chicken Breast
(1, 6, 1.28), -- Rice
(1, 7, 1.48), -- Apples
(1, 8, 0.98), -- Potatoes
(1, 9, 0.88), -- Onions
(1, 10, 4.98), -- Cheese
(1, 11, 1.98), -- Tomatoes
(1, 12, 3.48), -- Orange Juice
(1, 13, 2.98), -- Cereal
(1, 14, 4.98), -- Yogurt
(1, 15, 1.18); -- Pasta

-- Target prices
INSERT INTO store_prices (store_id, product_id, price) VALUES
(2, 1, 0.68), -- Bananas
(2, 2, 3.79), -- Milk
(2, 3, 1.48), -- Bread
(2, 4, 2.48), -- Eggs
(2, 5, 4.28), -- Chicken Breast
(2, 6, 1.48), -- Rice
(2, 7, 1.68), -- Apples
(2, 8, 1.18), -- Potatoes
(2, 9, 1.08), -- Onions
(2, 10, 5.48), -- Cheese
(2, 11, 2.28), -- Tomatoes
(2, 12, 3.98), -- Orange Juice
(2, 13, 3.48), -- Cereal
(2, 14, 5.48), -- Yogurt
(2, 15, 1.38); -- Pasta

-- Kroger prices
INSERT INTO store_prices (store_id, product_id, price) VALUES
(3, 1, 0.62), -- Bananas
(3, 2, 3.59), -- Milk
(3, 3, 1.38), -- Bread
(3, 4, 2.28), -- Eggs
(3, 5, 4.18), -- Chicken Breast
(3, 6, 1.38), -- Rice
(3, 7, 1.58), -- Apples
(3, 8, 1.08), -- Potatoes
(3, 9, 0.98), -- Onions
(3, 10, 5.28), -- Cheese
(3, 11, 2.18), -- Tomatoes
(3, 12, 3.78), -- Orange Juice
(3, 13, 3.28), -- Cereal
(3, 14, 5.28), -- Yogurt
(3, 15, 1.28); -- Pasta

-- Whole Foods prices (typically higher)
INSERT INTO store_prices (store_id, product_id, price) VALUES
(4, 1, 0.98), -- Bananas
(4, 2, 4.99), -- Milk
(4, 3, 2.99), -- Bread
(4, 4, 3.99), -- Eggs
(4, 5, 6.99), -- Chicken Breast
(4, 6, 2.99), -- Rice
(4, 7, 2.99), -- Apples
(4, 8, 1.99), -- Potatoes
(4, 9, 1.99), -- Onions
(4, 10, 7.99), -- Cheese
(4, 11, 3.99), -- Tomatoes
(4, 12, 5.99), -- Orange Juice
(4, 13, 4.99), -- Cereal
(4, 14, 7.99), -- Yogurt
(4, 15, 2.99); -- Pasta

-- Safeway prices
INSERT INTO store_prices (store_id, product_id, price) VALUES
(5, 1, 0.72), -- Bananas
(5, 2, 3.89), -- Milk
(5, 3, 1.58), -- Bread
(5, 4, 2.58), -- Eggs
(5, 5, 4.48), -- Chicken Breast
(5, 6, 1.58), -- Rice
(5, 7, 1.78), -- Apples
(5, 8, 1.28), -- Potatoes
(5, 9, 1.18), -- Onions
(5, 10, 5.68), -- Cheese
(5, 11, 2.38), -- Tomatoes
(5, 12, 4.18), -- Orange Juice
(5, 13, 3.68), -- Cereal
(5, 14, 5.68), -- Yogurt
(5, 15, 1.48); -- Pasta


