CREATE DATABASE Smart_Event_Management_System;
USE Smart_Event_Management_System;

-- CREATE TABLES

CREATE TABLE IF NOT EXISTS Venues (
    venue_id INT PRIMARY KEY,
    venue_name VARCHAR(100),
    location VARCHAR(100),
    capacity INT
);

CREATE TABLE IF NOT EXISTS Organizers (
    organizer_id INT PRIMARY KEY,
    organizer_name VARCHAR(100),
    contact_email VARCHAR(100),
    phone_number VARCHAR(15)
);

CREATE TABLE IF NOT EXISTS Events (
    event_id INT PRIMARY KEY,
    event_name VARCHAR(100),
    event_date DATE,
    venue_id INT,
    organizer_id INT,
    ticket_price DECIMAL(10,2),
    total_seats INT,
    available_seats INT,
    FOREIGN KEY (venue_id) REFERENCES Venues(venue_id),
    FOREIGN KEY (organizer_id) REFERENCES Organizers(organizer_id)
);

CREATE TABLE IF NOT EXISTS Attendees (
    attendee_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone_number VARCHAR(15)
);

CREATE TABLE IF NOT EXISTS Tickets (
    ticket_id INT PRIMARY KEY,
    event_id INT,
    attendee_id INT,
    booking_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (event_id) REFERENCES Events(event_id),
    FOREIGN KEY (attendee_id) REFERENCES Attendees(attendee_id)
);

CREATE TABLE IF NOT EXISTS Payments (
    payment_id INT PRIMARY KEY,
    ticket_id INT,
    amount_paid DECIMAL(10,2),
    payment_status VARCHAR(20),
    payment_date DATETIME,
    FOREIGN KEY (ticket_id) REFERENCES Tickets(ticket_id)
);

-- INSERT SAMPLE RECORDS
-- Run these INSERT queries only once.


INSERT INTO Venues VALUES
(1, 'City Hall', 'Ahmedabad', 500),
(2, 'Green Garden', 'Surat', 300),
(3, 'Riverside Arena', 'Vadodara', 800),
(4, 'Community Center', 'Valsad', 200),
(5, 'Grand Auditorium', 'Rajkot', 600);

INSERT INTO Organizers VALUES
(1, 'Aarav Events', 'aarav@gmail.com', '9876500001'),
(2, 'Creative Planners', 'creative@gmail.com', '9876500002'),
(3, 'Event Masters', 'masters@gmail.com', '9876500003'),
(4, 'Star Organization', NULL, '9876500004'),
(5, 'NextGen Events', 'nextgen@gmail.com', '9876500005');

INSERT INTO Events VALUES
(1, 'Music Festival', '2026-12-20', 1, 1, 500, 500, 80),
(2, 'Gaming Tournament', '2026-12-25', 4, 2, 250, 200, 120),
(3, 'Tech Conference', '2027-01-15', 3, 3, 800, 800, 500),
(4, 'Food Carnival', '2027-02-10', 2, 4, 300, 300, 40),
(5, 'Business Summit', '2027-03-05', 5, 5, 1000, 600, 250);

INSERT INTO Attendees VALUES
(1, 'Rohan Patel', 'rohan@gmail.com', '9000000001'),
(2, 'Priya Shah', 'priya@gmail.com', '9000000002'),
(3, 'Karan Mehta', 'karan@gmail.com', '9000000003'),
(4, 'Neha Desai', NULL, '9000000004'),
(5, 'Arjun Joshi', 'arjun@gmail.com', '9000000005'),
(6, 'Diya Shah', 'diya@gmail.com', '9000000006'),
(7, 'Meet Patel', 'meet@gmail.com', '9000000007'),
(8, 'Anaya Trivedi', 'anaya@gmail.com', '9000000008');

INSERT INTO Tickets VALUES
(1, 1, 1, '2026-11-20', 'Confirmed'),
(2, 1, 2, '2026-11-21', 'Confirmed'),
(3, 2, 3, '2026-11-22', 'Confirmed'),
(4, 2, 4, '2026-11-23', 'Pending'),
(5, 3, 5, '2026-11-24', 'Confirmed'),
(6, 4, 6, '2026-11-25', 'Cancelled'),
(7, 5, 7, '2026-11-26', 'Confirmed'),
(8, 5, 8, '2026-11-27', 'Pending');

INSERT INTO Payments VALUES
(1, 1, 500, 'Success', '2026-11-20 10:30:00'),
(2, 2, 500, 'Success', '2026-11-21 11:15:00'),
(3, 3, 250, 'Success', '2026-11-22 12:00:00'),
(4, 4, 250, 'Pending', '2026-11-23 13:20:00'),
(5, 5, 800, 'Success', '2026-11-24 14:10:00'),
(6, 6, 300, 'Failed', '2026-11-25 15:45:00'),
(7, 7, 1000, 'Success', '2026-11-26 16:30:00'),
(8, 8, 1000, 'Pending', '2026-11-27 17:00:00');

-- VIEW TABLE DATA

SHOW TABLES;

SELECT * FROM Venues;
SELECT * FROM Organizers;
SELECT * FROM Events;
SELECT * FROM Attendees;
SELECT * FROM Tickets;
SELECT * FROM Payments;

