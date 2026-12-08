# 🎉 Smart Event Management System

### A Database Management Project Using MySQL

<p align="center">
  <img src="https://img.shields.io/badge/MySQL-Database-blue?style=for-the-badge&logo=mysql&logoColor=white" />
  <img src="https://img.shields.io/badge/SQL-Queries-orange?style=for-the-badge&logo=databricks&logoColor=white" />
  <img src="https://img.shields.io/badge/Project-Beginner%20Friendly-green?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Status-Completed-success?style=for-the-badge" />
</p>

---

## 📌 About The Project

The **Smart Event Management System** is a MySQL-based database management project designed to organize and manage event-related information efficiently.

This project provides a structured database to manage venues, organizers, events, attendees, tickets, and payments.

It demonstrates the practical implementation of SQL concepts such as database creation, table creation, CRUD operations, filtering, sorting, aggregate functions, joins, subqueries, window functions, and more.

The main objective of this project is to understand how relational databases work and how SQL queries can be used to store, retrieve, update, delete, and analyze data.

---

## 🎯 Project Objectives

- Create a structured relational database.
- Manage event and venue information.
- Store organizer and attendee details.
- Maintain ticket booking records.
- Track payment information.
- Establish relationships between multiple tables.
- Perform CRUD operations using SQL.
- Retrieve meaningful information using queries.
- Practice SQL concepts with real-world examples.
- Understand database relationships and data analysis.

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Database Management |
| SQL | Query Language |
| MySQL Workbench | Writing and Executing Queries |
| Relational Database | Data Storage and Management |

---

## ✨ Key Features

### 🏢 1. Venue Management
- Store venue information.
- Maintain venue names and locations.
- Track venue seating capacity.
- Connect venues with scheduled events.

### 👨‍💼 2. Organizer Management
- Store organizer details.
- Maintain contact information.
- Manage organizer email addresses.
- Link organizers with their events.

### 🎪 3. Event Management
- Create new events.
- Store event dates and locations.
- Set ticket prices.
- Maintain total and available seats.
- Update and delete event records.

### 👥 4. Attendee Management
- Store attendee information.
- Maintain names and contact details.
- Track attendee ticket bookings.
- Connect attendees with their tickets.

### 🎟️ 5. Ticket Management
- Generate ticket records.
- Maintain booking dates.
- Track ticket status.
- Connect tickets with events and attendees.

### 💳 6. Payment Management
- Store payment details.
- Maintain payment amounts.
- Track payment status.
- Record payment dates and times.

---

## 🗄️ Database Information

**Database Name:**

`Smart_Event_Management_System`

**Total Tables:** 6

The database contains six interconnected tables.

| No. | Table Name | Description |
|---|---|---|
| 1 | Venues | Stores venue details |
| 2 | Organizers | Stores organizer information |
| 3 | Events | Stores event information |
| 4 | Attendees | Stores attendee details |
| 5 | Tickets | Stores ticket booking records |
| 6 | Payments | Stores payment information |

---

## 🏗️ Database Structure

### 1. Venues Table

Stores information about different event venues.

| Column | Data Type | Description |
|---|---|---|
| venue_id | INT | Primary Key |
| venue_name | VARCHAR(100) | Venue Name |
| location | VARCHAR(100) | Venue Location |
| capacity | INT | Maximum Capacity |

### 2. Organizers Table

Stores details of event organizers.

| Column | Data Type | Description |
|---|---|---|
| organizer_id | INT | Primary Key |
| organizer_name | VARCHAR(100) | Organizer Name |
| contact_email | VARCHAR(100) | Email Address |
| phone_number | VARCHAR(15) | Contact Number |

### 3. Events Table

Stores information about scheduled events.

| Column | Data Type | Description |
|---|---|---|
| event_id | INT | Primary Key |
| event_name | VARCHAR(100) | Event Name |
| event_date | DATE | Event Date |
| venue_id | INT | Foreign Key |
| organizer_id | INT | Foreign Key |
| ticket_price | DECIMAL(10,2) | Ticket Price |
| total_seats | INT | Total Seats |
| available_seats | INT | Available Seats |

