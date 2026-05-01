CREATE DATABASE eduPro;
USE eduPro;

CREATE TABLE teachers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(12, 2) NOT NULL
);

CREATE TABLE courses (
    id  INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(150) NOT NULL,
    teacher_id INT NULL,                        
    credits INT NOT NULL,
    tuition_fee DECIMAL(12, 2) NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender VARCHAR(10) CHECK(gender IN('Nam', 'Nữ', 'Khác')) NOT NULL
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    date DATE NOT NULL,
    score INT,
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id)  REFERENCES courses(id) 
);

INSERT INTO teachers (full_name, salary) 
VALUES
('Nguyễn Văn An',   15000000),
('Trần Thị Bình',   18000000),
('Lê Hoàng Cường',  20000000);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) 
VALUES
('Lập trình IT cơ bản',         1, 3, 3000000),
('Cơ sở dữ liệu IT',            1, 3, 3500000),
('Lập trình hướng đối tượng IT',2, 4, 4000000),
('Toán rời rạc',                2, 3, 2500000),
('Mạng máy tính',               3, 3, 3000000),
('Trí tuệ nhân tạo',            NULL, 4, 4500000);

INSERT INTO students (full_name, date_of_birth, gender) 
VALUES
('Phạm Thị Dung',   '2002-03-15', 'Nữ'),
('Hoàng Minh Đức',  '2001-07-22', 'Nam'),
('Vũ Thị Hoa',      '2003-01-10', 'Nữ'),
('Đặng Văn Khánh',  '2002-11-05', 'Nam'),
('Nguyễn Thị Lan',  '2001-09-30', 'Nữ'),
('Trịnh Quốc Minh', '2003-04-18', 'Nam'),
('Bùi Thị Ngọc',    '2002-06-25', 'Nữ'),
('Lý Văn Phúc',     '2001-12-03', 'Nam'),
('Đỗ Thị Quỳnh',    '2003-08-14', 'Nữ'),
('Cao Văn Sơn',     '2002-02-28', 'Nam');

INSERT INTO enrollments (student_id, course_id, date, score) 
VALUES
(1,  1, '2024-09-01', 8.5),
(1,  2, '2024-09-01', 7.0),
(2,  1, '2024-09-01', 9.0),
(2,  3, '2024-09-01', 6.5),
(3,  2, '2024-09-01', 8.0),
(3,  4, '2024-09-01', 7.5),
(4,  1, '2024-09-01', 5.5),
(4,  5, '2024-09-01', 8.0),
(5,  3, '2024-09-01', 9.5),
(5,  4, '2024-09-01', 7.0),
(6,  2, '2024-09-02', 6.0),
(6,  5, '2024-09-02', 8.5),
(7,  1, '2024-09-02', 7.5),
(8,  3, '2024-09-02', NULL), 
(9,  6, '2024-09-02', NULL); 

UPDATE teachers t
JOIN courses c ON c.teacher_id = t.id
SET t.salary = t.salary * 1.10
WHERE c.course_name LIKE '%IT%';

SELECT c.id, c.course_name, c.credits, t.full_name 
FROM courses c
LEFT JOIN teachers t ON t.id = c.teacher_id;

SELECT id, full_name, date_of_birth, gender 
FROM students
WHERE YEAR(date_of_birth) = 2005;

SELECT s.full_name, s.id, e.score
FROM enrollments e
JOIN students s ON s.id = e.student_id
JOIN courses c ON c.id = e.course_id
WHERE c.course_name = 'Lập trình Web'
ORDER BY e.score DESC;

SELECT s.full_name, c.course_name, t.full_name
FROM enrollments e
JOIN students s ON s.id = e.student_id
JOIN courses c ON c.id = e.course_id
LEFT JOIN teachers t ON t.id = c.teacher_id
ORDER BY s.full_name, c.course_name;