/*
GYM BOOKING SYSTEM 
- This assigment focuses on making it easier for gyms to manage class bookings and membership ID's
in an organised and functional way. This database allows members information to be stored, manage class bookings,
track which members have an active or expired membership, update a members membership and accessing 
class details such as type, duration, and class capacity.

*/

-- Create the database 'Gym_booking_system' to start with 
CREATE DATABASE Gym_Booking_system;

-- Create first table 
CREATE TABLE Membership (
member_id INT NOT NULL PRIMARY KEY, -- create primary key 
first_name VARCHAR (50) NOT NULL, 
last_name VARCHAR (50) NOT NULL,
email VARCHAR (50) UNIQUE, -- UNIQUE contraint so emails cannot be the same 
phone_number VARCHAR (15) UNIQUE NOT NULL, -- UNIQUE contraint so phone number cannot be the same
membership_start DATE NOT NULL,
membership_end DATE NOT NULL
);

-- Create second table 
CREATE TABLE Classes (
class_id INT NOT NULL PRIMARY KEY, -- create primary key 
class_name VARCHAR (50) NOT NULL,
class_type VARCHAR (20) NOT NULL,
scheduled_for DATETIME NOT NULL,
duration VARCHAR (20) NOT NULL,
capacity INT NOT NULL CHECK (capacity > 0) -- Only allows numbers over 0 to be entered. Will throw an error otherwise 
);

-- Create third table 
CREATE TABLE Class_Bookings (
booking_id INT NOT NULL PRIMARY KEY, -- create primary key 
member_id INT NOT NULL,
class_id INT NOT NULL,
booking_date DATETIME NOT NULL,
FOREIGN KEY (member_id) REFERENCES Membership(member_id), -- link foreign key 
FOREIGN KEY (class_id) REFERENCES Classes(class_id) -- link foreign key 
);

INSERT INTO Membership -- populate the table 
(member_id, first_name, last_name, email, phone_number, membership_start, membership_end) -- collumn names
VALUES -- provide values 
(1, 'Suzie', 'Jane', 'suziejane357@example.com', '07333444777','2025-01-01', '2025-12-31'),
(2, 'Max', 'Roberts', 'maxroberts768@example.com','07000222444', '2025-02-10', '2025-08-10'),
(3, 'Bob', 'Lewis', 'boblewis886@example.com','07555588885', '2025-03-15', '2025-09-15'),
(4, 'Zarah', 'Akter', 'zarahakter8680@example.com','07999933333', '2025-04-01', '2025-10-01'),
(5, 'Steven', 'Leyton', 'stevenleyton009@example.com','07111166661', '2025-05-05', '2025-11-05'),
(6, 'Ali', 'Khan', 'alikhan23@example.com','07444433333','2025-06-10', '2025-12-10'),
(7, 'Pete', 'Williams', 'petewilliams116@example.com','07555555555', '2025-07-01', '2026-01-01'),
(8, 'Ashley', 'Smith', 'ashleysmith004@example.com','07888888888','2025-08-20', '2026-02-20');

INSERT INTO Classes -- populate the table 
(class_id, class_name, class_type, scheduled_for, duration, capacity) -- column names 
VALUES -- provide values
(1, 'Yoga','Flexibility', '2025-10-10 06:30:00', '60 Minutes', 10),
(2, 'Pilates','Strength', '2025-10-10 09:00:00', '90 Minutes', 45),
(3, 'Zumba','Cardio', '2025-10-11 10:00:00', '40 Minutes', 30),
(4, 'Meditation','Flexibility', '2025-10-12 08:30:00', '30 Minutes', 15),
(5, 'HIIT','Cardio', '2025-10-12 11:00:00', '60 Minutes', 40),
(6, 'Upper body strength','Strength', '2025-10-13 18:00:00', '40 Minutes', 20),
(7, 'Lower body strength','Strength', '2025-10-14 17:30:00', '40 Minutes', 20),
(8, 'Cool down stretch','Flexibility', '2025-10-15 19:00:00', '15 Minutes', 30);