### 4. Attendees Table

Stores information about people attending events.

| Column | Data Type | Description |
|---|---|---|
| attendee_id | INT | Primary Key |
| name | VARCHAR(100) | Attendee Name |
| email | VARCHAR(100) | Email Address |
| phone_number | VARCHAR(15) | Contact Number |

### 5. Tickets Table

Stores ticket booking information.

| Column | Data Type | Description |
|---|---|---|
| ticket_id | INT | Primary Key |
| event_id | INT | Foreign Key |
| attendee_id | INT | Foreign Key |
| booking_date | DATE | Booking Date |
| status | VARCHAR(20) | Ticket Status |

### 6. Payments Table

Stores payment-related information.

| Column | Data Type | Description |
|---|---|---|
| payment_id | INT | Primary Key |
| ticket_id | INT | Foreign Key |
| amount_paid | DECIMAL(10,2) | Amount Paid |
| payment_status | VARCHAR(20) | Payment Status |
| payment_date | DATETIME | Payment Date and Time |

---

## 🔗 Database Relationships

The project uses Primary Keys and Foreign Keys to establish relationships between tables.

**Relationships:**

- One Venue can host multiple Events.
- One Organizer can organize multiple Events.
- One Event can have multiple Tickets.
- One Attendee can book multiple Tickets.
- One Ticket can have associated Payment records.

### Relationship Overview

```text
Venues
   |
   | venue_id
   |
 Events
   |
   | event_id
   |
 Tickets -------- Attendees
   |                  |
   |                  |
   | ticket_id        | attendee_id
   |
 Payments

Organizers
   |
   | organizer_id
   |
 Events
```

---

## 📚 SQL Concepts Implemented

This project covers the following SQL concepts:

| No. | SQL Concept | Implementation |
|---|---|---|
| 1 | Database Creation | CREATE DATABASE |
| 2 | Database Selection | USE |
| 3 | Table Creation | CREATE TABLE |
| 4 | Primary Key | PRIMARY KEY |
| 5 | Foreign Key | FOREIGN KEY |
| 6 | Insert Records | INSERT INTO |
| 7 | Read Records | SELECT |
| 8 | Update Records | UPDATE |
| 9 | Delete Records | DELETE |
| 10 | Search Records | WHERE |
| 11 | Filtering | WHERE, AND, OR, NOT |
| 12 | Grouping | GROUP BY |
| 13 | Conditional Filtering | HAVING |
| 14 | Sorting | ORDER BY |
| 15 | Limiting Records | LIMIT |
| 16 | Aggregate Functions | SUM, AVG, MAX, MIN, COUNT |
| 17 | Joins | INNER, LEFT, RIGHT |
| 18 | Full Outer Join Simulation | LEFT JOIN + RIGHT JOIN + UNION |
| 19 | Subqueries | Nested SELECT |
| 20 | Date Functions | MONTH, DATEDIFF |
| 21 | String Functions | UPPER, TRIM |
| 22 | NULL Handling | IFNULL |
| 23 | Window Functions | RANK, SUM OVER |
| 24 | Conditional Expressions | CASE |

---

## ⚙️ Project Implementation

### 1. Database Creation

Created the database and selected it for further operations.

```sql
CREATE DATABASE Smart_Event_Management_System;

USE Smart_Event_Management_System;
```

### 2. Table Creation

Created six tables using the CREATE TABLE statement.

```sql
CREATE TABLE IF NOT EXISTS Venues (
    venue_id INT PRIMARY KEY,
    venue_name VARCHAR(100),
    location VARCHAR(100),
    capacity INT
);
```

Similar table structures were created for Organizers, Events, Attendees, Tickets, and Payments.

### 3. Inserting Sample Records

Used INSERT INTO statements to add sample data into all six tables.

The project includes sample records for:

- 5 Venues
- 5 Organizers
- 5 Events
- 8 Attendees
- 8 Tickets
- 8 Payments

### 4. Viewing Table Data

