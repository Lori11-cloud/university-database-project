USE university_GISMA;

-- Students are often searched by last name
CREATE INDEX idx_students_last_name ON Students(last_name);

-- Enrollments are often filtered by semester
CREATE INDEX idx_enrollments_semester ON Enrollments(semester);

-- Show the indexes on Students
SHOW INDEX FROM Students;

-- Check if MySQL can use the index
EXPLAIN SELECT * FROM Students WHERE last_name = 'Schmidt';