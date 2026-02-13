
-- =========================================
-- DATABASE: sportcar_rental
-- =========================================

DROP DATABASE IF EXISTS sportcar_rental;
CREATE DATABASE sportcar_rental;
USE sportcar_rental;

-- =========================================
-- TABLE 1: users
-- =========================================
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin','user') NOT NULL DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================================
-- TABLE 2: cars
-- =========================================
CREATE TABLE cars (
    car_id INT AUTO_INCREMENT PRIMARY KEY,
    car_name VARCHAR(150) NOT NULL,
    brand VARCHAR(100) NOT NULL,
    price_per_day DECIMAL(10,2) NOT NULL,
    status ENUM('available','borrowed') NOT NULL DEFAULT 'available',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================================
-- TABLE 3: borrowings
-- =========================================
CREATE TABLE borrowings (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    car_id INT NOT NULL,
    borrow_date DATETIME NOT NULL,
    return_date DATETIME NULL,
    status ENUM('borrowing','returned') NOT NULL DEFAULT 'borrowing',

    FOREIGN KEY (user_id) REFERENCES users(user_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    FOREIGN KEY (car_id) REFERENCES cars(car_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- =========================================
-- SAMPLE DATA
-- =========================================

-- Users
INSERT INTO users (username, password, role) VALUES
('admin', '1234', 'admin'),
('john', '1234', 'user'),
('mike', '1234', 'user');

-- Cars
INSERT INTO cars (car_name, brand, price_per_day, status) VALUES
('Ferrari 488', 'Ferrari', 50000.00, 'available'),
('Lamborghini Huracan', 'Lamborghini', 60000.00, 'available'),
('Porsche 911', 'Porsche', 40000.00, 'borrowed');

-- Borrowings
INSERT INTO borrowings (user_id, car_id, borrow_date, return_date, status) VALUES
(2, 3, NOW(), NULL, 'borrowing');
