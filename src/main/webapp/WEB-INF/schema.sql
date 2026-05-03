-- Online Food Ordering System Database Schema
-- Run this in MySQL to create all tables

-- Drop existing tables if they exist (in reverse order)
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS menu_items;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS restaurants;
DROP TABLE IF EXISTS users;

-- Users table
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    role ENUM('customer', 'vendor', 'admin') DEFAULT 'customer',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    status ENUM('active', 'blocked') DEFAULT 'active'
);

-- Restaurants table
CREATE TABLE restaurants (
    id INT PRIMARY KEY AUTO_INCREMENT,
    vendor_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    image_url VARCHAR(255),
    address TEXT,
    phone VARCHAR(20),
    rating DECIMAL(3,2) DEFAULT 0,
    rating_count INT DEFAULT 0,
    delivery_fee DECIMAL(6,2) DEFAULT 2.99,
    delivery_time VARCHAR(20) DEFAULT '30-45 min',
    status ENUM('pending', 'approved', 'rejected') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (vendor_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Categories table
CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    icon VARCHAR(20),
    display_order INT DEFAULT 0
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
    id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_id INT NOT NULL,
    category_id INT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    image_url VARCHAR(255),
    is_available BOOLEAN DEFAULT TRUE,
    is_featured BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);

-- Orders table
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_number VARCHAR(20) UNIQUE NOT NULL,
    customer_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    delivery_fee DECIMAL(6,2) DEFAULT 2.99,
    tax DECIMAL(10,2) DEFAULT 0,
    total_amount DECIMAL(10,2) NOT NULL,
    status ENUM('pending', 'confirmed', 'preparing', 'out_for_delivery', 'delivered', 'cancelled') DEFAULT 'pending',
    delivery_name VARCHAR(100),
    delivery_phone VARCHAR(20),
    delivery_address TEXT,
    payment_method ENUM('cash', 'card') DEFAULT 'cash',
    payment_status ENUM('pending', 'paid', 'failed') DEFAULT 'pending',
    notes TEXT,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(id) ON DELETE CASCADE
);

-- Order Items table
CREATE TABLE order_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    menu_item_id INT NOT NULL,
    menu_item_name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (menu_item_id) REFERENCES menu_items(id) ON DELETE SET NULL
);

-- Reviews table
CREATE TABLE reviews (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    customer_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (customer_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(id) ON DELETE CASCADE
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