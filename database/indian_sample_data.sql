-- Sample Data for Smart Grocery Price Comparator - Indian Stores
-- This script inserts Indian grocery stores, products, and prices in INR

USE grocery_comparator;

-- Clear existing data
DELETE FROM store_prices;
DELETE FROM products;
DELETE FROM stores;

-- Insert Indian grocery stores
INSERT INTO stores (name, location, description) VALUES
('Big Bazaar', 'Phoenix Mall, Mumbai', 'India''s largest hypermarket chain with competitive prices'),
('Reliance Fresh', 'Select City Walk, Delhi', 'Modern grocery store with fresh produce and daily essentials'),
('DMart', 'Forum Mall, Bangalore', 'Value retail chain known for low prices and quality products'),
('More', 'Inorbit Mall, Hyderabad', 'Aditya Birla Group''s retail chain with wide product range'),
('Spencer''s', 'City Centre, Kolkata', 'Premium grocery store with organic and imported products'),
('Star Bazaar', 'Metro Walk, Pune', 'Tata Group''s hypermarket with competitive pricing'),
('HyperCity', 'Ambience Mall, Gurgaon', 'Large format store with extensive grocery selection');

-- Insert Indian grocery products with local names
INSERT INTO products (name, category, description, unit) VALUES
('Banana', 'Fruits', 'Fresh yellow bananas', 'kg'),
('Milk', 'Dairy', 'Fresh cow milk', 'liter'),
('Bread', 'Bakery', 'White sandwich bread', 'packet'),
('Eggs', 'Dairy', 'Farm fresh eggs', 'dozen'),
('Chicken', 'Meat', 'Fresh chicken pieces', 'kg'),
('Rice', 'Grains', 'Basmati rice', 'kg'),
('Apple', 'Fruits', 'Red delicious apples', 'kg'),
('Potato', 'Vegetables', 'Fresh potatoes', 'kg'),
('Onion', 'Vegetables', 'Fresh onions', 'kg'),
('Paneer', 'Dairy', 'Fresh cottage cheese', '250g'),
('Tomato', 'Vegetables', 'Fresh tomatoes', 'kg'),
('Coconut Oil', 'Cooking Oil', 'Pure coconut oil', '500ml'),
('Dal (Lentils)', 'Pulses', 'Yellow dal', 'kg'),
('Curd', 'Dairy', 'Fresh curd', '500g'),
('Atta (Wheat Flour)', 'Grains', 'Whole wheat flour', 'kg'),
('Ghee', 'Dairy', 'Pure cow ghee', '500g'),
('Turmeric Powder', 'Spices', 'Pure turmeric powder', '100g'),
('Cumin Seeds', 'Spices', 'Jeera seeds', '100g'),
('Coriander Powder', 'Spices', 'Dhaniya powder', '100g'),
('Green Chilies', 'Vegetables', 'Fresh green chilies', '100g');

-- Insert sample store prices in Indian Rupees
-- Big Bazaar prices (competitive)
INSERT INTO store_prices (store_id, product_id, price) VALUES
(1, 1, 45), -- Banana
(1, 2, 65), -- Milk
(1, 3, 35), -- Bread
(1, 4, 60), -- Eggs
(1, 5, 180), -- Chicken
(1, 6, 85), -- Rice
(1, 7, 120), -- Apple
(1, 8, 25), -- Potato
(1, 9, 30), -- Onion
(1, 10, 80), -- Paneer
(1, 11, 40), -- Tomato
(1, 12, 120), -- Coconut Oil
(1, 13, 95), -- Dal
(1, 14, 35), -- Curd
(1, 15, 45), -- Atta
(1, 16, 280), -- Ghee
(1, 17, 25), -- Turmeric Powder
(1, 18, 35), -- Cumin Seeds
(1, 19, 30), -- Coriander Powder
(1, 20, 20); -- Green Chilies

-- Reliance Fresh prices (slightly premium)
INSERT INTO store_prices (store_id, product_id, price) VALUES
(2, 1, 50), -- Banana
(2, 2, 70), -- Milk
(2, 3, 40), -- Bread
(2, 4, 65), -- Eggs
(2, 5, 195), -- Chicken
(2, 6, 95), -- Rice
(2, 7, 135), -- Apple
(2, 8, 28), -- Potato
(2, 9, 35), -- Onion
(2, 10, 90), -- Paneer
(2, 11, 45), -- Tomato
(2, 12, 135), -- Coconut Oil
(2, 13, 105), -- Dal
(2, 14, 40), -- Curd
(2, 15, 50), -- Atta
(2, 16, 300), -- Ghee
(2, 17, 30), -- Turmeric Powder
(2, 18, 40), -- Cumin Seeds
(2, 19, 35), -- Coriander Powder
(2, 20, 25); -- Green Chilies

