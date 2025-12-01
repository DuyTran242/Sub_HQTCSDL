-- TRẦN THANH HẢI - 22130070
USE DKMH
CREATE LOGIN T_HAI WITH PASSWORD = '123';
CREATE USER T_HAI FOR LOGIN T_HAI;
GRANT SELECT TO T_HAI;

-- Tạo View ClassStudent
CREATE VIEW StudentClass AS
SELECT
s.name,
c.name
FROM 
Student s
JOIN Class c ON s.class_ID=c.class_ID;
--tao view FacultySection
CREATE VIEW FaculyySection AS
SELECT
f.name,
s.email,
s.name
FROM 
faculty f
JOIN section s ON f.faculty_ID=s.Faculty_ID;