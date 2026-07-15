create database hostel4;
use hostel4;

CREATE TABLE Warden (
  warden_id INT PRIMARY KEY,
  name VARCHAR(50),
  contact VARCHAR(15),
  assigned_block VARCHAR(20)
);


CREATE TABLE Room (
  room_id INT PRIMARY KEY,
  room_number VARCHAR(10),
  capacity INT,
  occupied INT,
  warden_id INT,
  FOREIGN KEY (warden_id) REFERENCES Warden(warden_id)
);

CREATE TABLE Student (
  student_id INT PRIMARY KEY,
  name VARCHAR(50),
  gender CHAR(1),
  course VARCHAR(50),
  contact VARCHAR(15),
  room_id INT,
  FOREIGN KEY (room_id) REFERENCES Room(room_id)
);


CREATE TABLE Fee (
  fee_id INT PRIMARY KEY,
  student_id INT,
  amount DECIMAL(10,2),
  date_paid DATE,
  status VARCHAR(20),
  FOREIGN KEY (student_id) REFERENCES Student(student_id)
);
 
INSERT INTO Warden (warden_id, name, contact, assigned_block) VALUES 
(1, 'Anita Sharma', '9876543210', 'A'), 
(2, 'Ravi Kumar', '9123456780', 'B'), 
(3, 'Suresh Mehta', '9988776655', 'C'), 
(4, 'Nina Rao', '9001122334', 'D'), 
(5, 'Farhan Ali', '8899001122', 'E'), 
(6, 'Sunita Das', '9770011223', 'F'); 
 
INSERT INTO Room (room_id, room_number, capacity, occupied, warden_id) VALUES 
(101, 'A101', 3, 2, 1), 
(102, 'B201', 2, 1, 2), 
(103, 'C301', 4, 3, 3), 
(104, 'D102', 2, 2, 4), 
(105, 'E203', 3, 1, 5), 
(106, 'F304', 1, 1, 6); 

INSERT INTO Student (student_id, name, gender, course, contact, room_id) VALUES 
(201, 'Rohan Verma', 'M', 'B.Tech CSE', '9012345678', 101), 
(202, 'Priya Nair', 'F', 'B.Tech ECE', '9023456789', 101), 
(203, 'Amit Singh', 'M', 'BBA', '9034567890', 102), 
(204, 'Sneha Iyer', 'F', 'BSc Physics', '9045678901', 103), 
(205, 'Kabir Joshi', 'M', 'B.Com', '9056789012', 103), 
(206, 'Neha Kapoor', 'F', 'BCA', '9067890123', 104); 

INSERT INTO Fee (fee_id, student_id, amount, date_paid, status) VALUES 
(301, 201, 25000.00, '2025-01-15', 'Paid'), 
(302, 202, 25000.00, '2025-01-16', 'Paid'), 
(303, 203, 24000.00, '2025-01-18', 'Unpaid'), 
(304, 204, 23000.00, '2025-01-19', 'Paid'), 
(305, 205, 22000.00, '2025-01-20', 'Paid'), 
(306, 206, 21000.00, '2025-01-21', 'Unpaid');
SELECT s.name AS student_name, r.room_number, w.name AS warden_name 
FROM Student s 
JOIN Room r ON s.room_id = r.room_id 
JOIN Warden w ON r.warden_id = w.warden_id; 
SELECT r.warden_id, COUNT(s.student_id) AS total_students, AVG(f.amount) AS 
avg_fee 
FROM Student s 
JOIN Room r ON s.room_id = r.room_id 
JOIN Fee f ON s.student_id = f.student_id 
GROUP BY r.warden_id;