-- DMart prices (value pricing)
INSERT INTO store_prices (store_id, product_id, price) VALUES
(3, 1, 42), -- Banana
(3, 2, 62), -- Milk
(3, 3, 32), -- Bread
(3, 4, 58), -- Eggs
(3, 5, 175), -- Chicken
(3, 6, 80), -- Rice
(3, 7, 115), -- Apple
(3, 8, 23), -- Potato
(3, 9, 28), -- Onion
(3, 10, 75), -- Paneer
(3, 11, 38), -- Tomato
(3, 12, 115), -- Coconut Oil
(3, 13, 90), -- Dal
(3, 14, 32), -- Curd
(3, 15, 42), -- Atta
(3, 16, 270), -- Ghee
(3, 17, 22), -- Turmeric Powder
(3, 18, 32), -- Cumin Seeds
(3, 19, 28), -- Coriander Powder
(3, 20, 18); -- Green Chilies

-- More prices (mid-range)
INSERT INTO store_prices (store_id, product_id, price) VALUES
(4, 1, 48), -- Banana
(4, 2, 68), -- Milk
(4, 3, 38), -- Bread
(4, 4, 63), -- Eggs
(4, 5, 185), -- Chicken
(4, 6, 90), -- Rice
(4, 7, 125), -- Apple
(4, 8, 26), -- Potato
(4, 9, 32), -- Onion
(4, 10, 85), -- Paneer
(4, 11, 42), -- Tomato
(4, 12, 125), -- Coconut Oil
(4, 13, 100), -- Dal
(4, 14, 38), -- Curd
(4, 15, 48), -- Atta
(4, 16, 290), -- Ghee
(4, 17, 28), -- Turmeric Powder
(4, 18, 38), -- Cumin Seeds
(4, 19, 32), -- Coriander Powder
(4, 20, 22); -- Green Chilies

-- Spencer's prices (premium)
INSERT INTO store_prices (store_id, product_id, price) VALUES
(5, 1, 55), -- Banana
(5, 2, 75), -- Milk
(5, 3, 45), -- Bread
(5, 4, 70), -- Eggs
(5, 5, 210), -- Chicken
(5, 6, 110), -- Rice
(5, 7, 150), -- Apple
(5, 8, 32), -- Potato
(5, 9, 40), -- Onion
(5, 10, 100), -- Paneer
(5, 11, 50), -- Tomato
(5, 12, 150), -- Coconut Oil
(5, 13, 120), -- Dal
(5, 14, 45), -- Curd
(5, 15, 55), -- Atta
(5, 16, 320), -- Ghee
(5, 17, 35), -- Turmeric Powder
(5, 18, 45), -- Cumin Seeds
(5, 19, 40), -- Coriander Powder
(5, 20, 30); -- Green Chilies

-- Star Bazaar prices (competitive)
INSERT INTO store_prices (store_id, product_id, price) VALUES
(6, 1, 46), -- Banana
(6, 2, 66), -- Milk
(6, 3, 36), -- Bread
(6, 4, 61), -- Eggs
(6, 5, 182), -- Chicken
(6, 6, 87), -- Rice
(6, 7, 122), -- Apple
(6, 8, 24), -- Potato
(6, 9, 29), -- Onion
(6, 10, 82), -- Paneer
(6, 11, 41), -- Tomato
(6, 12, 122), -- Coconut Oil
(6, 13, 97), -- Dal
(6, 14, 36), -- Curd
(6, 15, 46), -- Atta
(6, 16, 285), -- Ghee
(6, 17, 26), -- Turmeric Powder
(6, 18, 36), -- Cumin Seeds
(6, 19, 31), -- Coriander Powder
(6, 20, 21); -- Green Chilies

-- HyperCity prices (mid-premium)
INSERT INTO store_prices (store_id, product_id, price) VALUES
(7, 1, 52), -- Banana
(7, 2, 72), -- Milk
(7, 3, 42), -- Bread
(7, 4, 67), -- Eggs
(7, 5, 190), -- Chicken
(7, 6, 100), -- Rice
(7, 7, 140), -- Apple
(7, 8, 30), -- Potato
(7, 9, 37), -- Onion
(7, 10, 95), -- Paneer
(7, 11, 47), -- Tomato
(7, 12, 140), -- Coconut Oil
(7, 13, 110), -- Dal
(7, 14, 42), -- Curd
(7, 15, 52), -- Atta
(7, 16, 310), -- Ghee
(7, 17, 32), -- Turmeric Powder
(7, 18, 42), -- Cumin Seeds
(7, 19, 37), -- Coriander Powder
(7, 20, 27); -- Green Chilies


