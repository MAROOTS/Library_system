-- Create Database
CREATE DATABASE library_db;
USE library_db;

-- ==============================
-- Tables
-- ==============================

-- Members Table
CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    joined_date DATE NOT NULL,
    membership_status ENUM('Active','Inactive') DEFAULT 'Active'
);

-- Authors Table
CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    nationality VARCHAR(50)
);

-- Categories Table
CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

-- Books Table
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    published_year YEAR,
    available_copies INT DEFAULT 1,
    author_id INT NOT NULL,
    category_id INT,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id),
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

-- Loans Table
CREATE TABLE Loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    loan_date DATE NOT NULL,
    return_date DATE,
    status ENUM('Borrowed','Returned','Overdue') DEFAULT 'Borrowed',
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

-- ==============================
-- Sample Data
-- ==============================

-- Insert Members
INSERT INTO Members (full_name, email, phone, joined_date, membership_status) VALUES
('Alice Johnson', 'alice@example.com', '0712345678', '2023-05-10', 'Active'),
('Bob Smith', 'bob@example.com', '0723456789', '2023-06-15', 'Active'),
('Clara Davis', 'clara@example.com', '0734567890', '2023-07-20', 'Inactive');

-- Insert Authors
INSERT INTO Authors (name, nationality) VALUES
('George Orwell', 'British'),
('J.K. Rowling', 'British'),
('Chinua Achebe', 'Nigerian');

-- Insert Categories
INSERT INTO Categories (name) VALUES
('Fiction'),
('Fantasy'),
('African Literature');

-- Insert Books
INSERT INTO Books (title, published_year, available_copies, author_id, category_id) VALUES
('1984', 1949, 5, 1, 1),
('Harry Potter and the Philosopher''s Stone', 1997, 3, 2, 2),
('Things Fall Apart', 1958, 4, 3, 3);

-- Insert Loans
INSERT INTO Loans (book_id, member_id, loan_date, return_date, status) VALUES
(1, 1, '2023-09-01', '2023-09-15', 'Returned'),
(2, 2, '2023-09-10', NULL, 'Borrowed'),
(3, 1, '2023-09-12', NULL, 'Overdue');
