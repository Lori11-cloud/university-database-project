# University Management System (MYSQL)
My individual project for B103 Databases & Big Data at Gisma University of Applied Sciences.

## About 
This is a relational database for a university.It keeps track of departments,lecturers,students,courses,and which students are enrolled in which courses.It uses primary keys,foreign keys,and UNIQUE,NOT NULL and CHECK constraints.The design is normalized to third normal form (3NF).

## Tables
- Departments
- Lecturers
- Students
- Courses
- Enrollements(links Students and Courses,since a student can take many courses and a course can have many students)

## What's in the repository

-Sql/ 01_schema.sql: creates the database and the 5 tables
-Sql/ 02_sample_data.sql: adds the sample data
-Sql/ 03_queries.sql: 9 queries (joins, GROUP BY,HAVING), PLUS INSERT, UPDATE and DELETE examples and 2 constraint errors
-Sql/ 04_indexes.sql:2 indexes,with SHOW INDEX and explain
-Diagrams/ Er_diagram.png: the ER diagram
-Screenshots/ : screenshots of the query results

## How to run it 
I used MYSQL 8.4 and DBeaver.Run the files in this order: 01, 02, 03, 04

Warning: 01_schema.sql begins with DROP SCEHMA,so it will delete any existing database with the same name.
The last two statements in 03_queries.sql fail on purpose. They are there to show that the constraints work.
