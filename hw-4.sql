-- a) Назва схеми
CREATE SCHEMA LibraryManagement;

USE LibraryManagement;

-- b) Таблиця "authors":
CREATE TABLE authors (
author_id INT AUTO_INCREMENT PRIMARY KEY,
author_name VARCHAR(255) NOT NULL
);

-- c) Таблиця "genres":
CREATE TABLE genres (
genre_id INT AUTO_INCREMENT PRIMARY KEY,
genre_name VARCHAR(255) NOT NULL
);


-- d) Таблиця "books":
CREATE TABLE books (
book_id INT AUTO_INCREMENT PRIMARY KEY,
title VARCHAR(255) NOT NULL,
publication_year YEAR NOT NULL,
author_id INT NOT NULL,
genre_id INT NOT NULL,
FOREIGN KEY (author_id) REFERENCES authors(author_id),
FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

-- e) Таблиця "users":
CREATE TABLE users (
user_id INT AUTO_INCREMENT PRIMARY KEY,
username VARCHAR(255) NOT NULL,
email VARCHAR(255)
);

-- f) Таблиця "borrowed_books":
CREATE TABLE borrowed_books (
borrow_id INT AUTO_INCREMENT PRIMARY KEY,
book_id INT NOT NULL,
user_id INT NOT NULL,
borrow_date DATE NOT NULL,
return_date DATE NOT NULL,
FOREIGN KEY (book_id) REFERENCES books (book_id),
FOREIGN KEY (user_id) REFERENCES users (user_id)
);


INSERT INTO authors (author_name) VALUES
('Тарас Шевченко'),
('Леся Українка'),
('Іван Франко');

INSERT INTO genres (genre_name) VALUES
('Поезія'),
('Драма'),
('Проза');

ALTER TABLE books
MODIFY COLUMN publication_year SMALLINT NOT NULL;

INSERT INTO books (title, publication_year, author_id, genre_id) VALUES
('Кобзар', 1840, 1, 1),
('Лісова пісня', 1911, 2, 2),
('Захар Беркут', 1883, 3, 3);

INSERT INTO users (username, email) VALUES
('andrii', 'andrii@example.com'),
('olena',  'olena@example.com'),
('maksym', 'maksym@example.com');


INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES
(1, 1, '2026-02-01', '2026-02-10'),
(2, 2, '2026-02-05', '2026-02-15'),
(3, 3, '2026-02-07', '2026-02-20');

-- 3
USE mydb;

SELECT *
FROM order_details od 
INNER JOIN orders o ON o.id = od.order_id
INNER JOIN customers cust ON cust.id = o.customer_id
INNER JOIN products p ON p.id = od.product_id
INNER JOIN categories cat ON cat.id = p.category_id
INNER JOIN employees e ON e.employee_id = o.employee_id
INNER JOIN shippers sh ON sh.id = o.shipper_id
INNER JOIN suppliers sup ON sup.id = p.supplier_id;

-- 4.1 Визначте, скільки рядків ви отримали (за допомогою оператора COUNT)
SELECT COUNT(*) AS rows_cnt
FROM order_details od 
INNER JOIN orders o ON o.id = od.order_id
INNER JOIN customers cust ON cust.id = o.customer_id
INNER JOIN products p ON p.id = od.product_id
INNER JOIN categories cat ON cat.id = p.category_id
INNER JOIN employees e ON e.employee_id = o.employee_id
INNER JOIN shippers sh ON sh.id = o.shipper_id
INNER JOIN suppliers sup ON sup.id = p.supplier_id;


-- 4.2 
SELECT COUNT(*) AS rows_cnt_left
FROM order_details od 
INNER JOIN orders o ON o.id = od.order_id
LEFT JOIN customers cust ON cust.id = o.customer_id
INNER JOIN products p ON p.id = od.product_id
INNER JOIN categories cat ON cat.id = p.category_id
LEFT JOIN employees e ON e.employee_id = o.employee_id
INNER JOIN shippers sh ON sh.id = o.shipper_id
INNER JOIN suppliers sup ON sup.id = p.supplier_id;

-- 4.3
SELECT *
FROM order_details od 
INNER JOIN orders o ON o.id = od.order_id
INNER JOIN customers cust ON cust.id = o.customer_id
INNER JOIN products p ON p.id = od.product_id
INNER JOIN categories cat ON cat.id = p.category_id
INNER JOIN employees e ON e.employee_id = o.employee_id
INNER JOIN shippers sh ON sh.id = o.shipper_id
INNER JOIN suppliers sup ON sup.id = p.supplier_id
WHERE o.employee_id > 3 AND o.employee_id <=10;

SELECT COUNT(*) AS rows_cnt
FROM order_details od 
INNER JOIN orders o ON o.id = od.order_id
INNER JOIN customers cust ON cust.id = o.customer_id
INNER JOIN products p ON p.id = od.product_id
INNER JOIN categories cat ON cat.id = p.category_id
INNER JOIN employees e ON e.employee_id = o.employee_id
INNER JOIN shippers sh ON sh.id = o.shipper_id
INNER JOIN suppliers sup ON sup.id = p.supplier_id;

-- 4.4
SELECT 
cat.name AS category_name, 
COUNT(*) AS rows_in_group, 
AVG(od.quantity) AS avg_quantity
FROM order_details od
INNER JOIN orders o ON o.id = od.order_id
INNER JOIN products p ON p.id = od.product_id
INNER JOIN categories cat ON cat.id = p.category_id
INNER JOIN employees e ON e.employee_id = o.employee_id
WHERE o.employee_id > 3 AND o.employee_id <= 10
GROUP BY cat.name;

-- 4.5
SELECT 
cat.name AS category_name, 
COUNT(*) AS rows_in_group, 
AVG(od.quantity) AS avg_quantity
FROM order_details od
INNER JOIN orders o ON o.id = od.order_id
INNER JOIN products p ON p.id = od.product_id
INNER JOIN categories cat ON cat.id = p.category_id
INNER JOIN employees e ON e.employee_id = o.employee_id
WHERE o.employee_id > 3 AND o.employee_id <= 10
GROUP BY cat.name
HAVING AVG(od.quantity) > 21;

-- 4.6
SELECT 
cat.name AS category_name, 
COUNT(*) AS rows_in_group, 
AVG(od.quantity) AS avg_quantity
FROM order_details od
INNER JOIN orders o ON o.id = od.order_id
INNER JOIN products p ON p.id = od.product_id
INNER JOIN categories cat ON cat.id = p.category_id
INNER JOIN employees e ON e.employee_id = o.employee_id
WHERE o.employee_id > 3 AND o.employee_id <= 10
GROUP BY cat.name
HAVING AVG(od.quantity) > 21
ORDER BY rows_in_group DESC;

-- 4.7
SELECT 
cat.name AS category_name, 
COUNT(*) AS rows_in_group, 
AVG(od.quantity) AS avg_quantity
FROM order_details od
INNER JOIN orders o ON o.id = od.order_id
INNER JOIN products p ON p.id = od.product_id
INNER JOIN categories cat ON cat.id = p.category_id
INNER JOIN employees e ON e.employee_id = o.employee_id
WHERE o.employee_id > 3 AND o.employee_id <= 10
GROUP BY cat.name
HAVING AVG(od.quantity) > 21
ORDER BY rows_in_group DESC
LIMIT 4 OFFSET 1;