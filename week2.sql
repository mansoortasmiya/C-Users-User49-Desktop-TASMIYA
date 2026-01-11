mysql> CREATE DATABASE college_db;
Query OK, 1 row affected (0.15 sec)

mysql> USE college_db;
Database changed
mysql> CREATE TABLE Departments (
    ->     department_id INT PRIMARY KEY,
    ->     department_name VARCHAR(50) NOT NULL
    -> );
Query OK, 0 rows affected (2.91 sec)

mysql> CREATE TABLE Students (
    ->     student_id INT PRIMARY KEY,
    ->     name VARCHAR(50) NOT NULL,
    ->     email VARCHAR(100) UNIQUE,
    ->     gender VARCHAR(10),
    ->     dob DATE,
    ->     department_id INT,
    ->     FOREIGN KEY (department_id) REFERENCES Departments(department_id)
    -> );
Query OK, 0 rows affected (2.26 sec)

mysql> CREATE TABLE Courses (
    ->     course_id INT PRIMARY KEY,
    ->     course_name VARCHAR(50) NOT NULL,
    ->     department_id INT,
    ->     credits INT CHECK (credits > 0),
    ->     FOREIGN KEY (department_id) REFERENCES Departments(department_id)
    -> );
Query OK, 0 rows affected (4.00 sec)

mysql> CREATE TABLE Enrollments (
    ->     enrollment_id INT PRIMARY KEY,
    ->     student_id INT,
    ->     course_id INT,
    ->     enrollment_date DATE,
    ->     FOREIGN KEY (student_id) REFERENCES Students(student_id),
    ->     FOREIGN KEY (course_id) REFERENCES Courses(course_id)
    -> );
Query OK, 0 rows affected (1.55 sec)

mysql> CREATE TABLE Marks (
    ->     mark_id INT PRIMARY KEY,
    ->     student_id INT,
    ->     course_id INT,
    ->     marks_obtained INT CHECK (marks_obtained BETWEEN 0 AND 100),
    ->     FOREIGN KEY (student_id) REFERENCES Students(student_id),
    ->     FOREIGN KEY (course_id) REFERENCES Courses(course_id)
    -> );
Query OK, 0 rows affected (1.83 sec)

mysql> INSERT INTO Departments VALUES
    -> (1,'Computer Science'),
    -> (2,'Mechanical'),
    -> (3,'Electrical'),
    -> (4,'Civil'),
    -> (5,'Electronics');