-- CRUD OPERATIONS

-- CREATE a new event
INSERT INTO Events VALUES
(6, 'Sports Day', '2027-04-15', 1, 1, 200, 100, 100);

-- VIEW events
SELECT * FROM Events;

-- UPDATE event price
UPDATE Events
SET ticket_price = 550
WHERE event_id = 1;
SELECT * FROM Events;

-- DELETE the practice event
DELETE FROM Events
WHERE event_id = 6;

-- SEARCH event by name
SELECT * FROM Events
WHERE event_name = 'Music Festival';

-- 5. WHERE, HAVING AND LIMIT

-- Events in Ahmedabad
SELECT * FROM Events
WHERE venue_id = 1;

-- First 5 events
SELECT * FROM Events
LIMIT 5;

-- Events with more than 1 ticket
SELECT event_id, COUNT(*) AS total_tickets
FROM Tickets
GROUP BY event_id
HAVING COUNT(*) > 1;

-- Attendees who booked a ticket in the last 7 days
SELECT * FROM Tickets
WHERE booking_date >= CURDATE() - INTERVAL 7 DAY;

-- 6. AND, OR AND NOT

-- AND
SELECT * FROM Events
WHERE ticket_price > 200 AND available_seats > 50;

-- OR
SELECT * FROM Events
WHERE venue_id = 1 OR venue_id = 2;

-- NOT
SELECT * FROM Tickets
WHERE NOT status = 'Cancelled';

-- 7. ORDER BY AND GROUP BY

-- Sort events by date
SELECT * FROM Events
ORDER BY event_date ASC;

-- Count tickets for each event
SELECT event_id, COUNT(*) AS total_tickets
FROM Tickets
GROUP BY event_id;

-- 8. AGGREGATE FUNCTIONS

SELECT SUM(amount_paid) AS total_amount
FROM Payments;

SELECT AVG(ticket_price) AS average_price
FROM Events;

SELECT MAX(ticket_price) AS highest_price
FROM Events;

SELECT MIN(ticket_price) AS lowest_price
FROM Events;

SELECT COUNT(*) AS total_attendees
FROM Attendees;

-- 9. PRIMARY KEY AND FOREIGN KEY

DESCRIBE Venues;
DESCRIBE Organizers;
DESCRIBE Events;
DESCRIBE Attendees;
DESCRIBE Tickets;
DESCRIBE Payments;

-- 10. JOINS

-- INNER JOIN
SELECT Events.event_name, Venues.venue_name
FROM Events
INNER JOIN Venues
ON Events.venue_id = Venues.venue_id;

-- LEFT JOIN
SELECT Attendees.name, Tickets.ticket_id
FROM Attendees
LEFT JOIN Tickets
ON Attendees.attendee_id = Tickets.attendee_id;

-- RIGHT JOIN
SELECT Events.event_name, Tickets.ticket_id
FROM Tickets
RIGHT JOIN Events
ON Tickets.event_id = Events.event_id;

-- FULL OUTER JOIN
SELECT Events.event_name, Tickets.ticket_id
FROM Events
LEFT JOIN Tickets
ON Events.event_id = Tickets.event_id
UNION
SELECT Events.event_name, Tickets.ticket_id
FROM Events
RIGHT JOIN Tickets
ON Events.event_id = Tickets.event_id;

-- 11. SUBQUERIES

-- Events with ticket price above average
SELECT * FROM Events
WHERE ticket_price > (
    SELECT AVG(ticket_price) FROM Events
);

-- Attendees who have booked tickets for more than one event
SELECT * FROM Attendees
WHERE attendee_id IN (
    SELECT attendee_id
    FROM Tickets
    GROUP BY attendee_id
    HAVING COUNT(DISTINCT event_id) > 1
);

-- 12. DATE AND TIME FUNCTIONS

SELECT event_name, MONTH(event_date) AS event_month
FROM Events;

SELECT event_name, DATEDIFF(event_date, CURDATE()) AS days_left
FROM Events;

SELECT payment_id, DATE_FORMAT(payment_date, '%Y-%m-%d')
AS payment_date
FROM Payments;

-- 13. STRING FUNCTIONS

SELECT UPPER(organizer_name) FROM Organizers;

SELECT TRIM(name) FROM Attendees;

SELECT IFNULL(contact_email, 'Not Provided')
FROM Organizers;

-- 14. WINDOW FUNCTIONS

-- Rank events by ticket price
SELECT event_name, ticket_price,
RANK() OVER (ORDER BY ticket_price DESC) AS event_rank
FROM Events;

-- Running total of ticket prices
SELECT event_name, ticket_price,
SUM(ticket_price) OVER (ORDER BY event_date) AS running_total
FROM Events;

-- 15. CASE EXPRESSIONS

SELECT event_name, available_seats,
CASE
    WHEN available_seats < 50 THEN 'High Demand'
    WHEN available_seats <= 150 THEN 'Moderate Demand'
    ELSE 'Low Demand'
END AS event_status
FROM Events;

SELECT payment_id, payment_status,
CASE
    WHEN payment_status = 'Success' THEN 'Successful'
    WHEN payment_status = 'Failed' THEN 'Failed'
    ELSE 'Pending'
END AS payment_result
FROM Payments;