INSERT INTO Class_bookings -- populate the table 
(booking_ID, member_id, class_id, booking_date) -- column names
VALUES-- provide values
(1, 5, 6, '2025-10-09 08:00:05'),
(2, 3, 1, '2025-10-05 14:00:56'),
(3, 8, 3, '2025-10-09 16:34:49'),
(4, 2, 2, '2025-10-03 18:24:26'),
(5, 5, 7, '2025-10-07 09:56:33'),
(6, 1, 4, '2025-10-11 14:42:11'),
(7, 8, 2, '2025-10-10 20:11:45'),
(8, 2, 1, '2025-10-01 22:26:24');
 
 -- Queries to retreive data 
 
 -- Query 1
 -- Retreiving members whos membership has expired 
SELECT * FROM membership;
 
SELECT mem.first_name, 
        mem.last_name, 
		mem.membership_end 
 FROM membership AS mem
 WHERE mem.membership_end < CURDATE() -- shows memberships that expired before todays date
 ORDER BY mem.membership_end ASC; -- earliest to latest order
 
 -- Query 2 
 -- Number of classes a member has booked using a INNER JOIN and an AGGREGATE FUNCTION.

SELECT mem.first_name, 
       mem.last_name,
       COUNT(booking.booking_id) AS no_of_bookings -- counts number of bookings by each person and displays it in the specified title 
FROM class_bookings AS booking
INNER JOIN -- links booking id with member id 
       membership AS mem
       ON booking.member_id = mem.member_id
GROUP BY mem.first_name, mem.last_name -- groups count per member 
ORDER BY no_of_bookings ASC; -- asc = lowest bookimgs to highest 

-- Query 3 
-- Number of members who have not booked a class 

SELECT mem.first_name, 
       mem.last_name
FROM membership AS mem
LEFT JOIN class_bookings AS booking 
       ON mem.member_id = booking.member_id
WHERE booking.booking_id IS NULL; -- scans for where member id does not equal booking id

-- Query 4 
-- Shows how many days each member has left of their membership 


SELECT mem.first_name,
       mem.last_name,
       TIMESTAMPDIFF(DAY, CURDATE(), mem.membership_end) AS days_left -- TIMESTAMPDIFF calculates the difference in days (DAY) between the today (CURDATE) and the end date (membership_end)
FROM membership AS mem
ORDER BY days_left ASC; -- Orders by least days and the highest days. This is also an alternative tool to check whos membership has expired.

-- Query 5 
-- List class names with class types with an AGGREGATE function

SELECT cl.class_type, 
	   GROUP_CONCAT(cl.class_name SEPARATOR ', ') AS classes -- adds all classes of same types into one line, separated by a comma
FROM classes AS cl
GROUP BY class_type;

-- STORED PROCEDURE - Extend a members membership by a number of days 
DELIMITER //
-- DELIMETER// creates a block of code to be executed with //
 
CREATE PROCEDURE membership_extension(
IN id_member INT, -- member ID
IN membership_extension INT -- no. of days for extension 
)

BEGIN
    
	UPDATE Membership
    SET membership_end = DATE_ADD(membership_end, INTERVAL membership_extension DAY) -- Add chosen no. of days to membership end date
	WHERE member_id = id_member; -- Updates for specified member ID

-- 
    SELECT mem.member_id, mem.first_name, mem.last_name, mem.membership_end
    FROM Membership AS mem
	WHERE member_id = id_member; 
 
END//
DELIMITER ; 

CALL Membership_Extension(2, 30); -- "add 30 days for the member whos ID number is 2"

-- Delete query 
-- Delete a specific booking 

DELETE FROM class_Bookings
WHERE booking_id = 3; -- deletes where booking id is 3, does not delete any other bookings from the same member.



 










