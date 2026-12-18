USE university_GISMA;

-- Q1 INNER JOIN: every student with their department
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student, d.department_name
FROM Students s
INNER JOIN Departments d ON s.department_id = d.department_id;

-- Q2 JOIN of 3 tables: who takes which course, with grade
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student,
       c.course_code, c.title, e.semester, e.grade
FROM Enrollments e
INNER JOIN Students s ON e.student_id = s.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
ORDER BY s.last_name, c.course_code;

-- Q3 AGGREGATION: number of students and average grade per course
SELECT c.course_code, c.title,
       COUNT(e.enrollment_id) AS students,
       ROUND(AVG(e.grade), 2) AS average_grade 
FROM Courses c
INNER JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_code, c.title
ORDER BY average_grade;

-- Q4 HAVING: courses with at least 3 students
SELECT c.course_code, c.title, COUNT(*) AS students
FROM Courses c
INNER JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_code, c.title
HAVING COUNT(*) >= 3;

-- Q5 LEFT JOIN: students who are not enrolled in any course
SELECT s.student_id, s.first_name, s.last_name
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

 -- Q6  LEFT JOIN: courses that nobody has taken
SELECT c.course_code, c.title
FROM Courses c 
LEFT JOIN Enrollments e ON c.course_id = e.course_id 
WHERE e.enrollment_id IS NULL;

-- Q7 GROUP BY: number of students per department
SELECT d.department_name, COUNT(s.student_id) AS students
FROM Departments d
LEFT JOIN Students s ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;

-- Q8 JOIN + GROUP BY: how many courses each lecturer teaches
SELECT CONCAT(l.first_name, ' ', l.last_name) AS lecturer,
       COUNT(c.course_id) AS courses
FROM Lecturers l
LEFT JOIN Courses c ON l.lecturer_id = c.lecturer_id
GROUP BY l.lecturer_id, l.first_name, l.last_name;

-- Q9 Best students by average grade (1.0 is the best grade)
SELECT CONCAT(s.first_name, ' ', s.last_name) AS student,
       ROUND(AVG(e.grade), 2) AS average_grade
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
WHERE e.grade IS NOT NULL
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY average_grade ASC;

-- CRUD: INSERT a new student
INSERT INTO Students (first_name, last_name, email, enrollment_year, department_id)
VALUES ('Noah', 'Fischer', 'noah.fischer@student-demo.edu', 2026, 2);

-- CRUD: UPDATE a grade that was empty (Sofia, CS101)
UPDATE Enrollments SET grade = 1.7 WHERE enrollment_id = 6;


-- CRUD: DELETE the new student again
DELETE FROM Students WHERE email = 'noah.fischer@student-demo.edu';

SELECT * FROM Students;

SELECT * FROM Enrollments WHERE enrollment_id = 6;

-- Referential integrity: student 99 does not exist
INSERT INTO Enrollments (student_id, course_id, semester, grade)
VALUES (99, 1, 'Winter 2026', 2.0);

-- CHECK constraint: a grade of 7.0 is not allowed (only 1.0 to 5.0)
INSERT INTO Enrollments (student_id, course_id, semester, grade)
VALUES (1, 3, 'Winter 2026', 7.0);