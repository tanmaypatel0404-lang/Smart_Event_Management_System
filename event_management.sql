create database smart_event_management_system;
use smart_event_management_system;

-- create tables

create table venues (
    venue_id int primary key,
    venue_name varchar(100),
    location varchar(100),
    capacity int
);

create table organizers (
    organizer_id int primary key,
    organizer_name varchar(100),
    contact_email varchar(100),
    phone_number varchar(15)
);

create table events (
    event_id int primary key,
    event_name varchar(100),
    event_date date,
    venue_id int,
    organizer_id int,
    ticket_price decimal(10,2),
    total_seats int,
    available_seats int,
    foreign key (venue_id) references venues(venue_id),
    foreign key (organizer_id) references organizers(organizer_id)
);

create table attendees (
    attendee_id int primary key,
    name varchar(100),
    email varchar(100),
    phone_number varchar(15)
);

create table tickets (
    ticket_id int primary key,
    event_id int,
    attendee_id int,
    booking_date date,
    status varchar(20),
    foreign key (event_id) references events(event_id),
    foreign key (attendee_id) references attendees(attendee_id)
);

create table payments (
    payment_id int primary key,
    ticket_id int,
    amount_paid decimal(10,2),
    payment_status varchar(20),
    payment_date datetime,
    foreign key (ticket_id) references tickets(ticket_id)
);

-- insert sample records
-- run these insert queries only once.

insert into venues values
(1, 'city hall', 'ahmedabad', 500),
(2, 'green garden', 'surat', 300),
(3, 'riverside arena', 'vadodara', 800),
(4, 'community center', 'valsad', 200),
(5, 'grand auditorium', 'rajkot', 600);

insert into organizers values
(1, 'aarav events', 'aarav@gmail.com', '9876500001'),
(2, 'creative planners', 'creative@gmail.com', '9876500002'),
(3, 'event masters', 'masters@gmail.com', '9876500003'),
(4, 'star organization', null, '9876500004'),
(5, 'nextgen events', 'nextgen@gmail.com', '9876500005');

insert into events values
(1, 'music festival', '2026-12-20', 1, 1, 500, 500, 80),
(2, 'gaming tournament', '2026-12-25', 4, 2, 250, 200, 120),
(3, 'tech conference', '2027-01-15', 3, 3, 800, 800, 500),
(4, 'food carnival', '2027-02-10', 2, 4, 300, 300, 40),
(5, 'business summit', '2027-03-05', 5, 5, 1000, 600, 250);

insert into attendees values
(1, 'rohan patel', 'rohan@gmail.com', '9000000001'),
(2, 'priya shah', 'priya@gmail.com', '9000000002'),
(3, 'karan mehta', 'karan@gmail.com', '9000000003'),
(4, 'neha desai', null, '9000000004'),
(5, 'arjun joshi', 'arjun@gmail.com', '9000000005'),
(6, 'diya shah', 'diya@gmail.com', '9000000006'),
(7, 'meet patel', 'meet@gmail.com', '9000000007'),
(8, 'anaya trivedi', 'anaya@gmail.com', '9000000008');

insert into tickets values
(1, 1, 1, '2026-11-20', 'confirmed'),
(2, 1, 2, '2026-11-21', 'confirmed'),
(3, 2, 3, '2026-11-22', 'confirmed'),
(4, 2, 4, '2026-11-23', 'pending'),
(5, 3, 5, '2026-11-24', 'confirmed'),
(6, 4, 6, '2026-11-25', 'cancelled'),
(7, 5, 7, '2026-11-26', 'confirmed'),
(8, 5, 8, '2026-11-27', 'pending');

insert into payments values
(1, 1, 500, 'success', '2026-11-20 10:30:00'),
(2, 2, 500, 'success', '2026-11-21 11:15:00'),
(3, 3, 250, 'success', '2026-11-22 12:00:00'),
(4, 4, 250, 'pending', '2026-11-23 13:20:00'),
(5, 5, 800, 'success', '2026-11-24 14:10:00'),
(6, 6, 300, 'failed', '2026-11-25 15:45:00'),
(7, 7, 1000, 'success', '2026-11-26 16:30:00'),
(8, 8, 1000, 'pending', '2026-11-27 17:00:00');

