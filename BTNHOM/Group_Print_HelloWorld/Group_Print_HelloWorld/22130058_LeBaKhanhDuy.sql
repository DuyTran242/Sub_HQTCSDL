-- Lê Bá Khánh Duy - 22130058
USE DKMH
CREATE LOGIN K_DUY WITH PASSWORD = 'muooxi123';
CREATE USER K_DUY FOR LOGIN K_DUY;
GRANT SELECT TO K_DUY;

-- create view 1
create view StudentView as
select st.Student_ID,
       st.Name as StudentName,
       st.PhoneNumber as StPhoneNum,
       st.Email = as StEmail,
       c.Course_ID,
       l.Name as LecturerName,
       l.PhoneNumber as LectPhoneNum,
       l.Email as LectEmail
from Student st Inner Join subject_regist sr on st.Student_ID = sr.Student_ID
                Inner Join course c on sr.Course = c.Course_ID
                Inner Join Lecturer l on c.Lecture_ID = l.Lecture_ID;

--create view 2
create view ClassView as
select cl.Class_ID,
       cl.Name as ClassName,
       cl.Numbers_Of_Student,
       f.Faculty_ID,
       f.Name as FacultyName,
       f.Head_Of_Faculty
from Class cl Inner Join Faculty f on cl.Faculty_ID = f.Faculty_ID;