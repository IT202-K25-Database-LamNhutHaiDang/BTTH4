CREATE DATABASE cinema_management;
USE cinema_management;

CREATE TABLE movies (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255),
    duration INT,
    age_limit INT,
    genre VARCHAR(100)
);

CREATE TABLE rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_name VARCHAR(100),
    status VARCHAR(50)
);

CREATE TABLE schedules (
    schedule_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT,
    room_id INT,
    show_time DATETIME,
    ticket_price DECIMAL(10,2),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255),
    phone VARCHAR(20),
    email VARCHAR(255)
);

CREATE TABLE tickets (
    ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    schedule_id INT,
    seat_number VARCHAR(20),
    booking_date DATETIME,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (schedule_id) REFERENCES schedules(schedule_id)
);

INSERT INTO movies (title, duration, age_limit, genre) VALUES
('Avengers Endgame', 181, 13, 'Action'),
('Doraemon Movie', 100, 0, 'Animation'),
('John Wick 4', 169, 18, 'Action'),
('Your Name', 106, 13, 'Romance'),
('Deadpool', 108, 18, 'Comedy'),
('The Batman', 176, 16, 'Action');

INSERT INTO rooms (room_name, status) VALUES
('Room 1', 'Available'),
('Room 2', 'Available'),
('Room 3', 'Maintenance');

INSERT INTO schedules (movie_id, room_id, show_time, ticket_price) VALUES
(1, 1, '2026-05-05 18:00:00', 120000),
(2, 2, '2026-05-06 14:00:00', 90000),
(3, 1, '2026-05-10 20:00:00', 150000),
(4, 2, '2026-05-12 16:00:00', 85000),
(5, 1, '2026-05-15 21:00:00', 130000),
(6, 2, '2026-06-01 19:00:00', 110000);

INSERT INTO customers (full_name, phone, email) VALUES
('Nguyen Van A', '0901111111', 'a@gmail.com'),
('Tran Thi B', '0902222222', 'b@gmail.com'),
('Le Van C', '0903333333', 'c@gmail.com'),
('Pham Thi D', '0904444444', 'd@gmail.com');

INSERT INTO tickets (customer_id, schedule_id, seat_number, booking_date) VALUES
(1, 2, 'A1', '2026-05-01 10:00:00'),
(2, 2, 'A2', '2026-05-02 11:30:00'),
(3, 1, 'B1', '2026-05-01 09:15:00'),
(4, 2, 'A3', '2026-05-03 15:45:00'),
(1, 5, 'C1', '2026-05-02 20:00:00');

SELECT *
FROM movies
WHERE duration BETWEEN 90 AND 120;

SELECT 
    tickets.ticket_id,
    customers.full_name,
    tickets.seat_number,
    tickets.booking_date
FROM tickets
JOIN customers 
ON tickets.customer_id = customers.customer_id
WHERE tickets.schedule_id = 2
ORDER BY tickets.booking_date DESC;

SELECT *
FROM movies
WHERE age_limit = 18
OR duration > 150;

SELECT *
FROM schedules
WHERE ticket_price > 100000
AND MONTH(show_time) = MONTH(CURRENT_DATE)
AND YEAR(show_time) = YEAR(CURRENT_DATE);