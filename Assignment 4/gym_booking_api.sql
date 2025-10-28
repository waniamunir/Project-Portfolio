CREATE DATABASE Gym_Booking_API;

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
booking_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT, -- create primary key 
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
(member_id, class_id, booking_date) -- column names
VALUES-- provide values
(5, 6, '2025-10-09 08:00:05'),
(3, 1, '2025-10-05 14:00:56'),
(8, 3, '2025-10-09 16:34:49'),
(2, 2, '2025-10-03 18:24:26'),
(5, 7, '2025-10-07 09:56:33'),
(1, 4, '2025-10-11 14:42:11'),
(8, 2, '2025-10-10 20:11:45'),
(2, 1, '2025-10-01 22:26:24');

SELECT * FROM class_bookings
WHERE member_id = 7;

 