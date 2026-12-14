 MySQL Trigger Practice

-- 1. Book Shop - Stock kam karne wala Trigger
CREATE DATABASE book_shop;
USE book_shop;

CREATE TABLE books (
  id INT PRIMARY KEY,
  name VARCHAR(50),
  stock INT
);

CREATE TABLE sales (
  id INT PRIMARY KEY,
  book_id INT,
  qty INT
);

INSERT INTO books VALUES (1, 'Maths Book', 10);
INSERT INTO books VALUES (2, 'English Book', 20);

DELIMITER //
CREATE TRIGGER reduce_stock
AFTER INSERT ON sales
FOR EACH ROW
BEGIN
  UPDATE books SET stock = stock - NEW.qty WHERE id = NEW.book_id;
END //
DELIMITER ;

INSERT INTO sales VALUES (1, 1, 2); -- Maths Book 10 se 8

-- 2. Cinema - Seats kam karne wala Trigger
CREATE DATABASE cinema;
USE cinema;

CREATE TABLE movies (
  id INT PRIMARY KEY,
  name VARCHAR(50),
  seats INT
);

CREATE TABLE bookings (
  id INT PRIMARY KEY,
  movie_id INT,
  seats_booked INT
);

INSERT INTO movies VALUES (1, 'Pushpa 3', 100);
INSERT INTO movies VALUES (2, 'Avengers', 50);

DELIMITER //
CREATE TRIGGER reduce_seats
AFTER INSERT ON bookings
FOR EACH ROW
BEGIN
  UPDATE movies SET seats = seats - NEW.seats_booked WHERE id = NEW.movie_id;
END //
DELIMITER ;

INSERT INTO bookings VALUES (1, 1, 10); -- Pushpa 100 se 90