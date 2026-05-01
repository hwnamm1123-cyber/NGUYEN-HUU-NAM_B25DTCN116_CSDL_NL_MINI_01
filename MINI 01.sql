DROP DATABASE IF EXISTS edu_pro_db;
CREATE DATABASE edu_pro_db;
USE edu_pro_db;

CREATE TABLE teachers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(15, 2) CHECK (salary > 0)
);

CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(150) NOT NULL,
    teacher_id INT, 
    credits INT CHECK (credits > 0),
    tuition_fee DECIMAL(15, 2) CHECK (tuition_fee >= 0),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id) ON DELETE SET NULL
);

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender ENUM('male', 'female', 'other')
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enroll_date DATE DEFAULT (CURRENT_DATE),
    score DECIMAL(4, 2) CHECK (score >= 0 AND score <= 10), -- Co the NULL neu chua thi
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO teachers (full_name, salary) VALUES 
('nguyen van it', 15000000.00),
('tran thi ngon ngu', 12000000.00),
('le hoang it', 18000000.00);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES 
('lap trinh java', 1, 3, 3000000.00),
('co so du lieu', 3, 3, 2500000.00),
('tieng anh giao tiep', 2, 2, 2000000.00),
('cau truc du lieu', 1, 4, 3500000.00),
('lap trinh python', 3, 3, 3000000.00),
('ky nang mem', NULL, 2, 1500000.00);

INSERT INTO students (full_name, date_of_birth, gender) VALUES 
('nguyen anh tuan', '2004-05-10', 'male'),
('le thi mai', '2004-08-20', 'female'),
('tran hoang nam', '2003-12-01', 'male'),
('pham minh thu', '2005-02-15', 'female'),
('vu duc cuong', '2004-11-30', 'male'),
('dang thi no', '2004-01-25', 'female'),
('bui xuan huan', '2002-09-09', 'male'),
('hoang thi kieu', '2005-06-12', 'female'),
('ly tieu long', '2003-03-20', 'male'),
('ngo thanh van', '2004-07-05', 'female');

INSERT INTO enrollments (student_id, course_id, score) VALUES 
(1, 1, 8.5), (1, 2, 7.0), (2, 1, 9.0),
(3, 4, 6.5), (4, 3, 8.0), (5, 5, 7.5),
(6, 6, 8.0), (7, 1, 5.0), (8, 2, 9.5),
(9, 4, 7.0), (10, 5, 6.0), (2, 4, 8.5),
(3, 1, 7.5), 
(1, 4, NULL), 
(5, 1, NULL); 

UPDATE teachers 
SET salary = salary * 1.1 
WHERE full_name LIKE '%it%';

SELECT * FROM teachers;

-- 01/05/2026
select c.course_name, t.full_name as teacher_naem 
from course c 
left join teachers t on c.teacher_id = i.id;

select full_name, date_of_birth, gender 
from students 
where year(date_of_birth) = 2025;

select s.full_name as student_name, s.id as student_id, e.score
from enrollments e
join students s on e.student_id = s.id
join courses c on e.course_id = c.id
where c.course_name = 'Lap trinh java'
order by e.score desc;

select s.full_name as student_name, c.course_name, t.full_name as teacher_name 
from enrollments e
join students s on e.student_id = s.id
join courses c on e.course_id = c.id
left join teachers t on c.teacher_id = t.id;