-- 22130323 - Vũ Anh Việt

CREATE LOGIN 'TOAN QUYEN' WITH PASSWORD = '16062004';
CREATE USER VIET FOR LOGIN TOAN_QUYEN;
GRANT ALL TO VIET;

-- TAO VIEW LECTURER
CREATE VIEW lecturer_subject_info AS
SELECT 
    lecturer.LECTURE_ID,
    lecturer.NAME AS LECTURER_NAME,
    lecturer.PHONENUMBER,
    lecturer.EMAIL,
    course.COURSE_ID,
    course.TEACHING_START_DATE,
    subject.NAME AS SUBJECT_NAME,
    subject.CREDIT_HOUR
FROM 
    lecturer
JOIN 
    course ON lecturer.LECTURE_ID = course.LECTURE_ID
JOIN 
    subject ON course.SUBJECT_ID = subject.SUBJECT_ID;