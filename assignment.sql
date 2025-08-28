1 CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    major VARCHAR(100),
    enrollment_date DATE,
    gpa DECIMAL(3,2)
);

2 CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    department VARCHAR(50),
    credits INT
);

3 CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    grade CHAR(1),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

4 INSERT INTO Students (student_id, first_name, last_name, major, enrollment_date, gpa) VALUES (201, 'Priya', 'Sharma', 'Psychology', '2025-07-29', 3.9);

5 INSERT INTO Courses (course_id, course_name, department, credits) VALUES (505, 'Digital Marketing', 'Business', 3);

6 INSERT INTO Enrollments (enrollment_id, student_id, course_id, grade) VALUES (1001, 201, 101, NULL);

7 SELECT * FROM Students;

8 SELECT first_name, last_name, major FROM Students;

9 SELECT * FROM Students WHERE major = 'Computer Science';

10 SELECT first_name, last_name, gpa FROM Students WHERE gpa > 3.7;

11 SELECT * FROM Students ORDER BY last_name;

12 SELECT CONCAT(first_name, ' ', last_name) AS full_name, enrollment_date FROM Students ORDER BY enrollment_date DESC LIMIT 5;

13 SELECT DISTINCT major FROM Students;

14 SELECT s.first_name, c.course_name FROM Students s JOIN Enrollments e ON s.student_id = e.student_id JOIN Courses c ON e.course_id = c.course_id;

15 SELECT major, COUNT(*) AS student_count FROM Students GROUP BY major;

16 SELECT major, AVG(gpa) AS average_gpa FROM Students GROUP BY major;

17 SELECT course_name FROM Courses WHERE department = 'Science';

18 SELECT s.first_name, s.last_name FROM Students s JOIN Enrollments e ON s.student_id = e.student_id WHERE e.grade = 'A';

19 SELECT first_name, last_name, gpa FROM Students WHERE gpa > (SELECT AVG(gpa) FROM Students);

20 SELECT c.course_name FROM Courses c LEFT JOIN Enrollments e ON c.course_id = e.course_id GROUP BY c.course_name HAVING COUNT(e.student_id) < 10;

21 UPDATE Students SET major = 'Anthropology' WHERE student_id = 105;

22 UPDATE Courses SET credits = 4 WHERE course_id = 301 AND course_name = 'Advanced Mechanics';

23 UPDATE Students SET gpa = gpa + 0.1 WHERE major = 'Physics';

24 DELETE FROM Enrollments WHERE student_id = 110 AND course_id = 202;

25 DELETE FROM Courses WHERE course_id = 505;

DELETE FROM Students WHERE student_id = 150;
