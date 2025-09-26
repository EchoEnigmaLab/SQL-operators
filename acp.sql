CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    age INTEGER,
    grade TEXT,
    marks INTEGER
);

INSERT INTO students (name, age, grade, marks) VALUES 
('Alice', 14, '8th', 85),
('Bob', 15, '9th', 72),
('Charlie', 13, '7th', 90),
('David', 14, '8th', 60),
('Eva', 15, '9th', 95);
-- 1. Increase everyone’s marks by 5
SELECT name, marks, marks + 5 AS increased_marks FROM students;

-- 2. Subtract 10 from each student’s marks
SELECT name, marks, marks - 10 AS reduced_marks FROM students;

-- 3. Show the remainder when marks are divided by 7
SELECT name, marks, marks % 7 AS remainder FROM students;
-- 1. Students who scored more than 80
SELECT * FROM students WHERE marks > 80;

-- 2. Students whose age is not equal to 14
SELECT * FROM students WHERE age <> 14;

-- 3. Students whose marks are less than or equal to 70
SELECT * FROM students WHERE marks <= 70;

-- 1. Students in grade '9th' AND scored more than 90
SELECT * FROM students WHERE grade = '9th' AND marks > 90;

-- 2. Students in '7th' OR '8th' grade
SELECT * FROM students WHERE grade = '7th' OR grade = '8th';

-- 3. Students who are NOT in 9th grade
SELECT * FROM students WHERE NOT grade = '9th';

-- 1. Students with marks between 70 and 90
SELECT * FROM students WHERE marks BETWEEN 70 AND 90;

-- 2. Students whose grade is in ('7th', '9th')
SELECT * FROM students WHERE grade IN ('7th', '9th');

-- 3. Students whose name starts with 'A'
SELECT * FROM students WHERE name LIKE 'A%';

SELECT * FROM students ORDER BY marks DESC LIMIT 2;