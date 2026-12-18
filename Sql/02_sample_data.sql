USE university_GISMA;

INSERT INTO Departments (department_name, building) VALUES
('Computer Science', 'Building A'),
('Business', 'Building B'),
('Mathematics', 'Building C');

INSERT INTO Lecturers (first_name, last_name, email, department_id) VALUES
('Maria', 'Weber', 'm.weber@gisma-demo.edu', 1),
('Thomas', 'Becker', 't.becker@gisma-demo.edu', 1),
('Julia', 'Fischer', 'j.fischer@gisma-demo.edu', 2),
('Daniel', 'Hoffmann', 'd.hoffmann@gisma-demo.edu', 3);

INSERT INTO Students (first_name, last_name, email, enrollment_year, department_id) VALUES
('Anna', 'Schmidt', 'anna.schmidt@student-demo.edu', 2025, 1),
('Lukas', 'Meyer', 'lukas.meyer@student-demo.edu', 2025, 1),
('Sofia', 'Rossi', 'sofia.rossi@student-demo.edu', 2026, 1),
('Emir', 'Yilmaz', 'emir.yilmaz@student-demo.edu', 2026, 2),
('Elena', 'Petrova', 'elena.petrova@student-demo.edu', 2025, 2),
('David', 'Klein', 'david.klein@student-demo.edu', 2026, 3),
('Mira', 'Hoxha', 'mira.hoxha@student-demo.edu', 2026, 1),
('Jonas', 'Wagner', 'jonas.wagner@student-demo.edu', 2026, 3);

INSERT INTO Courses (course_code, title, credits, department_id, lecturer_id) VALUES
('CS101', 'Introduction to Programming', 5, 1, 1),
('CS201', 'Databases', 5, 1, 2),
('BU101', 'Principles of Management', 5, 2, 3),
('BU210', 'Marketing Basics', 4, 2, 3),
('MA101', 'Linear Algebra', 6, 3, 4),
('CS305', 'Machine Learning', 6, 1, 1);

INSERT INTO Enrollments (student_id, course_id, semester, grade) VALUES
(1, 1, 'Winter 2026', 1.3),
(1, 2, 'Winter 2026', 1.7),
(1, 5, 'Summer 2026', 1.0),
(2, 1, 'Winter 2026', 2.3),
(2, 2, 'Winter 2026', 2.0),
(3, 1, 'Winter 2026', NULL),
(3, 5, 'Winter 2026', NULL),
(4, 3, 'Winter 2026', 2.7),
(4, 4, 'Winter 2026', 3.0),
(5, 3, 'Winter 2026', 1.0),
(5, 4, 'Winter 2026', 2.3),
(6, 5, 'Winter 2026', 1.7),
(6, 1, 'Winter 2026', 3.3),
(7, 1, 'Winter 2026', 2.0),
(7, 2, 'Winter 2026', NULL);

SELECT 'Departments' AS table_name, COUNT(*) AS row_count FROM Departments
UNION ALL SELECT 'Lecturers', COUNT(*) FROM Lecturers
UNION ALL SELECT 'Students', COUNT(*) FROM Students
UNION ALL SELECT 'Courses', COUNT(*) FROM Courses
UNION ALL SELECT 'Enrollments', COUNT(*) FROM Enrollments;