-- view table data

show tables;

select * from venues;
select * from organizers;
select * from events;
select * from attendees;
select * from tickets;
select * from payments;

-- crud operations

-- create a new event
insert into events values
(6, 'sports day', '2027-04-15', 1, 1, 200, 100, 100);

-- view events
select * from events;

-- update event price
update events
set ticket_price = 550
where event_id = 1;
select * from events;

-- delete the practice event
delete from events
where event_id = 6;

-- search event by name
select * from events
where event_name = 'music festival';

-- 5. where, having and limit

-- events in ahmedabad
select * from events
where venue_id = 1;

-- first 5 events
select * from events
limit 5;

-- events with more than 1 ticket
select event_id, count(*) as total_tickets
from tickets
group by event_id
having count(*) > 1;

-- attendees who booked a ticket in the last 7 days
select * from tickets
where booking_date >= curdate() - interval 7 day;

-- 6. and, or and not

-- and
select * from events
where ticket_price > 200 and available_seats > 50;

-- or
select * from events
where venue_id = 1 or venue_id = 2;

-- not
select * from tickets
where not status = 'cancelled';

-- 7. order by and group by

-- sort events by date
select * from events
order by event_date asc;

-- count tickets for each event
select event_id, count(*) as total_tickets
from tickets
group by event_id;

-- 8. aggregate functions

select sum(amount_paid) as total_amount
from payments;

select avg(ticket_price) as average_price
from events;

select max(ticket_price) as highest_price
from events;

select min(ticket_price) as lowest_price
from events;

select count(*) as total_attendees
from attendees;

-- 9. primary key and foreign key

describe venues;
describe organizers;
describe events;
describe attendees;
describe tickets;
describe payments;

-- 10. joins

-- inner join
select events.event_name, venues.venue_name
from events
inner join venues
on events.venue_id = venues.venue_id;

-- left join
select attendees.name, tickets.ticket_id
from attendees
left join tickets
on attendees.attendee_id = tickets.attendee_id;

-- right join
select events.event_name, tickets.ticket_id
from tickets
right join events
on tickets.event_id = events.event_id;

-- full outer join
select events.event_name, tickets.ticket_id
from events
left join tickets
on events.event_id = tickets.event_id
union
select events.event_name, tickets.ticket_id
from events
right join tickets
on events.event_id = tickets.event_id;

-- 11. subqueries

-- events with ticket price above average
select * from events
where ticket_price > (
    select avg(ticket_price) from events
);

-- attendees who have booked tickets for more than one event
select * from attendees
where attendee_id in (
    select attendee_id
    from tickets
    group by attendee_id
    having count(distinct event_id) > 1
);

-- 12. date and time functions

select event_name, month(event_date) as event_month
from events;

select event_name, datediff(event_date, curdate()) as days_left
from events;

select payment_id, date_format(payment_date, '%y-%m-%d')
as payment_date
from payments;

-- 13. string functions

select upper(organizer_name) from organizers;

select trim(name) from attendees;

select ifnull(contact_email, 'not provided')
from organizers;

-- 14. window functions

-- rank events by ticket price
select event_name, ticket_price,
rank() over (order by ticket_price desc) as event_rank
from events;

-- running total of ticket prices
select event_name, ticket_price,
sum(ticket_price) over (order by event_date) as running_total
from events;

-- 15. case expressions

select event_name, available_seats,
case
    when available_seats < 50 then 'high demand'
    when available_seats <= 150 then 'moderate demand'
    else 'low demand'
end as event_status
from events;

select payment_id, payment_status,
case
    when payment_status = 'success' then 'successful'
    when payment_status = 'failed' then 'failed'
    else 'pending'
end as payment_result
from payments;