Used SELECT statements to retrieve records from database tables.

```sql
SELECT * FROM Venues;

SELECT * FROM Events;

SELECT * FROM Attendees;

SELECT * FROM Tickets;

SELECT * FROM Payments;
```

### 5. CRUD Operations

Implemented the four basic database operations.

**CREATE – Insert New Records**

```sql
INSERT INTO Events VALUES
(6, 'Sports Day', '2027-04-15',
1, 1, 200, 100, 100);
```

**READ – Retrieve Records**

```sql
SELECT * FROM Events;
```

**UPDATE – Modify Existing Records**

```sql
UPDATE Events
SET ticket_price = 550
WHERE event_id = 1;
```

**DELETE – Remove Records**

```sql
DELETE FROM Events
WHERE event_id = 6;
```

### 6. WHERE, HAVING AND LIMIT

Used filtering and grouping conditions to retrieve specific records.

```sql
SELECT * FROM Events
WHERE venue_id = 1;

SELECT * FROM Events
LIMIT 5;

SELECT event_id, COUNT(*) AS total_tickets
FROM Tickets
GROUP BY event_id
HAVING COUNT(*) > 1;
```

### 7. AND, OR AND NOT

Used logical operators to apply multiple conditions.

```sql
-- AND
SELECT * FROM Events
WHERE ticket_price > 200
AND available_seats > 50;

-- OR
SELECT * FROM Events
WHERE venue_id = 1
OR venue_id = 2;

-- NOT
SELECT * FROM Tickets
WHERE NOT status = 'Cancelled';
```

### 8. ORDER BY AND GROUP BY

Used sorting and grouping to organize database records.

```sql
SELECT * FROM Events
ORDER BY event_date ASC;
```

```sql
SELECT event_id, COUNT(*) AS total_tickets
FROM Tickets
GROUP BY event_id;
```

### 9. Aggregate Functions

Used aggregate functions to perform calculations.

| Function | Purpose |
|---|---|
| SUM() | Calculates total payment amount |
| AVG() | Calculates average ticket price |
| MAX() | Finds the highest ticket price |
| MIN() | Finds the lowest ticket price |
| COUNT() | Counts total attendees |

Example:

```sql
SELECT SUM(amount_paid) AS total_amount
FROM Payments;
```

```sql
SELECT AVG(ticket_price) AS average_price
FROM Events;
```

### 10. Primary Key and Foreign Key

Used Primary Keys to uniquely identify records and Foreign Keys to establish relationships between tables.

```sql
DESCRIBE Venues;

DESCRIBE Organizers;

DESCRIBE Events;

DESCRIBE Attendees;

DESCRIBE Tickets;

DESCRIBE Payments;
```

### 11. SQL Joins

Implemented different types of joins to retrieve related information from multiple tables.

**INNER JOIN**

Returns matching records from both tables.

```sql
SELECT Events.event_name,
       Venues.venue_name
FROM Events
INNER JOIN Venues
ON Events.venue_id = Venues.venue_id;
```

**LEFT JOIN**

Returns all records from the left table and matching records from the right table.

```sql
SELECT Attendees.name,
       Tickets.ticket_id
FROM Attendees
LEFT JOIN Tickets
ON Attendees.attendee_id = Tickets.attendee_id;
```

**RIGHT JOIN**

Returns all records from the right table and matching records from the left table.

```sql
SELECT Events.event_name,
       Tickets.ticket_id
FROM Tickets
RIGHT JOIN Events
ON Tickets.event_id = Events.event_id;
```

**FULL OUTER JOIN SIMULATION**

MySQL does not directly support FULL OUTER JOIN. Therefore, UNION is used with LEFT JOIN and RIGHT JOIN.

```sql
SELECT Events.event_name,
       Tickets.ticket_id
FROM Events
LEFT JOIN Tickets
ON Events.event_id = Tickets.event_id

UNION

SELECT Events.event_name,
       Tickets.ticket_id
FROM Events
RIGHT JOIN Tickets
ON Events.event_id = Tickets.event_id;
```

