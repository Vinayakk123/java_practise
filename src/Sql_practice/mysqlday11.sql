create DATABASE students;
use students;
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT,
    email VARCHAR(100) UNIQUE,
    branch VARCHAR(50),
    marks DECIMAL(5,2)
);
INSERT INTO students (name, age, email, branch, marks)
VALUES
('mohid', 21, 'rahul@gmail.com', 'CSE', 85.50),
('shriyansh', 22, 'amit@gmail.com', 'IT', 90.00),
('tanzila', 20, 'priya@gmail.com', 'AIML', 92.50),
('Neha', 21, 'neha@gmail.com', 'CSE', 88.00);
show databases;

select * from students;
select age from students where age >20 ;
select * from students order by age desc;

create database engineeringstudents;
use engineeringstudents;
create table engineeringstudents (
student_id INT primary key ,
name VARCHAR(100) NOT NULL,
age INT,
department VARCHAR(100) );
INSERT INTO engineeringstudents (student_id,name,age,department ) values 
(101 , 'mohid',23,'cse'),
(102 , 'kamal', 21, 'IT'),
(103, 'aman', 22, 'AIML'),
(104,  'shriyansh ', 20 , 'CSE');
select * from engineeringstudents order by age asc;
CREATE DATABASE testing_db;

USE testing_db;

CREATE TABLE test_runs (
    id INT PRIMARY KEY,
    test_name VARCHAR(100) NOT NULL,
    module VARCHAR(50),
    status VARCHAR(10),
    duration_ms INT,
    run_date DATE,

    CHECK (status IN ('PASS', 'FAIL', 'SKIP'))
);
INSERT INTO test_runs
(id, test_name, module, status, duration_ms, run_date)
VALUES
(1, 'verifyLogin', 'Login', 'PASS', 1200, '2026-12-20'),
(2, 'checkLogin', 'Login', 'FAIL', 2500, '2026-12-21'),
(3, 'verifyPassword', 'Login', 'PASS', 1800, '2026-12-22'),
(4, 'addToCart', 'Cart', 'PASS', 1500, '2026-12-23'),
(5, 'verifyCart', 'Cart', 'FAIL', 3000, '2026-12-24'),
(6, 'removeFromCart', 'Cart', 'SKIP', 900, '2026-12-25'),
(7, 'makePayment', 'Payment', 'PASS', 2200, '2026-12-26'),
(8, 'verifyPayment', 'Payment', 'FAIL', 3500, '2026-12-27'),
(9, 'checkRefund', 'Payment', 'PASS', 1100, '2026-12-28'),
(10, 'verifyCheckout', 'Cart', 'SKIP', 2800, '2026-12-29');

SELECT * FROM test_runs where status = 'FAIL' ORDER BY run_date desc;
select  * from test_runs where module in ('login', 'cart') and duration_ms > 2000 ;
select * from test_runs where test_name like 'verify%';
select * from test_runs order by duration_ms desc limit 7,3;
select * from test_runs;
update test_runs set status = 'pass ' where id = 6 and status = 'fail';

create database student2;
use student2;
CREATE TABLE student2 (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT,
    email VARCHAR(100) UNIQUE,
    branch VARCHAR(50),
    marks DECIMAL(5,2)
);
CREATE DATABASE colleges;
USE colleges;
CREATE TABLE colleges(
    college_id INT PRIMARY KEY AUTO_INCREMENT,
    college_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    state VARCHAR(50),
    established_year INT
);
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    email VARCHAR(100) UNIQUE,
    branch VARCHAR(50),
    semester INT,
    college_id INT,

    FOREIGN KEY (college_id)
    REFERENCES colleges(college_id)
);
USE college;

INSERT INTO colleges
(college_name, city, state, established_year)
VALUES
('Medicaps University', 'Indore', 'Madhya Pradesh', 2000),
('IIT Indore', 'Indore', 'Madhya Pradesh', 2009),
('IIM Indore', 'Indore', 'Madhya Pradesh', 1996),
('DAVV', 'Indore', 'Madhya Pradesh', 1964),
('LNCT University', 'Bhopal', 'Madhya Pradesh', 1994);
INSERT INTO students
(student_name, age, gender, email, branch, semester, college_id)
VALUES
('Rahul Sharma', 21, 'Male', 'rahul@gmail.com', 'CSE', 6, 1),
('Priya Verma', 20, 'Female', 'priya@gmail.com', 'IT', 4, 1),
('Aman Patel', 22, 'Male', 'aman@gmail.com', 'ECE', 8, 2),
('Sneha Jain', 21, 'Female', 'sneha@gmail.com', 'CSE', 6, 3),
('Rohit Singh', 20, 'Male', 'rohit@gmail.com', 'ME', 4, 1),
('Anjali Gupta', 22, 'Female', 'anjali@gmail.com', 'CSE', 8, 4),
('Vikas Yadav', 21, 'Male', 'vikas@gmail.com', 'IT', 6, 5),
('Neha Sharma', 20, 'Female', 'neha@gmail.com', 'CSE', 4, 2);

select * from colleges;
select * from students;
select * from students s inner join colleges c on s.college_id = c.college_id;
select s.student_name,s.email from students as s;
select * from students where age > 20;
select * from students where branch = 'cse';

select * from students order by age desc;
select * from students order by student_name asc;
select distinct branch from students;
select * from students where semester= '6';
select * from students limit 3;
select * from students where student_name like 'A%';

-- Intermediate level
-- count total no of students 
select count(student_id) from students ;

-- Find the average age of students.
select avg(age) from students;

-- 	Find the maximum age of students 
select max(age) as max_age from students;

-- Count the total number of colleges.
select count(*)  as totalcolleges from colleges;
 
 -- Count the number of students in the CSE branch.
 select  count(*) as total_students_cse from students where branch = 'cse';
 
 -- 	Find the number of students in each branch.
 select * from students group by branch; -- wrong
 select branch , count(*) as total_in_each from students group by branch;
 
 -- Find the number of students in each semester.
 select semester ,count(*) as total_in_sem from students group by semester;

-- Count male and female students separately.
select gender, count(*) as count from students group by gender;

-- Find the average age of students in each branch.
select branch , avg(age) as average_age from students group by branch ;

--  Groupby and having 
--  Find branches having more than one student.
select branch from students group by branch having count(*) > 1;

--  Find colleges having more than two students.
select college_name from colleges group by college_name having count(college_id) > 2; -- wrong very wrong 

select c.college_name, count(s.student_id) as total_count from colleges as c inner join students as s on
c.college_id = s.college_id group by c.college_name; 

--  23. Display the branch with the highest number of students.
select branch,count(*) as total from students group by branch order by total desc limit 1;

-- Find semesters having at least two students.
select semester , count(*) as total_students from students group by semester having total_students >=2 ;

--  25. Find colleges where the average student age is greater than 20.
select c.college_name , avg(s.age) as avg_age from colleges as c inner join students as s on c.college_id = s.college_id  group by c.college_name  having avg_age >20;

select c.college_name , avg(s.age) as avg_age from colleges as c inner join students as s on c.college_id = s.college_id  group by c.college_name having avg_age > 20;
 
 
  -- 26. Display the total number of students in each college.
 select c.college_name , count(*) as total_students from colleges as c inner join students as s on c.college_id = s.college_id group by c.college_name; 