-- 1. DATABASE SETUP
CREATE DATABASE IF NOT EXISTS student_course_db;
USE student_course_db;

-- 2. TABLE CREATION
CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE,
    city VARCHAR(60),
    age INT CHECK (age >= 16),
    admission_date DATE
);

CREATE TABLE IF NOT EXISTS courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    fee DECIMAL(10, 2) NOT NULL,
    duration_months INT DEFAULT 3
);

CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE,
    marks DECIMAL(5, 2),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- 3. INSERT SAMPLE RECORDS
INSERT INTO students (student_id, student_name, email, city, age, admission_date) VALUES
(1, 'Aarav Sharma', 'aarav@example.com', 'Indore', 21, '2025-07-10'),
(2, 'Diya Patel', 'diya@example.com', 'Bhopal', 22, '2025-07-12'),
(3, 'Kabir Verma', 'kabir@example.com', 'Indore', 20, '2025-08-01'),
(4, 'Ananya Singh', 'ananya@example.com', 'Pune', 23, '2025-08-05'),
(5, 'Rohan Gupta', 'rohan@example.com', 'Jaipur', 21, '2025-08-15');

INSERT INTO courses (course_id, course_name, fee, duration_months) VALUES
(101, 'Java Programming', 5000.00, 3),
(102, 'SQL Fundamentals', 3500.00, 2),
(103, 'Python Basics', 4500.00, 3),
(104, 'Web Development', 6000.00, 4);

INSERT INTO enrollments (enrollment_id, student_id, course_id, enrollment_date, marks) VALUES
(1001, 1, 101, '2025-08-01', 86.50),
(1002, 1, 102, '2025-08-03', 91.00),
(1003, 2, 102, '2025-08-04', 78.00),
(1004, 3, 101, '2025-08-05', 88.00),
(1005, 3, 103, '2025-08-07', 82.50),
(1006, 4, 104, '2025-08-10', 95.00);

-- 4. BASIC SELECT QUERIES
-- Q1. Display all students.
SELECT * FROM students;

-- Q2. Display only student names and cities.
SELECT student_name, city FROM students;

-- Q3. Display unique cities.
SELECT DISTINCT city FROM students;

-- Q4. Find students older than 21.
SELECT * FROM students WHERE age > 21;

-- Q5. Find students from Indore.
SELECT * FROM students WHERE city = 'Indore';

-- Q6. Find students whose names begin with 'A'.
SELECT * FROM students WHERE student_name LIKE 'A%';

-- Q7. Find students aged between 20 and 22.
SELECT * FROM students WHERE age BETWEEN 20 AND 22;

-- Q8. Find students from Indore or Bhopal.
SELECT * FROM students WHERE city IN ('Indore', 'Bhopal');

-- 5. SORTING AND LIMITING
-- Q9. List students from youngest to oldest.
SELECT * FROM students ORDER BY age ASC;

-- Q10. Display the two highest-fee courses.
SELECT * FROM courses ORDER BY fee DESC LIMIT 2;

-- 6. AGGREGATE FUNCTIONS
-- Q11. Count the total number of students.
SELECT COUNT(*) AS total_students FROM students;

-- Q12. Find the average student age.
SELECT AVG(age) AS average_age FROM students;

-- Q13. Find the minimum and maximum course fee.
SELECT MIN(fee) AS minimum_fee, MAX(fee) AS maximum_fee FROM courses;

-- Q14. Calculate the total fee of all courses.
SELECT SUM(fee) AS total_course_fees FROM courses;

-- 7. GROUP BY AND HAVING
-- Q15. Count students in each city.
SELECT city, COUNT(*) AS student_count
FROM students
GROUP BY city;

-- Q16. Show cities having more than one student.
SELECT city, COUNT(*) AS student_count
FROM students
GROUP BY city
HAVING COUNT(*) > 1;

-- 8. JOINS
-- Q17. Show each enrollment with the student and course names (INNER JOIN).
SELECT s.student_name, c.course_name, e.marks
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id;

-- Q18. Show all students, including those who have not enrolled (LEFT JOIN).
SELECT s.student_name, e.course_id
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id;

-- Q19. Show all courses, including courses with no enrollments (LEFT JOIN).
SELECT c.course_name, e.student_id
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id;

-- Q20. RIGHT JOIN example: show all courses and any matching enrollments.
SELECT c.course_name, e.student_id
FROM enrollments e
RIGHT JOIN courses c ON e.course_id = c.course_id;

-- 9. SUBQUERIES
-- Q21. Find students older than the average age.
SELECT *
FROM students
WHERE age > (SELECT AVG(age) FROM students);

-- Q22. Find courses whose fee is greater than the average course fee.
SELECT *
FROM courses
WHERE fee > (SELECT AVG(fee) FROM courses);

-- Q23. Find students enrolled in the SQL Fundamentals course.
SELECT *
FROM students
WHERE student_id IN (
    SELECT e.student_id
    FROM enrollments e
    JOIN courses c ON e.course_id = c.course_id
    WHERE c.course_name = 'SQL Fundamentals'
);

-- 10. UPDATE AND DELETE EXAMPLES
-- Q24. Update a student's city.
-- Run this only when you want to change the sample data.
-- UPDATE students SET city = 'Mumbai' WHERE student_id = 5;

-- Q25. Update a course fee.
-- UPDATE courses SET fee = 4000.00 WHERE course_id = 102;

-- Q26. Delete an enrollment (child record) by its ID.
-- DELETE FROM enrollments WHERE enrollment_id = 1006;

-- 11. USEFUL ADDITIONAL QUERIES
-- Q27. Find students who have not enrolled in any course.
SELECT s.*
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- Q28. Find the highest marks in each course.
SELECT c.course_name, MAX(e.marks) AS highest_marks
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- Q29. Assign a performance category using CASE.
SELECT student_id, marks,
       CASE
           WHEN marks >= 90 THEN 'Excellent'
           WHEN marks >= 80 THEN 'Very Good'
           WHEN marks >= 70 THEN 'Good'
           ELSE 'Needs Improvement'
       END AS performance
FROM enrollments;

-- Q30. Count how many courses each student has enrolled in.
SELECT s.student_name, COUNT(e.course_id) AS courses_enrolled
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name
ORDER BY courses_enrolled DESC;

-- End of practice file.
