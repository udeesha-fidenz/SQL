-- Customers
INSERT INTO customers (first_name, last_name, email) VALUES
('John', 'Doe', 'john.doe@example.com'),
('Jane', 'Smith', 'jane.smith@example.com');

-- Authors
INSERT INTO authors (name, bio) VALUES
('J.K. Rowling', 'Author of Harry Potter series'),
('George R.R. Martin', 'Author of A Song of Ice and Fire');

-- Categories
INSERT INTO categories (name) VALUES
('Fantasy'),
('Science Fiction'),
('Non-Fiction');

-- Books
INSERT INTO books (title, author_id, category_id, price, stock) VALUES
('Harry Potter and the Sorcerer''s Stone', 1, 1, 15.99, 50),
('A Game of Thrones', 2, 1, 20.00, 30);

-- Orders
INSERT INTO orders (customer_id, status) VALUES
(1, 'pending'),
(2, 'completed');

-- Order Details
INSERT INTO order_details (order_id, book_id, quantity, price) VALUES
(1, 1, 2, 15.99),
(2, 2, 1, 20.00);
