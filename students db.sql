create database student;
use student;
CREATE TABLE students (student_id INT PRIMARY KEY,first_name VARCHAR(20),last_name VARCHAR(25),class_id int ,FOREIGN KEY (class_id) REFERENCES classes(class_id),admission_year INT);
CREATE TABLE teachers(teacher_id INT PRIMARY KEY, teacher_name VARCHAR(30),department VARCHAR(20));
CREATE TABLE Subjects (subject_id INT PRIMARY KEY,subject_name VARCHAR(20),teacher_id INT,FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id));
CREATE TABLE CLASSES (class_id INT PRIMARY KEY, class_name VARCHAR(30), teacher_id INT,FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id));
CREATE TABLE Marks(mark_id INT PRIMARY KEY, student_id INT ,FOREIGN KEY (student_id) REFERENCES students(student_id),subject_id INT,FOREIGN KEY (subject_id) REFERENCES SUBJECTS(subject_id), marks_scored INT);

update classes set teacher_id = 101 where class_id = 11;
update classes set teacher_id = 102 where class_id = 21;
update classes set teacher_id = 103 where class_id = 31;
update classes set teacher_id = 104 where class_id = 41;
update classes set teacher_id = 105 where class_id = 51;
update classes set teacher_id = 106 where class_id = 61;
update classes set teacher_id = 107 where class_id = 71;
update classes set teacher_id = 108 where class_id = 81;
update classes set teacher_id = 109 where class_id = 91;

update subjects set teacher_id = 101 where subject_id = 1;
update subjects set teacher_id = 202 where subject_id = 12;
update subjects set teacher_id = 203 where subject_id = 13;
update subjects set teacher_id = 204 where subject_id = 14;
update subjects set teacher_id = 205 where subject_id = 15;
update subjects set teacher_id = 206 where subject_id = 16;
update subjects set teacher_id = 207 where subject_id = 17;
update subjects set teacher_id = 208 where subject_id = 18;
update subjects set teacher_id = 209 where subject_id = 19;

INSERT INTO teachers (teacher_id, teacher_name, department)
VALUES
(101, 'Anjali Patil', 'Mathematics'),
(102, 'Rahul Deshmukh', 'Science'),
(103, 'Pooja Kulkarni', 'English'),
(104, 'Vijay Pawar', 'Computer'),
(105, 'Snehal Jadhav', 'History'),
(106, 'Suresh Bhosale', 'Geography'),
(107, 'Meera Shinde', 'Biology'),
(108, 'Nitin Patankar', 'Physics'),
(109, 'Sonia More', 'Chemistry');

INSERT INTO Subjects (subject_id, subject_name)
VALUES
(1, 'Maths'),
(2, 'Science'),
(3, 'English'),
(4, 'Computer'),
(5, 'History'),
(6, 'Geography'),
(7, 'Biology'),
(8, 'Physics'),
(9, 'Chemistry');

INSERT INTO classes (class_id, class_name)
VALUES
(11, 'TYBA'),
(21, 'SYBSC'),
(31, 'SYBA'),
(41, 'TYBSC'),
(51, 'TYBCOM'),
(61, 'FYBSC'),
(71, 'FYBA'),
(81, 'TYBA'),
(91, 'SYBA');


INSERT INTO students(student_id, first_name, last_name,CLASS_ID, admission_year)
VALUES (201, 'Rani', 'shinde',11, 2022),
       (202, 'Priya', 'wamane',21, 2023),
       (203, 'dipali', 'karande',31, 2021),
       (204, 'Neha', 'nigade',41, 2022),
       (205, 'ashwini', 'saundore',51, 2021),
       (206, 'vaishnavi', 'pund',61, 2023),
       (207, 'nikita', 'kharate',71, 2024),
       (208, 'harshita', 'khairnar',81,2020);

INSERT INTO Marks (mark_id, student_id, subject_id, marks_scored)
VALUES
(301, 201, 1, 88),
(302, 202, 2, 75),
(303, 203, 3, 82),
(304, 204, 4, 91),
(305, 205, 5, 69),
(306, 206, 6, 85),
(307, 207, 7, 73),
(308, 208, 8, 90);

SELECT * FROM CLASSES;
SELECT * FROM STUDENTS;
SELECT * FROM MARKS;

# Que  1. Display all students (first_name, last_name) with their class_name.
select first_name, last_name, class_name
from students
inner join classes
on students.class_id = classes.class_id;

 # 2. Show each class_name along with the teacher_name of its class_teacher.