Query OK, 5 rows affected (0.36 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> INSERT INTO Students VALUES
    -> (1,'Ayaan','ayaan@gmail.com','Male','2002-01-15',1),
    -> (2,'Sara','sara@gmail.com','Female','2001-03-22',2),
    -> (3,'Rohan','rohan@gmail.com','Male','2002-05-10',1),
    -> (4,'Neha','neha@gmail.com','Female','2001-07-18',3),
    -> (5,'Ali','ali@gmail.com','Male','2002-09-25',4),
    -> (6,'Pooja','pooja@gmail.com','Female','2001-11-30',5),
    -> (7,'Arjun','arjun@gmail.com','Male','2002-02-14',1),
    -> (8,'Kiran','kiran@gmail.com','Female','2001-04-09',2),
    -> (9,'Imran','imran@gmail.com','Male','2002-06-20',3),
    -> (10,'Sneha','sneha@gmail.com','Female','2001-08-12',5);
Query OK, 10 rows affected (0.17 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> INSERT INTO Courses VALUES
    -> (101,'DBMS',1,4),
    -> (102,'Operating Systems',1,4),
    -> (103,'Thermodynamics',2,3),
    -> (104,'Machine Design',2,4),
    -> (105,'Power Systems',3,4),
    -> (106,'Structural Engg',4,3),
    -> (107,'Digital Electronics',5,4),
    -> (108,'Microprocessors',5,3);
Query OK, 8 rows affected (0.27 sec)
Records: 8  Duplicates: 0  Warnings: 0

mysql> INSERT INTO Enrollments VALUES
    -> (1,1,101,'2024-06-01'),
    -> (2,1,102,'2024-06-02'),
    -> (3,2,103,'2024-06-01'),
    -> (4,3,101,'2024-06-03'),
    -> (5,3,102,'2024-06-04'),
    -> (6,4,105,'2024-06-01'),
    -> (7,5,106,'2024-06-05'),
    -> (8,6,107,'2024-06-01'),
    -> (9,6,108,'2024-06-02'),
    -> (10,7,101,'2024-06-01'),
    -> (11,7,102,'2024-06-02'),
    -> (12,8,104,'2024-06-03'),
    -> (13,9,105,'2024-06-04'),
    -> (14,10,107,'2024-06-01'),
    -> (15,10,108,'2024-06-02');
Query OK, 15 rows affected (0.16 sec)
Records: 15  Duplicates: 0  Warnings: 0

mysql> INSERT INTO Enrollments VALUES
    -> (1,1,101,'2024-06-01'),
    -> (2,1,102,'2024-06-02'),
    -> (3,2,103,'2024-06-01'),
    -> (4,3,101,'2024-06-03'),
    -> (5,3,102,'2024-06-04'),
    -> (6,4,105,'2024-06-01'),
    -> (7,5,106,'2024-06-05'),
    -> (8,6,107,'2024-06-01'),
    -> (9,6,108,'2024-06-02'),
    -> (10,7,101,'2024-06-01'),
    -> (11,7,102,'2024-06-02'),
    -> (12,8,104,'2024-06-03'),
    -> (13,9,105,'2024-06-04'),
    -> (14,10,107,'2024-06-01'),
    -> (15,10,108,'2024-06-02');
ERROR 1062 (23000): Duplicate entry '1' for key 'enrollments.PRIMARY'
mysql> INSERT INTO Marks VALUES
    -> (1,1,101,85),(2,1,102,78),
    -> (3,2,103,69),
    -> (4,3,101,88),(5,3,102,90),
    -> (6,4,105,72),
    -> (7,5,106,65),
    -> (8,6,107,92),(9,6,108,80),
    -> (10,7,101,76),(11,7,102,82),
    -> (12,8,104,70),
    -> (13,9,105,74),
    -> (14,10,107,95),(15,10,108,89);
Query OK, 15 rows affected (0.15 sec)
Records: 15  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM Students;
+------------+-------+-----------------+--------+------------+---------------+
| student_id | name  | email           | gender | dob        | department_id |
+------------+-------+-----------------+--------+------------+---------------+
|          1 | Ayaan | ayaan@gmail.com | Male   | 2002-01-15 |             1 |
|          2 | Sara  | sara@gmail.com  | Female | 2001-03-22 |             2 |
|          3 | Rohan | rohan@gmail.com | Male   | 2002-05-10 |             1 |
|          4 | Neha  | neha@gmail.com  | Female | 2001-07-18 |             3 |
|          5 | Ali   | ali@gmail.com   | Male   | 2002-09-25 |             4 |
|          6 | Pooja | pooja@gmail.com | Female | 2001-11-30 |             5 |
|          7 | Arjun | arjun@gmail.com | Male   | 2002-02-14 |             1 |
|          8 | Kiran | kiran@gmail.com | Female | 2001-04-09 |             2 |
|          9 | Imran | imran@gmail.com | Male   | 2002-06-20 |             3 |
|         10 | Sneha | sneha@gmail.com | Female | 2001-08-12 |             5 |
+------------+-------+-----------------+--------+------------+---------------+
10 rows in set (0.09 sec)

mysql> SELECT * FROM Students
    -> WHERE department_id = 1;
+------------+-------+-----------------+--------+------------+---------------+
| student_id | name  | email           | gender | dob        | department_id |
+------------+-------+-----------------+--------+------------+---------------+
|          1 | Ayaan | ayaan@gmail.com | Male   | 2002-01-15 |             1 |
|          3 | Rohan | rohan@gmail.com | Male   | 2002-05-10 |             1 |
|          7 | Arjun | arjun@gmail.com | Male   | 2002-02-14 |             1 |
+------------+-------+-----------------+--------+------------+---------------+
3 rows in set (0.07 sec)

mysql> SELECT course_name, department_name
    -> FROM Courses
    -> JOIN Departments ON Courses.department_id = Departments.department_id;
+---------------------+------------------+
| course_name         | department_name  |
+---------------------+------------------+
| DBMS                | Computer Science |
| Operating Systems   | Computer Science |
| Thermodynamics      | Mechanical       |
| Machine Design      | Mechanical       |
| Power Systems       | Electrical       |
| Structural Engg     | Civil            |
| Digital Electronics | Electronics      |
| Microprocessors     | Electronics      |
+---------------------+------------------+
8 rows in set (0.04 sec)

mysql> SELECT student_id
    -> FROM Enrollments
    -> GROUP BY student_id
    -> HAVING COUNT(course_id) > 1;
+------------+
| student_id |
+------------+
|          1 |
|          3 |
|          6 |
|          7 |
|         10 |
+------------+
5 rows in set (1.08 sec)

mysql> SELECT DISTINCT Students.name
    -> FROM Students
    -> JOIN Marks ON Students.student_id = Marks.student_id
    -> WHERE marks_obtained > 75;
+-------+
| name  |
+-------+
| Ayaan |
| Rohan |
| Pooja |
| Arjun |
| Sneha |
+-------+
5 rows in set (0.14 sec)

mysql> SELECT s.name, c.course_name, m.marks_obtained
    -> FROM Students s
    -> JOIN Marks m ON s.student_id = m.student_id
    -> JOIN Courses c ON m.course_id = c.course_id;
+-------+---------------------+----------------+
| name  | course_name         | marks_obtained |
+-------+---------------------+----------------+
| Ayaan | DBMS                |             85 |
| Rohan | DBMS                |             88 |
| Arjun | DBMS                |             76 |
| Ayaan | Operating Systems   |             78 |
| Rohan | Operating Systems   |             90 |
| Arjun | Operating Systems   |             82 |
| Sara  | Thermodynamics      |             69 |
| Kiran | Machine Design      |             70 |
| Neha  | Power Systems       |             72 |
| Imran | Power Systems       |             74 |
| Ali   | Structural Engg     |             65 |
| Pooja | Digital Electronics |             92 |
| Sneha | Digital Electronics |             95 |
| Pooja | Microprocessors     |             80 |
| Sneha | Microprocessors     |             89 |
+-------+---------------------+----------------+
15 rows in set (0.00 sec)

mysql> SELECT s.name
    -> FROM Students s
    -> LEFT JOIN Marks m ON s.student_id = m.student_id
    -> WHERE m.mark_id IS NULL;
Empty set (0.07 sec)

mysql> SELECT d.department_name, COUNT(s.student_id) AS student_count
    -> FROM Departments d
    -> LEFT JOIN Students s ON d.department_id = s.department_id
    -> GROUP BY d.department_name;
+------------------+---------------+
| department_name  | student_count |
+------------------+---------------+
| Computer Science |             3 |
| Mechanical       |             2 |
| Electrical       |             2 |
| Civil            |             1 |
| Electronics      |             2 |
+------------------+---------------+
5 rows in set (0.07 sec)

mysql> SELECT c.course_name, AVG(m.marks_obtained) AS average_marks
    -> FROM Courses c
    -> JOIN Marks m ON c.course_id = m.course_id
    -> GROUP BY c.course_name;
+---------------------+---------------+
| course_name         | average_marks |
+---------------------+---------------+
| DBMS                |       83.0000 |
| Operating Systems   |       83.3333 |
| Thermodynamics      |       69.0000 |
| Machine Design      |       70.0000 |
| Power Systems       |       73.0000 |
| Structural Engg     |       65.0000 |
| Digital Electronics |       93.5000 |
| Microprocessors     |       84.5000 |
+---------------------+---------------+
8 rows in set (0.07 sec)