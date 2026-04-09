CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    booking_date DATE,
    room_no INT
);

CREATE TABLE items (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(50),
    rate INT
);

CREATE TABLE booking_commercials (
    id INT PRIMARY KEY,
    booking_id INT,
    item_id INT,
    quantity INT
);

-- Sample Data
INSERT INTO users VALUES (1, 'Sanjay'), (2, 'Ravi');

INSERT INTO bookings VALUES
(1, 1, '2021-11-10', 101),
(2, 2, '2021-11-15', 102),
(3, 1, '2021-12-01', 103);

INSERT INTO items VALUES
(1, 'Food', 200),
(2, 'Laundry', 100);

INSERT INTO booking_commercials VALUES
(1, 1, 1, 3),
(2, 1, 2, 2),
(3, 2, 1, 5);