select class_name, teacher_name, teacher_name
from classes 
inner join teachers 
on classes.teacher_id = teachers.teacher_id;

 #3. List all subjects with the teacher_name who teaches each subject.
SELECT *
FROM Subjects 
INNER JOIN teachers 
ON Subjects.teacher_id = teachers.teacher_id;
 
 #4. Display student_name and marks_scored for each subject_name.
SELECT *FROM Marks 
INNER JOIN students
ON MARKS.STUDENT_ID = STUDENTS.STUDENT_ID;

 #5. Show all students who scored more than 75 marks_scored in any subject
SELECT *FROM STUDENTS
INNER JOIN MARKS
ON STUDENTS.STUDENT_ID = MARKS.STUDENT_ID
WHERE MARKS_SCORED > 75;

#6. List students who do not have any marks recorded (no entry in Marks table).
SELECT *
FROM students 
LEFT JOIN marks 
ON students.student_id = marks.student_id
where mark_ID IS NULL;

 #7. Show subjects that have no marks recorded in the Marks table.
SELECT subject_name
FROM Subjects 
LEFT JOIN Marks 
ON subjects.subject_id = marks.subject_id
WHERE mark_id IS NULL;
 
#8. Display student_name, class_name, and subject_name together with marks_scored.
SELECT S.FIRST_name,
S.LAST_NAME, 
C.class_name, 
SUBJECT_NAME,
M.marks_scored
FROM STUDENTS S
INNER JOIN CLASSES C
ON S.CLASS_ID = C.CLASS_ID
INNER JOIN MARKS M
ON S.STUDENT_ID = M.STUDENT_ID
INNER JOIN SUBJECTS U
ON M.SUBJECT_ID = U.SUBJECT_ID; 

 #9. Show total number of students in each class_name.
SELECT class_name, COUNT(student_id)
FROM Classes 
LEFT JOIN Students
ON classes.class_id = students.class_id
GROUP BY class_name;

#10. Display teacher_name along with the count of subjects they teach.
SELECT teacher_name, COUNT(subject_id)
FROM Teachers 
LEFT JOIN Subjects 
 ON teachers.teacher_id = subjects.teacher_id
GROUP BY teacher_name;

INSERT INTO marks values (309, 201, 2, NULL);
SELECT * FROM marks;

#11. Display all students along with every subject, showing marks_scored as NULL if not attempted.
SELECT S.FIRST_NAME,
       S.LAST_NAME,
       M.MARKS_SCORED,
       M.SUBJECT_ID
FROM STUDENTS S
LEFT JOIN MARKS M
ON S.STUDENT_ID = M.STUDENT_ID
INNER JOIN SUBJECTS U
ON M.SUBJECT_ID = U.SUBJECT_ID;

#12. Show the top scoring student (marks_scored) for each subject_name.
SELECT S.FIRST_NAME,S.LAST_NAME,U.SUBJECT_NAME,M.MARKS_SCORED
FROM STUDENTS S
LEFT JOIN MARKS M
ON S.STUDENT_ID = M.STUDENT_ID
LEFT JOIN SUBJECTS U
ON M.SUBJECT_ID = U.SUBJECT_ID
ORDER BY M.MARKS_SCORED DESC
LIMIT 1;

#13. Display class_name and average marks_scored of its students.
SELECT 
C.CLASS_NAME , 
AVG(M.MARKS_SCORED)
FROM STUDENTS S
INNER JOIN CLASSES C
ON S.CLASS_ID = C.CLASS_ID
INNER JOIN MARKS M
ON S.STUDENT_ID = M.STUDENT_ID
GROUP BY C.CLASS_NAME;

#14. List subjects taught by teachers who teach Mathematics (class_teacher_id).
SELECT SUBJECT_NAME,
TEACHER_NAME
FROM TEACHERS
LEFT JOIN SUBJECTS
ON TEACHERS.TEACHER_ID = SUBJECTS.TEACHER_ID
WHERE SUBJECT_NAME = 'MATHS';

select * from subjects;
#15. Display students who scored less than 40 marks_scored along with subject_name.
SELECT *
FROM MARKS
INNER JOIN STUDENTS
ON MARKS.STUDENT_ID = STUDENTS.STUDENT_ID
WHERE MARKS.MARKS_SCORED < 40;