### 12. Subqueries

Used nested queries to retrieve records based on the results of another query.

**Events with ticket prices above average**

```sql
SELECT * FROM Events
WHERE ticket_price > (
    SELECT AVG(ticket_price)
    FROM Events
);
```

**Attendees who booked tickets for more than one event**

```sql
SELECT * FROM Attendees
WHERE attendee_id IN (
    SELECT attendee_id
    FROM Tickets
    GROUP BY attendee_id
    HAVING COUNT(DISTINCT event_id) > 1
);
```

### 13. Date and Time Functions

Used date functions to retrieve and calculate date-related information.

```sql
SELECT event_name,
       MONTH(event_date) AS event_month
FROM Events;
```

```sql
SELECT event_name,
       DATEDIFF(event_date, CURDATE()) AS days_left
FROM Events;
```

```sql
SELECT payment_id,
       DATE_FORMAT(payment_date, '%Y-%m-%d')
       AS payment_date
FROM Payments;
```

### 14. String Functions

Used string functions to format and manage text data.

```sql
SELECT UPPER(organizer_name)
FROM Organizers;
```

```sql
SELECT TRIM(name)
FROM Attendees;
```

```sql
SELECT IFNULL(contact_email, 'Not Provided')
FROM Organizers;
```

### 15. Window Functions

Used window functions to perform calculations across related rows without grouping the entire result.

**Ranking Events by Ticket Price**

```sql
SELECT event_name,
       ticket_price,
       RANK() OVER (
           ORDER BY ticket_price DESC
       ) AS event_rank
FROM Events;
```

**Running Total of Ticket Prices**

```sql
SELECT event_name,
       ticket_price,
       SUM(ticket_price) OVER (
           ORDER BY event_date
       ) AS running_total
FROM Events;
```

### 16. CASE Expressions

Used CASE expressions to apply conditional logic to database records.

**Event Demand Classification**

```sql
SELECT event_name,
       available_seats,
       CASE
           WHEN available_seats < 50
               THEN 'High Demand'
           WHEN available_seats <= 150
               THEN 'Moderate Demand'
           ELSE 'Low Demand'
       END AS event_status
FROM Events;
```

**Payment Status Classification**

```sql
SELECT payment_id,
       payment_status,
       CASE
           WHEN payment_status = 'Success'
               THEN 'Successful'
           WHEN payment_status = 'Failed'
               THEN 'Failed'
           ELSE 'Pending'
       END AS payment_result
FROM Payments;
```

---

## 🚀 How To Run This Project

Follow these simple steps to execute the project on your computer.

### Step 1: Install MySQL

Download and install MySQL Community Server.

https://dev.mysql.com/downloads/mysql/

### Step 2: Install MySQL Workbench

Download MySQL Workbench to write and execute SQL queries.

https://dev.mysql.com/downloads/workbench/

### Step 3: Clone This Repository

Open your terminal and execute:

```bash
git clone https://github.com/your-username/Smart-Event-Management-System.git
```

### Step 4: Open MySQL Workbench

- Open MySQL Workbench.
- Connect to your local MySQL Server.
- Open a new SQL Query tab.

### Step 5: Import SQL Code

- Open the downloaded SQL file.
- Copy the SQL queries.
- Paste them into MySQL Workbench.

### Step 6: Execute Queries

- Execute the complete script from top to bottom.
- Check whether the database and tables are created successfully.
- View the inserted sample records.

### Step 7: Verify Database

Run:

```sql
USE Smart_Event_Management_System;

SHOW TABLES;
```

Your database is now ready!

---

## 📂 Project Structure

```text
Smart-Event-Management-System/
│
├── Smart_Event_Management_System.sql
│
├── README.md
│
└── LICENSE
```

---

## 📊 Sample Data Overview

The project contains sample records to demonstrate database operations.

| Table | Sample Records |
|---|---:|
| Venues | 5 |
| Organizers | 5 |
| Events | 5 |
| Attendees | 8 |
| Tickets | 8 |
| Payments | 8 |
| **Total** | **39** |

