-- Q1: Last booked room
SELECT * FROM bookings
ORDER BY booking_date DESC
LIMIT 1;

-- Q2: Billing in Nov 2021
SELECT b.booking_id,
       SUM(bc.quantity * i.rate) AS total_bill
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE MONTH(b.booking_date) = 11 AND YEAR(b.booking_date) = 2021
GROUP BY b.booking_id;

-- Q3: Bills > 1000
SELECT b.booking_id,
       SUM(bc.quantity * i.rate) AS total_bill
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
GROUP BY b.booking_id
HAVING total_bill > 1000;

-- Q4: Most ordered item
SELECT i.item_name, SUM(bc.quantity) AS total_qty
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
GROUP BY i.item_name
ORDER BY total_qty DESC;

-- Q5: 2nd highest bill
SELECT * FROM (
    SELECT b.booking_id,
           SUM(bc.quantity * i.rate) AS total_bill,
           DENSE_RANK() OVER (ORDER BY SUM(bc.quantity * i.rate) DESC) AS rnk
    FROM bookings b
    JOIN booking_commercials bc ON b.booking_id = bc.booking_id
    JOIN items i ON bc.item_id = i.item_id
    GROUP BY b.booking_id
) t
WHERE rnk = 2;