#Q16. Show total marks_scored by each student across all subjects.
SELECT FIRST_NAME,LAST_NAME,SUM(MARKS_SCORED)
FROM STUDENTS
INNER JOIN MARKS
ON STUDENTS.STUDENT_ID = MARKS.STUDENT_ID
GROUP BY FIRST_NAME, LAST_NAME;

SELECT * FROM MARKS;
#17. Display the class_name with the highest overall average marks_scored.
SELECT CLASS_NAME,AVG(MARKS_SCORED)
FROM STUDENTS
INNER JOIN CLASSES
ON STUDENTS.STUDENT_ID = CLASSES.STUDENT_ID
GROUP BY CLASS_NAME;

#18. List teachers who teach subjects but are not class teachers.
ALTER TABLE classes
ADD class_teacher_id INT;

ALTER TABLE classes
ADD CONSTRAINT fk_class_teacher
FOREIGN KEY (class_teacher_id) REFERENCES teachers(teacher_id);

SELECT T.TEACHER_ID,
       T.TEACHER_NAME
FROM TEACHERS T
JOIN SUBJECTS S
ON T.TEACHER_ID = S.TEACHER_ID
LEFT JOIN CLASSES C
ON T.TEACHER_ID = C.CLASS_TEACHER_ID
WHERE C.CLASS_TEACHER_ID IS NULL;


#19. Show the student who scored the highest marks_scored in the entire school.
SELECT S.FIRST_NAME,S.LAST_NAME,M.MARKS_SCORED
FROM STUDENTS S
LEFT JOIN MARKS M
ON S.STUDENT_ID = M.STUDENT_ID
ORDER BY M.MARKS_SCORED DESC
LIMIT 1;

#20. Display subjects where all students in the school have marks recorded
SELECT U.SUBJECT_NAME,M.MARKS_SCORED,COUNT(M.STUDENT_ID)
FROM SUBJECTS U
INNER JOIN MARKS M
ON U.SUBJECT_ID = M.SUBJECT_ID
GROUP BY U.SUBJECT_NAME, M.MARKS_SCORED;

#ASSIGNMENT 2

 #1. Display student first_name and last_name along with their class_name.
 SELECT S.FIRST_NAME,
 S.LAST_NAME,
 C.CLASS_NAME
 FROM STUDENTS S
 INNER JOIN CLASSES C
 ON S.CLASS_ID = C.CLASS_ID;
 
 #2. Show subject_name along with the teacher_name who teaches that subject.
 SELECT U.SUBJECT_NAME,
 T.TEACHER_NAME
 FROM SUBJECTS U
 INNER JOIN TEACHERS T
 ON U.TEACHER_ID = T.TEACHER_ID;
 
 #3. Display student first_name, last_name along with marks_scored.
 SELECT S.FIRST_NAME,
 S.LAST_NAME,
 M.MARKS_SCORED
 FROM STUDENTS S
 INNER JOIN MARKS M
 ON S.STUDENT_ID = M.STUDENT_ID;
 
 #4. List subject_name along with marks_scored.
 SELECT U.SUBJECT_NAME , M.MARKS_SCORED
 FROM SUBJECTS U
 INNER JOIN MARKS M
 ON U.SUBJECT_ID = M.SUBJECT_ID ;
 
 #5. Display class_name along with the teacher_name of the class_teacher.
SELECT C.CLASS_NAME, T.TEACHER_NAME
FROM CLASSES C
INNER JOIN TEACHERS T
ON C.TEACHER_ID = T.TEACHER_ID;
 
 #6. Show student first_name, last_name along with subject_name.
select first_name, last_name, subject_name
from marks
inner join students
on marks.student_id = students.student_id
inner join subjects
on marks.subject_id = subjects.subject_id;
 
 #7. Display the subject_name and teacher_name for all subjects handled by each teacher.
 select u.subject_name , t.teacher_name
 from subjects u
 inner join teachers t
 on u.teacher_id = t.teacher_id;
 
 #8. Show class_name and the number of students in that class.
 select c.class_name , count(s.student_id)
 from classes c
 inner join students s
 on c.class_id = s.class_id
 group by c.class_name;
 
# 9. List student first_name, last_name along with the subject_id they have marks recorded for.
select first_name, last_name, subject_id
from marks
inner join students
on marks.student_id = students.student_id;

# 10. Display subject_name and marks_scored for each student who attempted that subject.
select first_name, last_name, subject_name, marks_scored
from marks
inner join subjects
on marks.subject_id = subjects.subject_id
inner join students
on marks.student_id = students.student_id;
 