---

## 💡 Real-World Applications

This project demonstrates database concepts that can be applied in:

- College and university event management.
- Corporate event planning.
- Music festivals and concerts.
- Sports tournaments.
- Gaming competitions.
- Business conferences.
- Food festivals.
- Ticket booking platforms.

---

## 🎓 Skills Gained

By developing this project, I gained practical knowledge of:

- MySQL Database Management.
- SQL Query Writing.
- Relational Database Design.
- Table Creation and Management.
- CRUD Operations.
- Data Filtering and Sorting.
- Aggregate Functions.
- SQL Joins.
- Subqueries.
- Primary and Foreign Keys.
- Date and String Functions.
- Window Functions.
- Conditional Expressions.
- Data Retrieval and Analysis.

--
<img width="450" height="185" alt="GROUP BY" src="https://github.com/user-attachments/assets/98678465-f2d3-49c3-b952-87e5458d2404" />
<img width="301" height="177" alt="FULL OUTER JOIN" src="https://github.com/user-attachments/assets/dd4a8187-80bb-431c-8392-c54382d01484" />
<img width="296" height="157" alt="DATE   TIME" src="https://github.com/user-attachments/assets/9c9c16e3-3790-4b09-a7ec-b09f4a23ec1a" />
<img width="330" height="158" alt="AVG" src="https://github.com/user-attachments/assets/3d5a5886-6314-491c-8ea2-26d901ac9bc9" />
<img width="609" height="129" alt="AND" src="https://github.com/user-attachments/assets/2b6d4287-0b48-4bc9-89d2-8d32b17d1c4c" />
<img width="607" height="152" alt="HAVING" src="https://github.com/user-attachments/assets/b33f2214-1370-4b9a-a315-c56c2d454e3d" />
<img width="556" height="188" alt="INNER JOIN" src="https://github.com/user-attachments/assets/282615cf-4ff7-4909-b878-a1610535ae9a" />
<img width="396" height="167" alt="LEFT JOIN" src="https://github.com/user-attachments/assets/d7a4d276-fa80-4739-b148-6b1bc6f83993" />
<img width="836" height="169" alt="LIMIT" src="https://github.com/user-attachments/assets/a7a12f81-3b73-4c28-857a-26eb1afcb011" />
<img width="702" height="185" alt="NOT" src="https://github.com/user-attachments/assets/20b7e77c-d664-475c-ba63-a8f931785975" />
<img width="670" height="142" alt="OR" src="https://github.com/user-attachments/assets/e7030404-8252-4c19-a8e8-036567462f00" />
<img width="429" height="161" alt="PAYMENT STATUS" src="https://github.com/user-attachments/assets/079b1fca-8834-41bc-b0e5-8a1a9acd2bf9" />
<img width="690" height="169" alt="ORDER BY" src="https://github.com/user-attachments/assets/bc8f2c46-c8d6-45c7-865e-260436c46cb9" />
<img width="398" height="144" alt="WINDOW FUNCTION" src="https://github.com/user-attachments/assets/730d781c-0677-41d2-b14e-615d1714d88b" />
<img width="715" height="153" alt="WHERE" src="https://github.com/user-attachments/assets/242a5b94-0251-4617-8c67-d09c0b536358" />
<img width="856" height="169" alt="UPDATE" src="https://github.com/user-attachments/assets/c19e29b4-6f04-49c8-92cf-e9e249208ca7" />
<img width="514" height="152" alt="TICKETS SALES" src="https://github.com/user-attachments/assets/83657bcb-0feb-4c17-bea9-ab5fa725eb0c" />
<img width="773" height="144" alt="SEARCH" src="https://github.com/user-attachments/assets/7f62f877-1a27-48b1-995b-94f76bbbf3fb" />
<img width="684" height="166" alt="READ" src="https://github.com/user-attachments/assets/65ba1676-29b3-41e8-acfa-1cffd5c1a059" />


<p align="center">
  **Made with ❤️ using MySQL**
  
  <br/>
  
  © 2026 Smart Event Management System
</p>
