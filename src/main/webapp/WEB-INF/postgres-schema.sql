-- Online Food Ordering System - PostgreSQL Schema
-- Run this on Render PostgreSQL database

-- Drop existing tables (in reverse order)
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS reviews CASCADE;
DROP TABLE IF EXISTS menu_items CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS restaurants CASCADE;
DROP TABLE IF EXISTS users CASCADE;

-- Users table
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    role VARCHAR(20) DEFAULT 'customer' CHECK (role IN ('customer', 'vendor', 'admin')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'blocked'))
);

-- Restaurants table
CREATE TABLE restaurants (
    id SERIAL PRIMARY KEY,
    vendor_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    image_url VARCHAR(255),
    address TEXT,
    phone VARCHAR(20),
    rating DECIMAL(3,2) DEFAULT 0,
    rating_count INTEGER DEFAULT 0,
    delivery_fee DECIMAL(6,2) DEFAULT 2.99,
    delivery_time VARCHAR(20) DEFAULT '30-45 min',
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'rejected')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Categories table
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    icon VARCHAR(20),
    display_order INTEGER DEFAULT 0
);

-- Insert default categories
INSERT INTO categories (name, icon, display_order) VALUES
('Popular', '⭐', 1),
('Pizza', '🍕', 2),
('Burgers', '🍔', 3),
('Asian', '🥡', 4),
('Mexican', '🌮', 5),
('Indian', '🍛', 6),
('Drinks', '🥤', 7),
('Desserts', '🍰', 8);

-- Menu Items table
CREATE TABLE menu_items (
    id SERIAL PRIMARY KEY,
    restaurant_id INTEGER NOT NULL REFERENCES restaurants(id) ON DELETE CASCADE,
    category_id INTEGER REFERENCES categories(id) ON DELETE SET NULL,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    image_url VARCHAR(255),
    is_available BOOLEAN DEFAULT TRUE,
    is_featured BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Orders table
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    order_number VARCHAR(20) UNIQUE NOT NULL,
    customer_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    restaurant_id INTEGER NOT NULL REFERENCES restaurants(id) ON DELETE CASCADE,
    subtotal DECIMAL(10,2) NOT NULL,
    delivery_fee DECIMAL(6,2) DEFAULT 2.99,
    tax DECIMAL(10,2) DEFAULT 0,
    total_amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending', 'confirmed', 'preparing', 'out_for_delivery', 'delivered', 'cancelled')),
    delivery_name VARCHAR(100),
    delivery_phone VARCHAR(20),
    delivery_address TEXT,
    payment_method VARCHAR(20) DEFAULT 'cash' CHECK (payment_method IN ('cash', 'card')),
    payment_status VARCHAR(20) DEFAULT 'pending' CHECK (payment_status IN ('pending', 'paid', 'failed')),
    notes TEXT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Order Items table
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    menu_item_id INTEGER REFERENCES menu_items(id) ON DELETE SET NULL,
    menu_item_name VARCHAR(100) NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL
);

-- Reviews table
CREATE TABLE reviews (
    id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    customer_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    restaurant_id INTEGER NOT NULL REFERENCES restaurants(id) ON DELETE CASCADE,
    rating INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Sample data for testing
INSERT INTO users (full_name, email, password, role, status) VALUES
('Admin User', 'admin@foodorder.com', 'admin123', 'admin', 'active'),
('John Vendor', 'vendor@foodorder.com', 'vendor123', 'vendor', 'active'),
('John Customer', 'john@example.com', 'password123', 'customer', 'active');

INSERT INTO restaurants (vendor_id, name, description, image_url, address, phone, status) VALUES
(2, 'Pizza Palace', 'Best pizza in town', 'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400', '123 Main St', '555-0101', 'approved'),
(2, 'Burger Bistro', 'Gourmet burgers', 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400', '456 Oak Ave', '555-0102', 'approved'),
(2, 'Asian Express', 'Authentic Asian cuisine', 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=400', '789 Elm St', '555-0103', 'approved');

INSERT INTO menu_items (restaurant_id, category_id, name, description, price, is_featured) VALUES
(1, 2, 'Margherita Pizza', 'Fresh tomatoes, mozzarella, basil', 14.99, TRUE),
(1, 2, 'Pepperoni Pizza', 'Classic pepperoni with extra cheese', 16.99, TRUE),
(1, 2, 'Veggie Pizza', 'Loaded with fresh vegetables', 13.99, FALSE),
(2, 3, 'Classic Burger', 'Beef patty with lettuce, tomato, onion', 12.99, TRUE),
(2, 3, 'Cheese Burger', 'Classic with melted cheddar', 14.99, TRUE),
(2, 3, 'Bacon Burger', 'Crispy bacon strips', 15.99, FALSE),
(3, 4, 'Chicken Fried Rice', 'Wok-tossed rice with chicken', 11.99, TRUE),
(3, 4, 'Pad Thai', 'Traditional Thai noodles', 12.99, TRUE);

-- Create indexes for better performance
CREATE INDEX idx_restaurants_vendor ON restaurants(vendor_id);
CREATE INDEX idx_restaurants_status ON restaurants(status);
CREATE INDEX idx_menu_items_restaurant ON menu_items(restaurant_id);
CREATE INDEX idx_menu_items_category ON menu_items(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_restaurant ON orders(restaurant_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_order_items_order ON order_items(order_id);